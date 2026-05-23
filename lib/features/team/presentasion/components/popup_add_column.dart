import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/buttons/btn_box.dart';
import '../../data/blocs/column_cubit/column_cubit.dart';

class PopupAddColumn extends StatelessWidget {
  const PopupAddColumn({
    super.key,
    required TextEditingController titleController,
    required this.teamId,
  }) : _titleController = titleController;

  final TextEditingController _titleController;
  final String teamId;

  void _clearTextField() {
    // Use the clear() method to empty the text field
    _titleController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      actionsPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      actions: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: Form(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Judul', style: AppFont.semiBold16),
                const SizedBox(height: 4),
                TextFormField(
                  controller: _titleController,
                  // maxLength: maxLength,
                  keyboardType: TextInputType.multiline,
                  autovalidateMode: AutovalidateMode.always,
                  inputFormatters: [LengthLimitingTextInputFormatter(30)],
                  decoration: InputDecoration(
                    filled: true,
                    hintText: 'Tulis judul',
                    hintStyle: AppFont.regular14,
                    fillColor: AppColorNeutral.neutral1,
                    focusedBorder: const OutlineInputBorder(
                      borderSide: BorderSide(color: AppColorPrimary.primary6),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                        color: AppColorNeutral.neutral2,
                      ),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    disabledBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                        color: AppColorNeutral.neutral2,
                      ),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                BtnBox(
                  btnTtext: 'Buat',
                  btnColor: AppColorPrimary.primary6,
                  textColor: AppColorNeutral.neutral1,
                  onClick: () {
                    context.read<ColumnCubit>().createColumn(
                      _titleController.text,
                      teamId,
                    );
                    _clearTextField();
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
