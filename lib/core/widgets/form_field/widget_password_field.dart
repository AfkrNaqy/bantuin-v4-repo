import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../constants/constant.dart';

class WidgetPasswordField extends StatelessWidget {
  final String title;
  final String hintText;
  final bool obscure;
  final bool isRegister;
  final TextEditingController textController;
  final VoidCallback onClick;

  const WidgetPasswordField({
    super.key,
    required this.title,
    required this.hintText,
    required this.obscure,
    required this.isRegister,
    required this.textController,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        isRegister
            ? RichText(
                text: TextSpan(
                  children: [
                    TextSpan(text: title, style: AppFont.regular14),
                    TextSpan(
                        text: ' *',
                        style: AppFont.regular14
                            .copyWith(color: AppColorRed.red6)),
                  ],
                ),
              )
            : Text(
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
          obscureText: obscure,
          inputFormatters: [
            LengthLimitingTextInputFormatter(16),
            FilteringTextInputFormatter.allow(
              RegExp("[a-zA-Z0-9!@#\$%^&*()_+-{}|<>?]"),
            ),
          ],
          validator: (value) {
            if (value!.isEmpty) {
              return 'Maaf anda belum memasukan kata sandi anda';
            } else if (value.length < 8) {
              return 'Maaf kata sandi anda kurang dari 8 karakter';
            } else if (value.length > 16) {
              return 'Maaf kata sandi anda lebih dari 16 karakter';
            } else if (value.contains(' ')) {
              return 'Maaf kata sandi anda tidak boleh mengandung spasi';
            } else if (value.contains(RegExp(r'[A-Z]')) &&
                value.contains(RegExp(r'[a-z]')) &&
                value.contains(RegExp(r'[0-9]'))) {
              return null;
            } else {
              return 'Maaf kata sandi anda harus mengandung huruf besar, huruf kecil, dan angka';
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
            suffixIcon: IconButton(
              onPressed: onClick,
              icon: const Icon(
                Icons.remove_red_eye_outlined,
                color: Colors.black,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
