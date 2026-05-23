import 'package:bantuin_app_v4/core/widgets/loading/widget_image_network.dart';
import 'package:bantuin_app_v4/features/note/presentasion/note_detail/detail_note.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/constant.dart';
import '../../../note/data/model/note_model.dart';
import '../../../note/presentasion/components/status_comp_card.dart';
// import '../note_team/detail_note_team.dart';

class CardNoteTeam extends StatelessWidget {
  final NoteModel noteModel;
  final bool isWorkspace;
  const CardNoteTeam({
    super.key,
    required this.noteModel,
    required this.isWorkspace,
  });

  @override
  Widget build(BuildContext context) {
    final pesan = noteModel.description.length;
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailNote(noteData: noteModel),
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
        margin: EdgeInsets.all(16),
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
                noteModel.eventDate.day.toString(),
                style: AppFont.semiBold20,
              ),
              Text(
                DateFormat('MMM', "id_ID").format(noteModel.eventDate),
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
                          noteModel.subject,
                          style: AppFont.semiBold16,
                        ),
                      ),
                      // StatusCompCard(status: note.status),
                    ],
                  ),
                  //ahmadrafka436@gmail.com (24AhmadRafka10)
                  const SizedBox(height: 8.0),
                  Text(
                    noteModel.description,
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
                          noteModel.owner!.photo,
                          height: 20,
                          width: 20,
                        ),
                      ),
                      const SizedBox(width: 8.0),
                      Text(
                        noteModel.owner!.username,
                        style: AppFont.medium16.copyWith(
                          color: AppColorNeutral.neutral8,
                        ),
                      ),
                    ],
                  ),
                  NoteType(noteTypeConvert: noteModel.noteType),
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
            Text(noteModel.subject, style: AppFont.semiBold16),
            StatusCompCard(status: noteModel.status),
          ],
        ),
        Text(
          noteModel.description,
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
            NoteType(noteTypeConvert: noteModel.noteType),
            const SizedBox(width: 4),
            WidgetImageNetwork(
              height: 24,
              width: 24,
              imageUrl: noteModel.owner!.photo,
            ),
          ],
        ),
      ],
    );
  }
}
