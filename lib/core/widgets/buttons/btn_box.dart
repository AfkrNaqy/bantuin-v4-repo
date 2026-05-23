import 'package:flutter/material.dart';
import '../../constants/constant.dart';

class BtnBox extends StatelessWidget {
  final String btnTtext;
  final Color btnColor;
  final Color textColor;
  final VoidCallback? onClick;
  final double? numPadding;

  const BtnBox({
    super.key,
    required this.btnTtext,
    required this.btnColor,
    this.numPadding,
    required this.textColor,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onClick,
      style: ButtonStyle(
        // padding: MaterialStatePropertyAll(
        //     EdgeInsets.all(numPadding == null ? 16.0 : numPadding!)),
        // elevation: MaterialStatePropertyAll(0),
        shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(4))),
        backgroundColor: WidgetStatePropertyAll(btnColor),
      ),
      child: Center(
        child: Text(
          btnTtext,
          style: AppFont.semiBold16.copyWith(color: textColor),
          // style: AppFont.textFillButtonActive,
        ),
      ),
    );
  }
}
