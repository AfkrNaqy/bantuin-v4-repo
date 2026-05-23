import 'package:flutter/material.dart';

import '../../../../core/constants/constant.dart';
import '../../data/models/product_model.dart';
import '../redeem_point_screen.dart';


class ProductCard extends StatelessWidget {
  final ProductModel product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => RedeemPointScreen(
                detailProduct: product,
              ),
            ));
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        alignment: Alignment.bottomCenter,
        height: 160,
        width: 225,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(product.photo),
            fit: BoxFit.fill,
          ),
          // color: AppColorPrimary.primary1,
          borderRadius: BorderRadius.circular(8),
          boxShadow: const [
            BoxShadow(
              color: AppColorNeutral.neutral5,
              blurRadius: 2,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Container(
          height: 90,
          width: MediaQuery.of(context).size.width,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
          decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(8),
                bottomRight: Radius.circular(8),
              )),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                product.name,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                style: AppFont.medium16,
              ),
              Text(
                '${product.price} Point',
                style:
                    AppFont.medium16.copyWith(color: AppColorNeutral.neutral4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
