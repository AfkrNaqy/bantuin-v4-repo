import 'package:bantuin_app_v4/core/widgets/buttons/btn_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/constant.dart';
import '../../data/blocs/column_cubit/column_cubit.dart';

class PopUpEditColumn extends StatelessWidget {
  final String columnId;
  const PopUpEditColumn({super.key, required this.columnId});

  @override
  Widget build(BuildContext context) {
    final TextEditingController cColumn = TextEditingController();
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      actionsPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      actions: [
        Container(
          margin: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: Form(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Judul', style: AppFont.semiBold16),
                const SizedBox(height: 4),
                TextFormField(
                  controller: cColumn,
                  // maxLength: maxLength,
                  keyboardType: TextInputType.multiline,
                  autovalidateMode: AutovalidateMode.always,
                  // inputFormatters: [
                  //   LengthLimitingTextInputFormatter(30)
                  // ],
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
                  btnTtext: 'Ubah',
                  textColor: AppColorNeutral.neutral1,
                  btnColor: AppColorPrimary.primary6,
                  onClick: () {
                    context.read<ColumnCubit>().editColumn(
                      columnId,
                      cColumn.text,
                    );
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
