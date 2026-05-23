import 'package:bantuin_app_v4/features/team/data/blocs/team_detail_cubit/team_detail_cubit.dart';
import 'package:bantuin_app_v4/features/team/presentasion/components/list_note_tim.dart';
import 'package:drag_and_drop_lists/drag_and_drop_lists.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/buttons/btn_box.dart';
import '../../../../core/widgets/loading/widget_image_network.dart';
import '../../../profile/data/bloc/profile_bloc.dart';
import '../../data/blocs/column_cubit/column_cubit.dart';
import '../../data/models/team_model.dart';
import '../components/popup_add_column.dart';
import '../team_detail/list_team_member.dart';
import '../team_detail/team_detail.dart';

class TeamWorkspaceV2 extends StatefulWidget {
  final TeamModel teamModel;
  const TeamWorkspaceV2({super.key, required this.teamModel});

  @override
  State<TeamWorkspaceV2> createState() => _TeamWorkspaceV2State();
}

class _TeamWorkspaceV2State extends State<TeamWorkspaceV2> {
  final TextEditingController _titleController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    context.read<ColumnCubit>().fetchColumn(widget.teamModel.teamId!);
    context.read<TeamDetailCubit>().getTeamById(widget.teamModel.teamId!);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final columnCubit = context.read<ColumnCubit>();
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        // backgroundColor: Colors.white,
        elevation: 1,
        leadingWidth: 96,
        shadowColor: AppColorNeutral.neutral2,
        title: BlocBuilder<TeamDetailCubit, TeamDetailState>(
          builder: (context, state) {
            return state.maybeWhen(
              orElse: () => SizedBox(),
              loading: () => Align(
                alignment: Alignment.centerLeft,
                child: CircularProgressIndicator(),
              ),
              success: (teamDetail) => GestureDetector(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => TeamDetail(teamModel: teamDetail),
                    ),
                  );
                },
                child: SizedBox(
                  width: 170,
                  child: Text(
                    teamDetail.name,
                    style: AppFont.regular20,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            );
          },
        ),
        leading: Container(
          margin: const EdgeInsets.only(left: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                width: 40,
                child: IconButton(
                  highlightColor: Colors.transparent,
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  alignment: Alignment.topLeft,
                  splashColor: AppColorNeutral.neutral1,
                  splashRadius: 25,
                  iconSize: 30,
                ),
              ),
              const SizedBox(width: 8),
              BlocBuilder<TeamDetailCubit, TeamDetailState>(
                builder: (context, state) => state.maybeWhen(
                  orElse: () => SizedBox(),
                  loading: () => Center(child: CircularProgressIndicator()),
                  success: (teamDetail) => WidgetImageNetwork(
                    height: 40,
                    width: 40,
                    imageUrl: teamDetail.img,
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [_btnIconMember()],
      ),
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height * 0.9,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/team_bg.jpg"),
              filterQuality: FilterQuality.medium,
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BtnBox(
                btnTtext: 'Tambah Kolom',
                btnColor: AppColorNeutral.neutral1,
                textColor: AppColorPrimary.primary6,
                onClick: () {
                  //show dialog
                  showDialog(
                    context: context,
                    builder: (context) {
                      return PopupAddColumn(
                        titleController: _titleController,
                        teamId: widget.teamModel.teamId!,
                      );
                    },
                  );
                },
              ),
              BlocConsumer<ColumnCubit, ColumnState>(
                listener: (context, state) {
                  state.maybeWhen(
                    orElse: () {},
                    successPost: () {
                      columnCubit.fetchColumn(widget.teamModel.teamId!);
                    },
                  );
                },
                builder: (context, state) {
                  return state.maybeWhen(
                    orElse: () =>
                        const Center(child: Text('Terjadi Kesalahan')),
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    success: (listOfColumn) {
                      if (listOfColumn.isEmpty) {
                        return const Center(child: Text('Belum ada catatan'));
                      }
                      List<DragAndDropList> listCard = listOfColumn
                          .map((e) => buildList(context, e, widget.teamModel))
                          .toList();
                      return Container(
                        margin: const EdgeInsets.only(top: 20),
                        height: MediaQuery.of(context).size.height * 0.78,
                        width: MediaQuery.of(context).size.width,
                        child: DragAndDropLists(
                          children: listCard,
                          // itemDragOnLongPress: false,
                          onItemReorder:
                              (
                                oldItemIndex,
                                oldListIndex,
                                newItemIndex,
                                newListIndex,
                              ) {
                                setState(() {
                                  var movedItem = listCard[oldListIndex]
                                      .children
                                      .removeAt(oldItemIndex);
                                  listCard[newListIndex].children.insert(
                                    newItemIndex,
                                    movedItem,
                                  );
                                });
                              },
                          onListReorder: (oldListIndex, newListIndex) {
                            setState(() {
                              var movedList = listCard.removeAt(oldListIndex);
                              listCard.insert(newListIndex, movedList);
                            });
                          },
                          listWidth: 280,
                          axis: Axis.horizontal,
                          listPadding: const EdgeInsets.only(right: 32),
                          listInnerDecoration: const BoxDecoration(
                            color: Colors.white,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),

              //Draggable Feature
            ],
          ),
        ),
      ),
    );
  }

  BlocBuilder<ProfileBloc, ProfileState> _btnIconMember() {
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        return state.maybeWhen(
          orElse: () => const SizedBox(),
          success: (userProfile) {
            bool isOwner = false;
            if (widget.teamModel.ownerId == userProfile.userId!) {
              isOwner = true;
            }
            return Padding(
              padding: const EdgeInsets.only(right: 16),
              child: IconButton(
                splashRadius: 25,
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => ListTeamMember(
                        teamModel: widget.teamModel,
                        isOwner: isOwner,
                      ),
                    ),
                  );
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
    );
  }

}
