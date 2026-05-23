import 'package:email_validator/email_validator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../constants/constant.dart';

class WidgetEmailField extends StatelessWidget {
  final String title;
  final String hintText;
  final TextEditingController textController;

  const WidgetEmailField({
    super.key,
    required this.title,
    required this.hintText,
    required this.textController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppFont.regular14,
        ),
        const SizedBox(
          height: 4,
        ),
        TextFormField(
          scrollPadding: const EdgeInsets.only(left: 10),
          autovalidateMode: AutovalidateMode.onUserInteraction,
          controller: textController,
          inputFormatters: [
            FilteringTextInputFormatter.deny(RegExp('[A-Z]')),
          ],
          // ignore: body_might_complete_normally_nullable
          validator: (value) {
            if (value!.isEmpty) {
              return 'Maaf anda belum memasukan email anda';
            }
            bool isEmailValid = EmailValidator.validate(value);
            if (!isEmailValid) {
              return 'Maaf email anda tidak valid';
            }
          },
          decoration: InputDecoration(
            filled: true,
            hintText: hintText,
            hintStyle:
                AppFont.medium16.copyWith(color: AppColorNeutral.neutral5),
            fillColor: AppColorNeutral.neutral1,
            focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: AppColorNeutral.neutral2),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: AppColorNeutral.neutral2),
              borderRadius: BorderRadius.circular(3),
            ),
            disabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: AppColorNeutral.neutral2),
              borderRadius: BorderRadius.circular(3),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: AppColorRed.red6),
              borderRadius: BorderRadius.circular(3),
            ),
            focusedErrorBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: AppColorPrimary.primary6),
            ),
            errorStyle: AppFont.regular14.copyWith(color: AppColorRed.red6),
          ),
        ),
      ],
    );
  }
}
