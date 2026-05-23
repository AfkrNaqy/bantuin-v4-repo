import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../constants/constant.dart';

class BtnOutline extends StatelessWidget {
  final String title;
  final Color titleColor;
  final Color outColor;
  final Color overColor;
  final VoidCallback? onClick;

  const BtnOutline({
    super.key,
    required this.title,
    required this.titleColor,
    required this.overColor,
    required this.outColor,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onClick,
      style: ButtonStyle(
        overlayColor: MaterialStatePropertyAll(overColor),
        shape: MaterialStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(4))),
        side: MaterialStatePropertyAll(BorderSide(color: outColor)),
      ),
      child: Text(
        title,
        style: AppFont.medium16.copyWith(color: titleColor),
      ),
    );
  }
}
