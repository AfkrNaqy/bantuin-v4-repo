import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/blocs/note_bloc/note_bloc.dart';
import '../../../../core/constants/constant.dart';

// ignore: must_be_immutable
class EditPopup extends StatelessWidget {
  String noteId;
  EditPopup({
    Key? key,
    required this.noteId,
  }) : super(key: key);

  late TextEditingController _deleteController;
  final formKey = GlobalKey<FormState>();
  // bool _isValidated = false;

  // Future<String> validateMessage(String value) async {
  //   if (value == null || value.isEmpty) {
  //     return 'Anda belum mengisi pesan';
  //   } else {
  //     setState() {
  //       _isValidated = true;
  //     }

  //     return '';
  //   }
  // }

  Widget messageCollaboration() {
    int maxLength = 250;
    return Form(
      key: formKey,
      child: SizedBox(
        child: Column(
          children: [
            const Divider(
              thickness: 1,
              color: AppColorNeutral.neutral2,
            ),
            Text(
              "Pesan untuk dilaporkan kepada orang yang dilibatkan",
              textAlign: TextAlign.center,
              style: AppFont.medium16,
            ),
            const SizedBox(
              height: 20,
            ),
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
                            text: 'Pesan',
                            style: AppFont.semiBold16,
                          ),
                          TextSpan(
                            text: ' *',
                            style: TextStyle(
                              color: AppColor.errorColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: '${_deleteController.text.length}',
                            style: AppFont.semiBold16,
                          ),
                          TextSpan(
                            text: '/$maxLength',
                            style: AppFont.semiBold16,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _deleteController,
                  maxLines: 5,
                  keyboardType: TextInputType.multiline,
                  autovalidateMode: AutovalidateMode.always,
                  inputFormatters: [LengthLimitingTextInputFormatter(250)],
                  decoration: InputDecoration(
                    hintText: 'Tulis Pesan',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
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
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        'Apakah anda yakin untuk menyimpan perubahan ini?',
        textAlign: TextAlign.center,
        style: AppFont.semiBold16,
      ),
      actions: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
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
                            return ElevatedButton(
                              style: const ButtonStyle(
                                overlayColor: WidgetStatePropertyAll(
                                    AppColorNeutral.neutral2),
                                padding: WidgetStatePropertyAll(
                                  EdgeInsets.symmetric(
                                      horizontal: 28, vertical: 10),
                                ),
                                elevation: WidgetStatePropertyAll(0),
                                side: WidgetStatePropertyAll(BorderSide(
                                    color: AppColorNeutral.neutral2)),
                                backgroundColor: WidgetStatePropertyAll(
                                  AppColorNeutral.neutral1,
                                ),
                              ),
                              onPressed: () {
                                context.read<NoteBloc>().add(
                                    NoteEvent.onDeleteNote(
                                        '1', _deleteController.text));
                              },
                              child: Text(
                                'Hapus',
                                style: AppFont.regular14,
                              ),
                            );
                          },
                        );
                      }),
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    Expanded(
                      child: ElevatedButton(
                        style: const ButtonStyle(
                          overlayColor:
                              WidgetStatePropertyAll(AppColorRed.red4),
                          padding: WidgetStatePropertyAll(
                            EdgeInsets.symmetric(horizontal: 28, vertical: 10),
                          ),
                          elevation: WidgetStatePropertyAll(0),
                          backgroundColor:
                              WidgetStatePropertyAll(AppColorRed.red6),
                        ),
                        onPressed: () {
                          // Perform delete operation and navigate back to previous screen
                          // ...
                          Navigator.pop(context);
                        },
                        child: Text(
                          'Batal',
                          style: AppFont.medium16
                              .copyWith(color: AppColorNeutral.neutral1),
                        ),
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
