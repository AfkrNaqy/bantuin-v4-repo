import 'package:bantuin_app_v4/core/constants/constant.dart';
import 'package:bantuin_app_v4/features/profile/data/bloc/profile_bloc.dart';
import 'package:bantuin_app_v4/features/team/data/models/column_detail_model.dart';
import 'package:bantuin_app_v4/features/team/data/models/team_model.dart';
import 'package:bantuin_app_v4/features/team/presentasion/components/card_note_member_team.dart';
import 'package:bantuin_app_v4/features/team/presentasion/components/card_note_team.dart';
import 'package:bantuin_app_v4/features/team/presentasion/components/popup_delete_column.dart';
import 'package:bantuin_app_v4/features/team/presentasion/components/popup_edit_column.dart';
import 'package:bantuin_app_v4/features/team/presentasion/team_form/add_team_note_form.dart';
import 'package:drag_and_drop_lists/drag_and_drop_lists.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

DragAndDropList buildList(
  BuildContext context,
  ColumnModel columnData,
  TeamModel teamModel,
) {
  return DragAndDropList(
    canDrag: false,
    contentsWhenEmpty: const Center(child: Text('Belum ada catatan')),
    header: Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: const BoxDecoration(
        color: AppColorNeutral.neutral1,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(4),
          topRight: Radius.circular(4),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            child: Text(
              columnData.columnDetail.name,
              style: AppFont.semiBold16,
            ),
          ),
          Row(
            children: [
              //Edit list
              IconButton(
                onPressed: () async {
                  // _titleController.text = list.title;
                  showDialog(
                    context: context,
                    builder: (context) {
                      return PopUpEditColumn(
                        columnId: columnData.columnDetail.columnId!,
                      );
                    },
                  );
                },
                icon: const Icon(Icons.edit, color: Colors.green, size: 25),
              ),
              // Delete List
              IconButton(
                onPressed: () async {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return PopUpDeleteColumn(
                        columnId: columnData.columnDetail.columnId!,
                      );
                    },
                  );
                },
                icon: SvgPicture.asset(
                  'assets/icons/Thrash.svg',
                  color: AppColorRed.red6,
                  height: 25,
                  width: 25,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
    footer: Container(
      height: 50,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(4),
          bottomRight: Radius.circular(4),
        ),
      ),
      child: TextButton(
        style: const ButtonStyle(
          shape: WidgetStatePropertyAll(RoundedRectangleBorder()),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddTeamNoteForm(
                teamModel: teamModel,
                columnModel: columnData.columnDetail,
              ),
            ),
          );
          // Navigator.push(
          //     context,
          //     MaterialPageRoute(
          //       builder: (context) => FormCreateCard(
          //           isUpdate: false,
          //           columnDetail: list,
          //           teamDetail: widget.teamDetail),
          //     ));
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.add, color: AppColorPrimary.primary6),
            const SizedBox(width: 8),
            Text(
              'Tambah Catatan',
              style: AppFont.regular14.copyWith(
                color: AppColorPrimary.primary6,
              ),
            ),
          ],
        ),
      ),
    ),
    children: columnData.listOfNote.map((e) {
      // final noteData = e;
      return DragAndDropItem(
        child: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) {
            return state.maybeWhen(
              orElse: () => SizedBox(),
              loading: () => Center(child: CircularProgressIndicator()),
              success: (userProfile) {
                if (userProfile.userId == e.userId) {
                  return CardNoteTeam(noteModel: e, isWorkspace: true);
                }
                return CardNoteMemberTeam(noteDetail: e, isWorkspace: true);
              },
            );
          },
        ),
      );
    }).toList(),
  );
}
