import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/blocs/note_bloc/note_bloc.dart';
import '../../../../core/constants/constant.dart';

// ignore: must_be_immutable
class DeletePopup extends StatelessWidget {
  String noteId;
  DeletePopup({Key? key, required this.noteId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        'Apakah anda yakin untuk menghapus catatan ini?',
        textAlign: TextAlign.center,
        style: AppFont.semiBold16,
      ),
      content: Text(
        'Anda tidak dapat mengembalikan pesan ini setelah dihapus.',
        textAlign: TextAlign.center,
        style: AppFont.regular14.copyWith(color: AppColorNeutral.neutral5),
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
                      child: BlocConsumer<NoteBloc, NoteState>(
                        listener: (context, state) {
                          state.maybeWhen(
                            orElse: () {},
                            successPost: () {
                              context.read<NoteBloc>().add(
                                const NoteEvent.onFetch(),
                              );
                            },
                            success: (noteModel, userData) {
                              // Navigator.pop(context);
                            },
                          );
                        },
                        builder: (context, state) {
                          return state.maybeWhen(
                            orElse: () {
                              return ElevatedButton(
                                style: const ButtonStyle(
                                  overlayColor: WidgetStatePropertyAll(
                                    AppColorNeutral.neutral2,
                                  ),
                                  padding: WidgetStatePropertyAll(
                                    EdgeInsets.symmetric(
                                      horizontal: 28,
                                      vertical: 10,
                                    ),
                                  ),
                                  elevation: WidgetStatePropertyAll(0),
                                  side: WidgetStatePropertyAll(
                                    BorderSide(color: AppColorNeutral.neutral2),
                                  ),
                                  backgroundColor: WidgetStatePropertyAll(
                                    AppColorNeutral.neutral1,
                                  ),
                                ),
                                onPressed: () {
                                  context.read<NoteBloc>().add(
                                    NoteEvent.onDeleteNote(noteId, 'personal'),
                                  );
                                },
                                child: Text('Hapus', style: AppFont.regular14),
                              );
                            },
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton(
                        style: const ButtonStyle(
                          overlayColor: WidgetStatePropertyAll(
                            AppColorRed.red4,
                          ),
                          padding: WidgetStatePropertyAll(
                            EdgeInsets.symmetric(horizontal: 28, vertical: 10),
                          ),
                          elevation: WidgetStatePropertyAll(0),
                          backgroundColor: WidgetStatePropertyAll(
                            AppColorRed.red6,
                          ),
                        ),
                        onPressed: () {
                          // Perform delete operation and navigate back to previous screen
                          // ...
                          Navigator.pop(context);
                        },
                        child: Text(
                          'Batal',
                          style: AppFont.medium16.copyWith(
                            color: AppColorNeutral.neutral1,
                          ),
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
