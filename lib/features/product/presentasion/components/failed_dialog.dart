import 'package:flutter/material.dart';

import '../../../../core/constants/constant.dart';


class FailedDialog extends StatelessWidget {
  const FailedDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        'Gagal menukarkan point',
        textAlign: TextAlign.center,
        style: AppFont.medium16,
      ),
      content: Text(
        "text Eror",
        textAlign: TextAlign.center,
        style: AppFont.medium16,
      ),
      actionsPadding: const EdgeInsets.only(left: 18, right: 18, bottom: 16),
      actions: [
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: const ButtonStyle(
            padding: MaterialStatePropertyAll(EdgeInsets.all(16.0)),
            elevation: MaterialStatePropertyAll(0),
            backgroundColor: MaterialStatePropertyAll(AppColor.activeColor),
          ),
          child: Center(
            child: Text(
              'OK',
              style: AppFont.medium16,
            ),
          ),
        ),
      ],
    );
  }
}
