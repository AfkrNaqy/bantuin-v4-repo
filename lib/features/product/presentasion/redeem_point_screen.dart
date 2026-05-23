import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/constant.dart';
import '../../../core/widgets/buttons/btn_box.dart';
import '../../../core/widgets/loading/widget_loading_screen.dart';
import '../data/cubit/product_cubit.dart';
import '../data/models/product_model.dart';
import 'components/point_popup.dart';

class RedeemPointScreen extends StatefulWidget {
  final ProductModel detailProduct;
  const RedeemPointScreen({
    super.key,
    required this.detailProduct,
  });

  @override
  State<RedeemPointScreen> createState() => _RedeemPointScreenState();
}

class _RedeemPointScreenState extends State<RedeemPointScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: 80,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
            context.read<ProductCubit>().fetchProduct();
          },
          icon: const Icon(Icons.arrow_back),
          color: Colors.black,
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            Container(
              width: 220,
              height: 200,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(widget.detailProduct.photo),
                  fit: BoxFit.fill,
                ),
                // color: AppColorPrimary.primary1,
              ),
              child: Text(''),
            ),
            const SizedBox(height: 4.0),
            Container(
              height: MediaQuery.of(context).size.height * 0.6,
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.only(right: 10.0),
                                  child: Text(
                                    widget.detailProduct.name,
                                    style: AppFont.semiBold20,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                              Text(
                                '${widget.detailProduct.price.toString()} Point',
                                style: AppFont.semiBold16,
                              ),
                            ],
                          ),
                          // const SizedBox(height: 20.0),
                          Text(
                            widget.detailProduct.reward,
                            style: AppFont.medium16,
                          ),
                          const SizedBox(height: 20.0),
                          Text(
                            'Syarat dan ketentuan',
                            style: AppFont.medium16,
                          ),
                          const SizedBox(height: 16.0),
                          Text(
                            widget.detailProduct.description,
                            style: AppFont.medium16,
                            textAlign: TextAlign.justify,
                          ),
                        ],
                      ),
                    ),
                  ),
                  BlocConsumer<ProductCubit, ProductState>(
                    builder: (context, state) {
                      return state.maybeWhen(
                        orElse: () {
                          return Align(
                            alignment: Alignment.bottomCenter,
                            child: BtnBox(
                              btnTtext: "Tukarkan Point",
                              btnColor: AppColorPrimary.primary6,
                              textColor: AppColorNeutral.neutral1,
                              onClick: () {
                                context
                                    .read<ProductCubit>()
                                    .redeemPoint(widget.detailProduct);
                              },
                            ),
                          );
                        },
                        loading: () {
                          return const WidgetLoadingScreen();
                        },
                      );
                    },
                    listener: (context, state) {
                      state.maybeWhen(
                        orElse: () {},
                        successRedeem: () {
                          // context.read<PointCubit>().fetchPoint();
                          return showDialog(
                            context: context,
                            builder: (context) => PointPopup(
                              title:
                                  'Yeaay, anda berhasil menukarkan point dengan ${widget.detailProduct.reward}',
                              description:
                                  'Anda mendapatkan ${widget.detailProduct.reward} untuk pekerjaan anda sehari-hari. Selamat menggunakan.',
                              textButton: 'Kembali ke tawaran',
                            ),
                          );
                        },
                        success: (_) {
                          // Navigator.pop(context);
                        },
                        error: (error) {
                          return showDialog(
                            context: context,
                            builder: (context) => PointPopup(
                              title: 'Gagal menukarkan point',
                              description: error,
                              textButton: 'Ok',
                            ),
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
