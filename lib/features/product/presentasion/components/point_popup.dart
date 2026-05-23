import 'package:flutter/material.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/buttons/btn_box.dart';

class PointPopup extends StatelessWidget {
  final String title, description, textButton;
  const PointPopup({
    super.key,
    required this.title,
    required this.description,
    required this.textButton,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Column(
        children: [
          Text(title, textAlign: TextAlign.center, style: AppFont.semiBold16),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Divider(),
          ),
        ],
      ),
      content: Text(
        description,
        textAlign: TextAlign.center,
        style: AppFont.regular14.copyWith(color: AppColorNeutral.neutral5),
      ),
      actionsPadding: const EdgeInsets.only(left: 18, right: 18, bottom: 16),
      actions: [
        BtnBox(
          btnTtext: 'Kembali ke tawaran',
          btnColor: AppColorPrimary.primary6,
          textColor: AppColorNeutral.neutral1,
          onClick: () {
            Navigator.pop(context);
          },
        ),
      ],
    );
  }
}
