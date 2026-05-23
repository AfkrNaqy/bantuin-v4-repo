import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:grouped_list/grouped_list.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/buttons/btn_box.dart';
import '../../../note/data/model/note_model.dart';
import '../../../note/presentasion/components/card_member_comp.dart';
import '../../../note/presentasion/components/card_note.dart';
import '../../../profile/data/bloc/profile_bloc.dart';
import '../../data/blocs/team_note_cubit/team_note_cubit.dart';
import '../../data/models/team_model.dart';
import '../components/add_column_popup.dart';
import '../team_detail/list_team_member.dart';
import '../team_detail/team_detail.dart';


class TeamWorkspace extends StatefulWidget {
  final TeamModel teamModel;
  // final bool isOwner;
  const TeamWorkspace({super.key, required this.teamModel});

  @override
  State<TeamWorkspace> createState() => _TeamWorkspaceState();
}

class _TeamWorkspaceState extends State<TeamWorkspace> {
  @override
  void initState() {
    // TODO: implement initState
    context.read<TeamNoteCubit>().fetchTeamNote(widget.teamModel.teamId!);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 76,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
          color: Colors.black,
        ),
        title: GestureDetector(
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute(
              builder: (context) => TeamDetail(teamModel: widget.teamModel),
            ));
          },
          child: SizedBox(
            width: 170,
            child: Text(
              widget.teamModel.name,
              style: AppFont.regular20,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        actions: [
          BlocBuilder<ProfileBloc, ProfileState>(
            builder: (context, state) {
              return state.maybeWhen(
                orElse: () => const SizedBox(),
                success: (userProfile) {
                  bool isOwner = false;
                  if (widget.teamModel.ownerId
                          .compareTo(userProfile.userId!) ==
                      0) {
                    isOwner = true;
                  }
                  return Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: IconButton(
                      splashRadius: 25,
                      onPressed: () {
                        Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => ListTeamMember(
                            teamModel: widget.teamModel,
                            isOwner: isOwner,
                          ),
                        ));
                      },
                      icon: SvgPicture.asset(
                        'assets/icons/Group.svg',
                        height: 30,
                        width: 30,
                        color: AppColorPrimary.primary6,
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.all(16),
          child: Column(
            children: [
              BtnBox(
                btnTtext: 'Tambah Card',
                btnColor: AppColorPrimary.primary6,
                textColor: AppColorNeutral.neutral1,
                onClick: () {
                  showDialog(
                      context: context,
                      builder: (context) =>
                          AddColumnPopup(teamId: widget.teamModel.teamId!));
                },
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.79,
                child: BlocBuilder<TeamNoteCubit, TeamNoteState>(
                  builder: (context, state) {
                    return state.maybeWhen(
                      orElse: () =>
                          const Center(child: Text('Terjadi Kesalahan')),
                      loading: () =>
                          const Center(child: CircularProgressIndicator()),
                      success: (listOfNote, userData) {
                        return GroupedListView<NoteModel, String>(
                          elements: listOfNote,
                          emptyPlaceholder:
                              const Center(child: Text('Catatan masih kosong')),
                          groupBy: (element) => element.columnId!,
                          groupComparator: (value1, value2) =>
                              value2.compareTo(value1),
                          // itemComparator: (item1, item2) =>
                          //     item1['name'].compareTo(item2['name']),
                          order: GroupedListOrder.DESC,
                          useStickyGroupSeparators: true,
                          groupSeparatorBuilder: (String value) => Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              value,
                              textAlign: TextAlign.start,
                              style: const TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                          ),
                          itemBuilder: (c, noteModel) {
                            if (noteModel.userId
                                    .compareTo(userData.userId!) ==
                                0) {
                              return CardNote(note: noteModel);
                            } else {
                              return CardMemberComp(noteDetail: noteModel);
                            }
                            // return CardNoteTeam(
                            //   noteModel: element,
                            // );
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 20.0, right: 10),
        child: FloatingActionButton(
          backgroundColor: AppColorPrimary.primary6,
          onPressed: () {
            // Navigator.push(
            //     context,
            //     MaterialPageRoute(
            //       builder: (context) =>
            //           FormNoteTeam(teamModel: widget.teamModel),
            //     ));
          },
          child: SvgPicture.asset(
            "assets/icons/Add Task.svg",
            height: 26,
            width: 26,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
