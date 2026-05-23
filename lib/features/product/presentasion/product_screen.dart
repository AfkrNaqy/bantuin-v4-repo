import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/constants/constant.dart';
import '../../../core/widgets/loading/widget_loading_screen.dart';
import '../../profile/data/bloc/profile_bloc.dart';
import '../data/cubit/product_cubit.dart';
import 'components/product_card.dart';

class ProductScreen extends StatefulWidget {
  final int point;
  const ProductScreen({super.key, required this.point});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  @override
  void initState() {
    context.read<ProductCubit>().fetchProduct();
    context.read<ProfileBloc>().add(ProfileEvent.onStarted());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
          color: Colors.black,
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.only(top: 32, left: 8, right: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: MediaQuery.of(context).size.width,
                margin: const EdgeInsets.symmetric(horizontal: 8),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  image: const DecorationImage(
                      image: AssetImage('assets/images/Ellipse 1.png'),
                      alignment: Alignment.topRight),
                  color: Colors.white,
                  boxShadow: const [
                    BoxShadow(
                      color: AppColorNeutral.neutral5,
                      blurRadius: 1,
                      offset: Offset(1, 1),
                    ),
                  ],
                  borderRadius: BorderRadius.circular(8),
                  border: const Border.fromBorderSide(BorderSide(
                    color: AppColorNeutral.neutral2,
                    width: 2,
                  )),
                ),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset(
                              "assets/images/logos.svg",
                              height: 26,
                              width: 26,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              'Bantu.in Point :',
                              style: AppFont.medium16
                                  .copyWith(color: AppColorPrimary.primary6),
                            ),
                          ],
                        ),
                        BlocBuilder<ProfileBloc, ProfileState>(
                          builder: (context, state) {
                            return state.maybeWhen(
                              orElse: () => Text(
                                "0",
                                style: AppFont.regular28,
                              ),
                              loading: () =>
                                  Center(child: CircularProgressIndicator()),
                              success: (userProfile) => Text(
                                "${userProfile.point}",
                                style: AppFont.regular28,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24.0),
              BlocConsumer<ProductCubit, ProductState>(
                listener: (context, state) {
                  state.maybeWhen(
                    orElse: () {},
                    successRedeem: () {
                      context.read<ProfileBloc>().add(ProfileEvent.onStarted());
                    },
                  );
                },
                builder: (context, state) {
                  return state.maybeWhen(
                    orElse: () {
                      return const Center(child: Text("Something Wrong!!!"));
                    },
                    loading: () {
                      return const WidgetLoadingScreen();
                    },
                    success: (product) {
                      final dataPromo = product
                          .where((element) => element.category == 'promo')
                          .toList();
                      final dataReguler = product
                          .where((element) => element.category == 'reguler')
                          .toList();
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 10.0),
                                child: Text(
                                  "Tawaran Promo",
                                  style: AppFont.semiBold16,
                                ),
                              ),
                              dataPromo.isEmpty
                                  ? const Padding(
                                      padding:
                                          EdgeInsets.only(left: 10, top: 8),
                                      child: Text('Tidak ada tawaran'),
                                    )
                                  : SizedBox(
                                      width: MediaQuery.of(context).size.width,
                                      height: 200,
                                      child: ListView.builder(
                                        physics: const BouncingScrollPhysics(),
                                        scrollDirection: Axis.horizontal,
                                        itemCount: dataPromo.length,
                                        itemBuilder: (context, index) {
                                          // var data = product.listOfProduct[index];
                                          return ProductCard(
                                              product: dataPromo[index]);
                                        },
                                      ),
                                    ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 10.0),
                                child: Text(
                                  "Tawaran Point",
                                  style: AppFont.semiBold16,
                                ),
                              ),
                              dataReguler.isEmpty
                                  ? const Padding(
                                      padding:
                                          EdgeInsets.only(left: 10, top: 8),
                                      child: Text('Tidak ada tawaran'),
                                    )
                                  : SizedBox(
                                      width: MediaQuery.of(context).size.width,
                                      height: 220,
                                      child: ListView.builder(
                                        physics: const BouncingScrollPhysics(),
                                        scrollDirection: Axis.horizontal,
                                        itemCount: dataReguler.length,
                                        itemBuilder: (context, index) {
                                          // var data = product.listOfProduct[index];
                                          return ProductCard(
                                              product: dataReguler[index]);
                                        },
                                      ),
                                    ),
                            ],
                          ),
                          const SizedBox(height: 48.0),
                        ],
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// class CustomClipPath extends CustomClipper<Path> {
//   @override
//   Path getClip(Size size) {
//     double w = size.width;
//     double h = size.width;

//     final path = Path();

//     return path;
//   }

//   @override
//   bool shouldReclip(CustomClipper<Path> oldClipper) {
//     return false;
//   }
// }
