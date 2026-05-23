import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../../core/constants/constant.dart';


class LoadingPoint extends StatelessWidget {
  const LoadingPoint({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColorNeutral.neutral5,
      highlightColor: AppColorNeutral.neutral2,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 30,
          vertical: 10,
        ),
        margin: EdgeInsets.fromLTRB(16, 16, 16, 24),
        height: 80,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(3),
          border: Border.fromBorderSide(BorderSide(
            color: AppColorNeutral.neutral2,
            width: 2,
          )),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      "assets/images/logos.svg",
                      height: 26,
                      width: 26,
                    ),
                    SizedBox(width: 5),
                    Text(
                      'Bantu.in Point :',
                      style: AppFont.medium16
                          .copyWith(color: AppColorPrimary.primary6),
                    ),
                  ],
                ),
                Container(
                  margin: EdgeInsets.only(top: 8),
                  height: 20,
                  width: 50,
                  color: Colors.amber,
                ),
              ],
            ),
            Expanded(
              child: VerticalDivider(
                indent: 12,
                endIndent: 12,
                color: AppColorNeutral.neutral2,
                thickness: 1.5,
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 2),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Kuota Catatan :",
                    style: AppFont.medium16,
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 15),
                    height: 20,
                    width: 50,
                    color: Colors.amber,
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
