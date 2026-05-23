import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/product_model.dart';

class ProductFirebase {
  FirebaseFirestore _product = FirebaseFirestore.instance;

  Future<List<ProductModel>> fetchProduct() async {
    var data = await _product.collection('products').get().then(
      (value) {
        var result = value.docs.map(
          (e) => ProductModel.fromJson(e.id, e.data()),
        );
        return result.toList();
      },
    );
    return data;
  }
}
