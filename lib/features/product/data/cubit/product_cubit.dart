import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../profile/data/datasources/profile_firebase.dart';
import '../models/product_model.dart';
import '../datasources/product_firebase.dart';

part 'product_state.dart';
part 'product_cubit.freezed.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit() : super(ProductState.initial());
  final _prodcutFire = ProductFirebase();
  final _profileFire = ProfileFirebase();

  Future<void> fetchProduct() async {
    emit(const ProductState.loading());
    final response = await _prodcutFire.fetchProduct();
    try {
      emit(ProductState.success(response));
    } catch (e) {
      emit(const ProductState.error('Terjadi Kendala!!!'));
    }
  }

  Future<void> redeemPoint(ProductModel product) async {
    emit(const ProductState.loading());
    final userData = await _profileFire.getUser();
    if (userData.point < product.price) {
      emit(const ProductState.error("Maaf poin anda kurang"));
    } else {
      final newQuota = userData.notesCount + product.notesQty;
      final newPoint = userData.point - product.price;
      try {
        await _profileFire.redeemPoint(userData.userId!, newPoint, newQuota);
        emit(const ProductState.successRedeem());
      } catch (e) {
        emit(const ProductState.error("Something Wrong!!!"));
      }
    }
  }
}
