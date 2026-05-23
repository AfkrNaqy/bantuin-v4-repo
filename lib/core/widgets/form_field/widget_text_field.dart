import 'package:flutter/material.dart';

import '../../constants/constant.dart';
import 'text_field_decoration.dart';

class WidgetTextField extends StatelessWidget {
  final String title;
  final String hintText;
  final bool? onlyRead;
  final TextEditingController textController;
  final int? isDescription;
  final bool isNote;
  final bool? isEmail;
  final VoidCallback? onClick;
  final String? Function(String?)? validatorValue;

  const WidgetTextField({
    super.key,
    required this.title,
    required this.hintText,
    required this.textController,
    this.validatorValue,
    this.onlyRead,
    this.isDescription,
    this.isEmail,
    this.onClick,
    required this.isNote,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        isNote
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
          readOnly: onlyRead ?? false,
          maxLines: isDescription ?? 1,
          style: AppFont.regular16w400,
          // inputFormatters: [
          //   LengthLimitingTextInputFormatter(16),
          //   FilteringTextInputFormatter.allow(
          //     RegExp("[a-zA-Z0-9!@#\$%^&*()_+-{}|<>?]"),
          //   ),
          // ],
          validator: validatorValue,
          decoration: TextFieldDecoration(hintText),
        ),
      ],
    );
  }
}
