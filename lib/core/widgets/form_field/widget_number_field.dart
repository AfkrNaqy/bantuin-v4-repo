import 'package:flutter/material.dart';

import '../../constants/constant.dart';

class WidgetNumberField extends StatelessWidget {
  final String title;
  final String hintText;
  final TextEditingController textController;
  final String? Function(String?)? validatorValue;

  const WidgetNumberField({
    super.key,
    required this.title,
    required this.hintText,
    required this.textController,
    this.validatorValue,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(text: title, style: AppFont.regular14),
              TextSpan(
                  text: ' *',
                  style: AppFont.regular14.copyWith(color: AppColorRed.red6)),
            ],
          ),
        ),
        const SizedBox(
          height: 4,
        ),
        TextFormField(
          scrollPadding: const EdgeInsets.only(left: 10),
          autovalidateMode: AutovalidateMode.onUserInteraction,
          keyboardType: TextInputType.number,
          controller: textController,
          // inputFormatters: [
          //   LengthLimitingTextInputFormatter(16),
          //   FilteringTextInputFormatter.allow(
          //     RegExp("[a-zA-Z0-9!@#\$%^&*()_+-{}|<>?]"),
          //   ),
          // ],
          validator: validatorValue,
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
