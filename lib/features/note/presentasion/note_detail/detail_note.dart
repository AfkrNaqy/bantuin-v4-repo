import 'package:bantuin_app_v4/features/team/presentasion/team_form/edit_note_team_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/buttons/btn_box.dart';
import '../../../../core/widgets/buttons/btn_text_reguler.dart';
import '../../../../core/widgets/loading/widget_loading_screen.dart';
import '../../../profile/data/bloc/profile_bloc.dart';
import '../../data/blocs/note_bloc/note_bloc.dart';
import '../../data/blocs/note_detail_bloc/note_detail_bloc.dart';
import '../../data/blocs/ringtone_cubit/ringtone_cubit.dart';
import '../../data/blocs/task_member_bloc/task_member_bloc.dart';
import '../../data/model/file_task_model.dart';
import '../../data/model/note_model.dart';
import '../components/card_detail_file.dart';
import '../components/delete_popup.dart';
import '../components/status_comp_card.dart';
import '../note_form/edit_note_form.dart';
import '../report_screen/report_screen.dart';
import 'owner_all_file.dart';
import 'owner_all_member.dart';

class DetailNote extends StatefulWidget {
  final NoteModel noteData;
  const DetailNote({super.key, required this.noteData});

  @override
  State<DetailNote> createState() => _NewDetailNoteState();
}

class _NewDetailNoteState extends State<DetailNote> {
  late final dateEvent = DateFormat(
    "EEEE, dd-MM-yyyy",
    "id_ID",
  ).format(widget.noteData.eventDate);
  late final dateReminder = DateFormat(
    "EEEE, dd-MM-yyyy",
    "id_ID",
  ).format(widget.noteData.reminder);
  bool isEnable = false;

  @override
  void initState() {
    context.read<RingtoneCubit>().fetchRingtone();
    context.read<NoteDetailBloc>().add(
      NoteDetailEvent.onGetNoteDetail(widget.noteData.noteId!),
    );
    context.read<TaskMemberBloc>().add(
      TaskMemberEvent.onGetTaskOnly(widget.noteData.noteId!),
    );

    if (widget.noteData.noteType == 'personal' &&
        widget.noteData.status == '0%') {
      isEnable = true;
    } else {
      if (widget.noteData.status == '100%') {
        isEnable = true;
      }
    }
    super.initState();
  }

  Row _mainEditDelete(NoteModel noteDetail, BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: noteDetail.status == 'completed' || noteDetail.status == 'late'
              ? null
              : () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          EditNoteForm(noteDetail: widget.noteData),
                    ),
                  );
                },
          child: Text(
            'Edit',
            style: AppFont.medium16.copyWith(
              color:
                  noteDetail.status == 'completed' ||
                      noteDetail.status == 'late'
                  ? AppColorNeutral.neutral4
                  : AppColorPrimary.primary6,
            ),
          ),
        ),
        const SizedBox(width: 24),
        InkWell(
          onTap: noteDetail.status == 'completed' || noteDetail.status == 'late'
              ? null
              : () {
                  showDialog(
                    barrierDismissible: false,
                    context: context,
                    builder: (BuildContext context) {
                      return DeletePopup(noteId: widget.noteData.noteId!);
                    },
                  );
                },
          child: Text(
            'Hapus',
            style: AppFont.medium16.copyWith(
              color:
                  noteDetail.status == 'completed' ||
                      noteDetail.status == 'late'
                  ? AppColorNeutral.neutral4
                  : AppColorRed.red6,
            ),
          ),
        ),
      ],
    );
  }

  Row _teamEditDelete(NoteModel noteDetail, BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: noteDetail.status == 'completed' || noteDetail.status == 'late'
              ? null
              : () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => EditNoteTeamForm(
                        noteModel: widget.noteData,
                        columnId: widget.noteData.columnId!,
                        teamId: widget.noteData.teamId!,
                      ),
                    ),
                  );
                },
          child: Text(
            'Edit',
            style: AppFont.medium16.copyWith(
              color:
                  noteDetail.status == 'completed' ||
                      noteDetail.status == 'late'
                  ? AppColorNeutral.neutral4
                  : AppColorPrimary.primary6,
            ),
          ),
        ),
        const SizedBox(width: 24),
        InkWell(
          onTap: noteDetail.status == 'completed' || noteDetail.status == 'late'
              ? null
              : () {
                  showDialog(
                    barrierDismissible: false,
                    context: context,
                    builder: (BuildContext context) {
                      return DeletePopup(noteId: widget.noteData.noteId!);
                    },
                  );
                },
          child: Text(
            'Hapus',
            style: AppFont.medium16.copyWith(
              color:
                  noteDetail.status == 'completed' ||
                      noteDetail.status == 'late'
                  ? AppColorNeutral.neutral4
                  : AppColorRed.red6,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      // backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: 80,
        // backgroundColor: Colors.white,
        elevation: 1,
        shadowColor: AppColorNeutral.neutral3,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
          color: Colors.black,
        ),
        actions: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ReportScreen(noteModel: widget.noteData),
                      ),
                    );
                  },
                  child: Text(
                    "Lihat",
                    style: AppFont.medium16.copyWith(
                      color: AppColorPrimary.primary6,
                    ),
                  ),
                ),
                const SizedBox(width: 10.0),
                BlocBuilder<NoteDetailBloc, NoteDetailState>(
                  builder: (context, state) {
                    return state.maybeWhen(
                      orElse: () => const SizedBox(),
                      loading: () =>
                          const Center(child: CircularProgressIndicator()),
                      success: (noteDetail) {
                        return StatusCompCard(status: noteDetail.status);
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: BlocBuilder<NoteDetailBloc, NoteDetailState>(
          builder: (context, state) {
            return state.maybeWhen(
              orElse: () => const Text('Something wrong!!!'),
              loading: () => const Center(child: CircularProgressIndicator()),
              success: (noteDetail) {
                return Container(
                  height: MediaQuery.of(context).size.height * 0.8,
                  margin: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.65,
                                child: Text(
                                  noteDetail.subject,
                                  style: AppFont.semiBold20,
                                ),
                              ),
                              widget.noteData.teamId == ''
                                  ? _mainEditDelete(noteDetail, context)
                                  : _teamEditDelete(noteDetail, context),
                            ],
                          ),
                          const SizedBox(height: 20.0),
                          SizedBox(
                            width: 250,
                            child: Text(
                              noteDetail.description,
                              style: AppFont.medium16,
                              maxLines: 5,
                            ),
                          ),
                          const SizedBox(height: 64.0),
                          //LIST ANGGOTA
                          noteDetail.member.isEmpty
                              ? const SizedBox()
                              : Row(
                                  children: [
                                    Container(
                                      height: 40,
                                      width: 40,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: AppColorNeutral.neutral7,
                                        ),
                                      ),
                                      child: Text(
                                        noteDetail.member.first.username[0],
                                        style: AppFont.semiBold20.copyWith(
                                          color: AppColorNeutral.neutral6,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    noteDetail.member.length > 1
                                        ? Container(
                                            height: 40,
                                            width: 40,
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                color: AppColorPrimary.primary6,
                                              ),
                                            ),
                                            child: Text(
                                              "+${noteDetail.member.length - 1}",
                                              style: AppFont.medium16.copyWith(
                                                color: AppColorPrimary.primary6,
                                              ),
                                            ),
                                          )
                                        : const SizedBox(),
                                  ],
                                ),
                          const SizedBox(height: 16.0),
                          // Navigate to all member screen
                          noteDetail.member.isEmpty
                              ? const SizedBox()
                              : InkWell(
                                  onTap: () {
                                    //NAVIGATE TO ALL MEMBER SCREEN
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => OwnerAllMember(
                                          members: widget.noteData.member,
                                          noteId: widget.noteData.noteId!,
                                          noteModel: widget.noteData,
                                        ),
                                      ),
                                    );
                                  },
                                  child: Text(
                                    "Lihat Semua Anggota",
                                    style: AppFont.medium16.copyWith(
                                      color: AppColorPrimary.primary6,
                                      decoration: TextDecoration.underline,
                                      decorationColor: AppColorPrimary.primary6,
                                    ),
                                  ),
                                ),
                          const SizedBox(height: 16.0),
                          noteDetail.noteType == 'personal'
                              ? const SizedBox()
                              : BlocBuilder<TaskMemberBloc, TaskMemberState>(
                                  builder: (context, state) {
                                    return state.maybeWhen(
                                      orElse: () {
                                        return const Center(
                                          child: Text('Terjadi Kesalahan'),
                                        );
                                      },
                                      loading: () {
                                        return const Center(
                                          child: CircularProgressIndicator(),
                                        );
                                      },
                                      success: (listOfTask) {
                                        List<FileTaskModel> listOfFile = [];
                                        for (
                                          var i = 0;
                                          i < listOfTask.length;
                                          i++
                                        ) {
                                          final file = listOfTask[i].file;
                                          for (
                                            var i = 0;
                                            i < file!.length;
                                            i++
                                          ) {
                                            listOfFile.add(file[i]);
                                          }
                                        }
                                        if (listOfFile.isEmpty) {
                                          return Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'File Dokumen : ',
                                                style: AppFont.medium16,
                                              ),
                                              const SizedBox(height: 8.0),
                                              Text(
                                                'Belum ada file',
                                                style: AppFont.medium16,
                                              ),
                                            ],
                                          );
                                        }
                                        return Column(
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  'File Dokumen : ',
                                                  style: AppFont.medium16,
                                                ),
                                                BtnTextReguler(
                                                  btnText: 'Lihat semua file',
                                                  textColor:
                                                      AppColorPrimary.primary6,
                                                  onClick: () {
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder: (context) =>
                                                            OwnerAllFile(
                                                              listOfFile:
                                                                  listOfTask,
                                                            ),
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 8.0),
                                            SizedBox(
                                              height: 150,
                                              child: ListView.builder(
                                                physics:
                                                    const NeverScrollableScrollPhysics(),
                                                itemCount: listOfFile.length > 2
                                                    ? 2
                                                    : listOfFile.length,
                                                itemBuilder: (context, index) {
                                                  final data =
                                                      listOfFile[index];
                                                  //Card of file
                                                  return CardDetailFile(
                                                    data: data,
                                                  );
                                                },
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                ),
                          const SizedBox(height: 24.0),
                          //PEMBUAT CATATAN
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Pembuat Catatan :',
                                style: AppFont.medium16,
                              ),
                              const SizedBox(height: 8.0),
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
                                    style: AppFont.medium16,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 24.0),
                          SizedBox(
                            height: 80,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Tanggal Acara : $dateEvent',
                                  style: AppFont.medium16,
                                ),
                                Text(
                                  'Reminder : $dateReminder',
                                  style: AppFont.medium16,
                                ),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: 'Ringtone : ',
                                        style: AppFont.medium16,
                                      ),
                                      TextSpan(
                                        text: noteDetail.ringtone,
                                        style: AppFont.medium16,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: BlocConsumer<NoteBloc, NoteState>(
          builder: (context, state) {
            return state.maybeWhen(
              orElse: () {
                return BtnBox(
                  btnTtext: 'Selesaikan Catatan',
                  btnColor: isEnable
                      ? AppColorPrimary.primary6
                      : AppColorNeutral.neutral3,
                  textColor: isEnable
                      ? AppColorNeutral.neutral1
                      : AppColorNeutral.neutral4,
                  onClick: isEnable
                      ? () {
                          context.read<NoteBloc>().add(
                            NoteEvent.onCompleteNote(widget.noteData.noteId!),
                          );
                          context.read<ProfileBloc>().add(
                            const ProfileEvent.onAddPoint(),
                          );
                        }
                      : null,
                );
              },
              loading: () {
                return const WidgetLoadingScreen();
              },
            );
          },
          listener: (context, state) {
            state.maybeWhen(
              orElse: () {},
              successPost: () {
                context.read<NoteBloc>().add(const NoteEvent.onFetch());
              },
              success: (_, user) {
                Navigator.pop(context);
              },
            );
          },
        ),
      ),
    );
  }
}
