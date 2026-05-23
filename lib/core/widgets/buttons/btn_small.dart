import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../constants/constant.dart';

class BtnSmall extends StatelessWidget {
  final String title;
  final Color titleColor;
  final Color btnColor;
  final Color overColor;
  final VoidCallback? onClick;

  const BtnSmall({
    super.key,
    required this.title,
    required this.titleColor,
    required this.overColor,
    required this.btnColor,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onClick,
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(btnColor),
        overlayColor: WidgetStatePropertyAll(overColor),
        side: WidgetStatePropertyAll(BorderSide(color: Colors.transparent)),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
      ),
      child: Text(title, style: AppFont.medium16.copyWith(color: titleColor)),
    );
  }
}
