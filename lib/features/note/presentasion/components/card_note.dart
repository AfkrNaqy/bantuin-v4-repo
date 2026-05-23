import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../data/model/note_model.dart';
import '../../../team/presentasion/note_team/detail_note_team.dart';
import '../../../../core/constants/constant.dart';
import '../note_detail/detail_note.dart';
import 'status_comp_card.dart';

class CardNote extends StatelessWidget {
  final NoteModel note;
  const CardNote({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    String noteType = note.noteType;
    final pesan = note.description.length;
    return GestureDetector(
      onTap: noteType == 'team'
          ? () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailNoteTeam(noteData: note),
              ),
            )
          : () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailNote(noteData: note),
                ),
              );
            },
      child: Container(
        // height: MediaQuery.of(context).size.height * 0.21,
        height: (pesan > 230 && pesan < 350)
            ? MediaQuery.of(context).size.height * 0.21
            : (pesan > 180 && pesan < 230)
            ? MediaQuery.of(context).size.height * 0.19
            : MediaQuery.of(context).size.height * 0.18,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(16.0),
        ),
        padding: const EdgeInsets.all(10.0),
        margin: EdgeInsets.all(16),
        child: Row(
          children: [
            SizedBox(
              width: 50,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    note.eventDate.day.toString(),
                    style: AppFont.semiBold20,
                  ),
                  Text(
                    DateFormat('MMM', "id_ID").format(note.eventDate),
                    style: AppFont.medium16,
                  ),
                ],
              ),
            ),
            VerticalDivider(
              width: 5,
              color: Colors.grey.shade400,
              thickness: 1.5,
            ),
            const SizedBox(width: 16.0),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              note.subject,
                              style: AppFont.semiBold16,
                            ),
                          ),
                          StatusCompCard(status: note.status),
                        ],
                      ),
                      //ahmadrafka436@gmail.com (24AhmadRafka10)
                      const SizedBox(height: 8.0),
                      Text(
                        note.description,
                        style: AppFont.regular14.copyWith(
                          color: AppColorNeutral.neutral6,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                  //User Detail
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          ClipOval(
                            child: Image.network(
                              note.owner!.photo,
                              height: 20,
                              width: 20,
                            ),
                          ),
                          const SizedBox(width: 8.0),
                          Text(
                            note.owner!.username,
                            style: AppFont.medium16.copyWith(
                              color: AppColorNeutral.neutral8,
                            ),
                          ),
                        ],
                      ),
                      NoteType(noteTypeConvert: note.noteType),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
