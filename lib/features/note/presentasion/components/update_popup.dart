import 'package:flutter/material.dart';

import '../../../../core/constants/constant.dart';


class UpdatePopUp extends StatelessWidget {
  const UpdatePopUp({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        'Apakah anda yakin ingin tidak simpan perubahan catatan ini',
        textAlign: TextAlign.center,
        style: AppFont.semiBold16,
      ),
      actions: [
        Container(
          width: MediaQuery.of(context).size.width,
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: ElevatedButton(
                  style: const ButtonStyle(
                    overlayColor:
                        WidgetStatePropertyAll(AppColorNeutral.neutral2),
                    padding: WidgetStatePropertyAll(
                      EdgeInsets.symmetric(horizontal: 28, vertical: 10),
                    ),
                    elevation: WidgetStatePropertyAll(0),
                    side: WidgetStatePropertyAll(
                        BorderSide(color: AppColorNeutral.neutral2)),
                    backgroundColor: WidgetStatePropertyAll(Colors.white),
                  ),
                  onPressed: () async {
                    // Perform delete operation and navigate back to previous screen
                    // ...
                    Navigator.pop(context);
                    Navigator.pop(context);
                  },
                  child: Text(
                    'Buang',
                    style: AppFont.medium16,
                  ),
                ),
              ),
              const SizedBox(width: 16.0),
              Expanded(
                child: ElevatedButton(
                  style: const ButtonStyle(
                    overlayColor: WidgetStatePropertyAll(AppColorRed.red4),
                    padding: WidgetStatePropertyAll(
                      EdgeInsets.symmetric(horizontal: 28, vertical: 10),
                    ),
                    elevation: WidgetStatePropertyAll(0),
                    // side: WidgetStatePropertyAll(
                    //     BorderSide(color: AppColorPrimary.primary6)),
                    backgroundColor: WidgetStatePropertyAll(AppColorRed.red6),
                  ),
                  onPressed: () async {
                    // Perform delete operation and navigate back to previous screen
                    // ...
                    Navigator.pop(context);
                  },
                  child: Text(
                    'Kembali',
                    style: AppFont.medium16
                        .copyWith(color: AppColorNeutral.neutral1),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
