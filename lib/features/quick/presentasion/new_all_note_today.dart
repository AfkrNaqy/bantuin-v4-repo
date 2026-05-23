import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/date_symbol_data_local.dart';

import '../../../core/constants/constant.dart';
import '../../home/presentasion/widgets/loading_shimmer/loading_note.dart';
import '../../note/data/blocs/note_bloc/note_bloc.dart';
import '../../note/presentasion/components/card_member_comp.dart';
import '../../note/presentasion/components/card_note.dart';


class NewAllNoteToday extends StatefulWidget {
  const NewAllNoteToday({super.key});

  @override
  State<NewAllNoteToday> createState() => _NewAllNoteTodayState();
}

class _NewAllNoteTodayState extends State<NewAllNoteToday> {
  @override
  void initState() {
    // TODO: implement initState
    initializeDateFormatting('id_ID', null);
    context.read<NoteBloc>().add(const NoteEvent.onFetch());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        backgroundColor: Colors.white,
        elevation: 1,
        shadowColor: AppColorNeutral.neutral3,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
          color: Colors.black,
        ),
        title: Text(
          "Catatan Hari Ini",
          style: AppFont.semiBold20,
        ),
      ),
      body: Container(
        child: BlocBuilder<NoteBloc, NoteState>(
          builder: (context, noteState) {
            return noteState.maybeWhen(
              orElse: () {
                return const Center(
                  child: Text("Something Wrong!!!"),
                );
              },
              loading: () {
                return const LoadingNote();
              },
              success: (noteModel, userData) {
                final newData = noteModel
                    .where((element) => element.eventDate
                        .isAfter(DateTime.now().subtract(Duration(days: 1))))
                    .where((element) => element.eventDate
                        .isBefore(DateTime.now().add(Duration(hours: 24))))
                    .toList();
                // final data = noteModel
                //     .where((element) =>
                //         element.note.eventDate.isAtSameMomentAs(
                //             DateTime.now().add(Duration(days: 1))) &&
                //         element.note.status != 'completed')
                //     .toList();
                if (newData.isEmpty) {
                  return const Center(
                    child: Text("Note Kosong"),
                  );
                } else {
                  return ListView.builder(
                    itemCount: newData.length,
                    itemBuilder: (context, index) {
                      final note = newData[index];
                      if (note.noteType == 'collaboration') {
                        if (note.userId == userData.userId!) {
                          return CardNote(note: note);
                        } else {
                          return CardMemberComp(noteDetail: note);
                        }
                      }
                      return CardNote(
                        note: note,
                      );
                    },
                  );
                }
              },
              error: (message) {
                return Center(
                  child: Text(message),
                );
              },
            );
          },
        ),
        // ListView.builder(
        //   itemCount: 1,
        //   itemBuilder: (context, index) {
        //     final note = ExampleData().expNotes[index];
        //     return CardNote(
        //       note: note,
        //     );
        //   },
        // ),
      ),
    );
  }
}
