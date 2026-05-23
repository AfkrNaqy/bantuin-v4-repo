import 'package:flutter/material.dart';

import '../../../../core/constants/constant.dart';

class SuccessDialog extends StatelessWidget {
  const SuccessDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        'Yeaay, anda berhasil menukarkan point dengan Nama Product',
        textAlign: TextAlign.center,
        style: AppFont.semiBold16,
      ),
      content: Text(
        'Anda mendapatkan Jumlah Product untuk pekerjaan anda sehari-hari. Selamat menggunakan.',
        textAlign: TextAlign.center,
        style: AppFont.regular14.copyWith(color: AppColorNeutral.neutral5),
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
            child: Text('Kembali ke tawaran', style: AppFont.medium16),
          ),
        ),
      ],
    );
  }
}
