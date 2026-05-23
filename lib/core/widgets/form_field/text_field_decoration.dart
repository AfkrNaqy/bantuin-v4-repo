import 'package:flutter/material.dart';

import '../../constants/constant.dart';

InputDecoration TextFieldDecoration(String hintText) {
  return InputDecoration(
    filled: true,
    hintText: hintText,
    hintStyle: AppFont.medium16.copyWith(color: AppColorNeutral.neutral5),
    fillColor: AppColorNeutral.neutral1,
    focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: AppColorNeutral.neutral2)),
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
  );
}

InputDecoration EmailFieldDecoration(String hintText) {
  return InputDecoration(
    filled: true,
    fillColor: Colors.white,
    hintText: hintText,
    hintStyle: AppFont.medium16.copyWith(color: AppColorNeutral.neutral6),
    focusedBorder: const OutlineInputBorder(
      borderSide: BorderSide(color: Colors.blue),
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.grey),
      borderRadius: BorderRadius.circular(3),
    ),
    disabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.grey),
      borderRadius: BorderRadius.circular(3),
    ),
    errorBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: AppColorRed.red6),
      borderRadius: BorderRadius.circular(3),
    ),
    focusedErrorBorder: const OutlineInputBorder(
      borderSide: BorderSide(color: Colors.blue),
    ),
    errorStyle: AppFont.regular14.copyWith(color: AppColorRed.red6),
  );
}

InputDecoration PasswordFieldDecoration(String hintText, VoidCallback onClick) {
  return InputDecoration(
    filled: true,
    fillColor: Colors.white,
    hintText: hintText,
    hintStyle: AppFont.medium16.copyWith(color: AppColorNeutral.neutral6),
    focusedBorder: const OutlineInputBorder(
      borderSide: BorderSide(color: Colors.blue),
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.grey),
      borderRadius: BorderRadius.circular(3),
    ),
    disabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.grey),
      borderRadius: BorderRadius.circular(3),
    ),
    errorBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: AppColorRed.red6),
      borderRadius: BorderRadius.circular(3),
    ),
    focusedErrorBorder: const OutlineInputBorder(
      borderSide: BorderSide(color: Colors.blue),
    ),
    errorStyle: AppFont.regular14.copyWith(color: AppColorRed.red6),
    suffixIcon: IconButton(
      onPressed: onClick,
      icon: const Icon(
        Icons.remove_red_eye_outlined,
        color: Colors.black,
      ),
    ),
  );
}
