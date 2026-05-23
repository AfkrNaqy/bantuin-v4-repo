import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/buttons/btn_outline.dart';
import '../../../../core/widgets/buttons/btn_small.dart';
import '../../../../core/widgets/form_field/text_field_decoration.dart';
import '../../../note/data/blocs/note_bloc/note_bloc.dart';
import '../../data/blocs/column_cubit/column_cubit.dart';


// ignore: must_be_immutable
class AddColumnPopup extends StatelessWidget {
  final String teamId;
  AddColumnPopup({super.key, required this.teamId});

  TextEditingController cardController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  Widget messageCollaboration() {
    return Form(
      key: _formKey,
      child: SizedBox(
        child: Column(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'Nama Card',
                            style: AppFont.semiBold16,
                          ),
                          const TextSpan(
                            text: ' *',
                            style: TextStyle(
                              color: AppColor.errorColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: cardController,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  decoration: TextFieldDecoration('Nama Card'),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Nama masih kosong';
                    }
                    return null;
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    ColumnCubit columnCubit = context.read<ColumnCubit>();
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      actionsPadding: EdgeInsets.all(24),
      actions: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            children: [
              messageCollaboration(),
              const SizedBox(height: 24),
              SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      child: BlocBuilder<NoteBloc, NoteState>(
                          builder: (context, state) {
                        return state.maybeWhen(
                          orElse: () {
                            return BtnOutline(
                              title: 'Tambah',
                              titleColor: AppColorPrimary.primary6,
                              overColor: AppColorPrimary.primary3,
                              outColor: AppColorPrimary.primary6,
                              onClick: () {
                                if (_formKey.currentState!.validate()) {
                                  columnCubit.createColumn(
                                    cardController.text,
                                    teamId,
                                  );
                                  Navigator.pop(context);
                                }
                              },
                            );
                          },
                          loading: () => const Center(
                            child: CircularProgressIndicator(),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    Expanded(
                      child: BtnSmall(
                        title: 'Batal',
                        titleColor: AppColorNeutral.neutral1,
                        overColor: AppColorRed.red4,
                        btnColor: AppColorRed.red6,
                        onClick: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
