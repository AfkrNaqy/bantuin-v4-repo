import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/constant.dart';
import '../../../product/presentasion/product_screen.dart';
import '../../../profile/data/models/profile_model.dart';


class PoinHomeCard extends StatefulWidget {
  final ProfileModel userData;
  const PoinHomeCard({super.key, required this.userData});

  @override
  State<PoinHomeCard> createState() => _PoinHomeCardState();
}

class _PoinHomeCardState extends State<PoinHomeCard> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProductScreen(point: widget.userData.point),
            ));
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 30,
          vertical: 10,
        ),
        margin: const EdgeInsets.fromLTRB(16, 16, 16, 4),
        height: 90,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(3),
          border: const Border.fromBorderSide(BorderSide(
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
                    const SizedBox(width: 5),
                    Text(
                      'Bantu.in Point :',
                      style: AppFont.medium16
                          .copyWith(color: AppColorPrimary.primary6),
                    ),
                  ],
                ),
                Text(
                  widget.userData.point.toString(),
                  style: AppFont.regular20,
                )
              ],
            ),
            const Expanded(
              child: VerticalDivider(
                indent: 12,
                endIndent: 12,
                color: AppColorNeutral.neutral2,
                thickness: 1.5,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Kuota Catatan :",
                    style: AppFont.medium16,
                  ),
                  Text(
                    widget.userData.notesCount.toString(),
                    style: AppFont.regular20
                        .copyWith(color: AppColorPrimary.primary6),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
