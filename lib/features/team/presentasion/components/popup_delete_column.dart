import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/buttons/btn_outline.dart';
import '../../../../core/widgets/buttons/btn_small.dart';
import '../../data/blocs/column_cubit/column_cubit.dart';

class PopUpDeleteColumn extends StatelessWidget {
  final String columnId;
  const PopUpDeleteColumn({super.key, required this.columnId});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        'Apakah anda yakin ingin menghapus list ini?',
        textAlign: TextAlign.center,
        style: AppFont.semiBold16,
      ),
      content: Container(
        // alignment: Alignment.topLeft,
        constraints: BoxConstraints.loose(Size(50, 50)),
        child: Text(
          'Semua catatan pada kolom akan terhapus',
          textAlign: TextAlign.center,
          style: AppFont.regular14.copyWith(color: AppColorNeutral.neutral5),
        ),
      ),
      actions: [
        Container(
          width: MediaQuery.of(context).size.width,
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: BtnOutline(
                  title: 'Batal',
                  titleColor: AppColorNeutral.neutral10,
                  overColor: AppColorNeutral.neutral4,
                  outColor: AppColorNeutral.neutral6,
                  onClick: () {
                    Navigator.pop(context);
                  },
                ),
              ),
              const SizedBox(width: 10.0),
              Expanded(
                child: BtnSmall(
                  title: 'Iya',
                  titleColor: AppColorNeutral.neutral1,
                  overColor: AppColorRed.red4,
                  btnColor: AppColorRed.red6,
                  onClick: () {
                    context.read<ColumnCubit>().deleteColumn(columnId);
                    Navigator.pop(context);
                  },
                ),
              ),
              // Consumer<TeamViewModel>(
              //   builder: (context, deleteColumn, child) {
              //     return Expanded(
              //       child: ElevatedButton(
              //         style: const ButtonStyle(
              //           overlayColor:
              //               MaterialStatePropertyAll(
              //                   AppColorRed.red4),
              //           padding: MaterialStatePropertyAll(
              //             EdgeInsets.symmetric(
              //                 horizontal: 28,
              //                 vertical: 10),
              //           ),
              //           elevation:
              //               MaterialStatePropertyAll(0),
              //           // side: MaterialStatePropertyAll(
              //           //     BorderSide(color: AppColorPrimary.primary6)),
              //           backgroundColor:
              //               MaterialStatePropertyAll(
              //                   AppColorRed.red6),
              //         ),
              //         onPressed: () async {
              //           // Perform delete operation and navigate back to previous screen
              //           // ...
              //           // try {
              //           //   await deleteColumn
              //           //       .deleteColumn(
              //           //           _titleController.text,
              //           //           widget.teamDetail,
              //           //           list)
              //           //       .then((value) =>
              //           //           Navigator.pop(context))
              //           //       .then((value) {
              //           //     deleteColumn.fetchColumn(
              //           //         widget.teamDetail);
              //           //   });
              //           // } catch (e) {
              //           //   Fluttertoast.showToast(
              //           //           msg: e.toString())
              //           //       .then((value) =>
              //           //           Navigator.pop(context));
              //           // }
              //         },
              //         child: Text(
              //           'Iya',
              //           style: AppFont.medium14,
              //         ),
              //       ),
              //     );
              //   },
              // ),
            ],
          ),
        ),
      ],
    );
  }
}
