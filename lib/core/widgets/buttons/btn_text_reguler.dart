import 'package:flutter/material.dart';

import '../../constants/constant.dart';

// ignore: must_be_immutable
class BtnTextReguler extends StatelessWidget {
  final String btnText;
  final Color textColor;
  TextStyle? textStyle;
  final VoidCallback? onClick;

  BtnTextReguler({
    super.key,
    required this.btnText,
    required this.textColor,
    this.textStyle,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: TextButton(
        onPressed: onClick,
        child: Text(
          btnText,
          textAlign: TextAlign.center,
          style: textStyle ?? AppFont.regular14.copyWith(
                  color: textColor,
                ),
        ),
      ),
    );
  }
}
