import 'package:bantuin_app_v4/core/constants/constant.dart';
import 'package:bantuin_app_v4/core/widgets/loading/widget_image_network.dart';
import 'package:bantuin_app_v4/features/note/data/model/note_model.dart';
import 'package:bantuin_app_v4/features/note/presentasion/components/status_comp_card.dart';
import 'package:bantuin_app_v4/features/note/presentasion/note_detail_member/member_note_detail.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

class CardNoteMemberTeam extends StatelessWidget {
  final NoteModel noteDetail;
  final bool isWorkspace;

  const CardNoteMemberTeam({required this.noteDetail, required this.isWorkspace});

  // bool isLate = false;
  @override
  Widget build(BuildContext context) {
    final pesan = noteDetail.description.length;
    return GestureDetector(
      onTap: () async {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MemberNoteDetail(noteDetail: noteDetail),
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
        child: isWorkspace ? _workspaceCardComp() : _mainCardComp(),
      ),
    );
  }

  Row _mainCardComp() {
    return Row(
      children: [
        SizedBox(
          width: 50,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                noteDetail.eventDate.day.toString(),
                style: AppFont.semiBold20,
              ),
              Text(
                DateFormat('MMM', "id_ID").format(noteDetail.eventDate),
                style: AppFont.medium16,
              ),
            ],
          ),
        ),
        VerticalDivider(width: 5, color: Colors.grey.shade400, thickness: 1.5),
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
                          noteDetail.subject,
                          style: AppFont.semiBold16,
                        ),
                      ),
                      // StatusCompCard(status: note.status),
                    ],
                  ),
                  //ahmadrafka436@gmail.com (24AhmadRafka10)
                  const SizedBox(height: 8.0),
                  Text(
                    noteDetail.description,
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
                          noteDetail.owner!.photo,
                          height: 20,
                          width: 20,
                        ),
                      ),
                      const SizedBox(width: 8.0),
                      Text(
                        noteDetail.owner!.username,
                        style: AppFont.medium16.copyWith(
                          color: AppColorNeutral.neutral8,
                        ),
                      ),
                    ],
                  ),
                  NoteType(noteTypeConvert: noteDetail.noteType),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Column _workspaceCardComp() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(noteDetail.subject, style: AppFont.semiBold16),
            StatusCompCard(status: noteDetail.status),
          ],
        ),
        Text(
          noteDetail.description,
          style: AppFont.regular14.copyWith(color: AppColorNeutral.neutral6),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 25),
        Row(
          spacing: 4,
          children: [
            SvgPicture.asset(
              'assets/icons/Team_Icon.svg',
              height: 20,
              width: 20,
            ),
            NoteType(noteTypeConvert: noteDetail.noteType),
            const SizedBox(width: 4),
            WidgetImageNetwork(
              height: 24,
              width: 24,
              imageUrl: noteDetail.owner!.photo,
            ),
          ],
        ),
      ],
    );
  }
}
