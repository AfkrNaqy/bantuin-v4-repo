import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../data/model/note_model.dart';
import '../components/status_comp_card.dart';
import '../note_detail_member/member_note_detail.dart';
import '../../../../core/constants/constant.dart';

class CardMemberComp extends StatefulWidget {
  final NoteModel noteDetail;

  CardMemberComp({required this.noteDetail});

  @override
  State<CardMemberComp> createState() => _CardMemberCompState();
}

class _CardMemberCompState extends State<CardMemberComp> {
  @override
  Widget build(BuildContext context) {
    final pesan = widget.noteDetail.description.length;
    return GestureDetector(
      onTap: () async {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                MemberNoteDetail(noteDetail: widget.noteDetail),
          ),
        );
      },
      child: Container(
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
        margin: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            SizedBox(
              width: 50,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    widget.noteDetail.eventDate.day.toString(),
                    style: AppFont.semiBold20,
                  ),
                  Text(
                    DateFormat(
                      'MMM',
                      "id_ID",
                    ).format(widget.noteDetail.eventDate),
                    style: AppFont.medium16,
                  ),
                ],
              ),
            ),
            const VerticalDivider(
              width: 5,
              color: AppColorNeutral.neutral2,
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
                        children: [
                          Expanded(
                            child: Text(
                              widget.noteDetail.subject,
                              style: AppFont.semiBold16,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          StatusCompCard(status: widget.noteDetail.status),
                        ],
                      ),
                      const SizedBox(height: 8.0),
                      SizedBox(
                        height: 50,
                        child: Text(
                          widget.noteDetail.description,
                          style: AppFont.regular14.copyWith(
                            color: AppColorNeutral.neutral6,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          ClipOval(
                            child: Image.network(
                              widget.noteDetail.owner!.photo,
                              height: 20,
                              width: 20,
                            ),
                          ),
                          const SizedBox(width: 8.0),
                          Text(
                            widget.noteDetail.owner!.username,
                            style: AppFont.medium16.copyWith(
                              color: AppColorNeutral.neutral8,
                            ),
                          ),
                        ],
                      ),
                      NoteType(noteTypeConvert: widget.noteDetail.noteType),
                      // Container(
                      //   child: Text(
                      //     DateFormat('dd MMMM yyyy', 'id_ID')
                      //         .format(widget.noteDetail.note.eventDate),
                      //     style: AppFont.regular14,
                      //   ),
                      // ),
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
