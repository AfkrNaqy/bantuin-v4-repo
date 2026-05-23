// import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/buttons/btn_text_reguler.dart';
import '../../data/blocs/note_detail_bloc/note_detail_bloc.dart';
import '../../data/blocs/task_member_bloc/task_member_bloc.dart';
import '../../data/model/note_model.dart';
import '../components/card_task_text_only.dart';
import '../components/status_comp_card.dart';
import 'member_all_task.dart';
import 'member_history.dart';

// ignore: must_be_immutable
class MemberNoteDetail extends StatefulWidget {
  NoteModel noteDetail;

  MemberNoteDetail({super.key, required this.noteDetail});

  @override
  State<MemberNoteDetail> createState() => _MemberNoteDetailState();
}

class _MemberNoteDetailState extends State<MemberNoteDetail> {
  // List<File> _fileUrl = [];
  List<PlatformFile> platformFileUrl = [];
  bool isCompleted = false;
  late final dateEvent = DateFormat("dd-MM-yyyy", "id_ID")
      .format(widget.noteDetail.eventDate);
  late final dateReminder =
      DateFormat("dd-MM-yyyy", "id_ID").format(widget.noteDetail.reminder);

  @override
  void initState() {
    context
        .read<TaskMemberBloc>()
        .add(TaskMemberEvent.onGetTaskWhenMember(widget.noteDetail.noteId!));
    context
        .read<NoteDetailBloc>()
        .add(NoteDetailEvent.onGetNoteDetail(widget.noteDetail.noteId!));
    if (widget.noteDetail.status == 'completed' ||
        widget.noteDetail.status == 'late' ||
        widget.noteDetail.status == '100%') {
      isCompleted = true;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double heightClient = MediaQuery.of(context).size.height;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: 80,
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
          color: Colors.black,
        ),
        actions: [
          InkWell(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => MemberHistory(
                            noteModel: widget.noteDetail,
                          )));
            },
            child: Text(
              "Lihat",
              style: AppFont.medium16.copyWith(color: AppColorPrimary.primary6),
            ),
          ),
          const SizedBox(width: 10.0),
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: StatusCompCard(status: widget.noteDetail.status),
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
                  height: heightClient,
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
                          const SizedBox(height: 24.0),
                          const SizedBox(height: 16.0),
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
                                  )),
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
                          BlocBuilder<TaskMemberBloc, TaskMemberState>(
                            builder: (context, state) {
                              return state.maybeWhen(
                                orElse: () {
                                  return const Text('Terjadi kesalahan');
                                },
                                success: (listOfTask) {
                                  if (listOfTask.isEmpty) {
                                    return SizedBox(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text('Tugas Member : ',
                                              style: AppFont.medium16),
                                          const SizedBox(height: 8),
                                          Text('Belum ada tugas',
                                              style: AppFont.medium16),
                                          const SizedBox(height: 24.0),
                                        ],
                                      ),
                                    );
                                  }
                                  return SizedBox(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Tugas Member : ',
                                              style: AppFont.semiBold16,
                                            ),
                                            BtnTextReguler(
                                              btnText: 'Upload File',
                                              textColor: isCompleted
                                                  ? AppColorNeutral.neutral3
                                                  : AppColorPrimary.primary6,
                                              onClick: isCompleted
                                                  ? null
                                                  : () {
                                                      Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                              builder: (context) =>
                                                                  MemberAllTask(
                                                                      noteModel:
                                                                          widget
                                                                              .noteDetail)));
                                                    },
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 8),
                                        SizedBox(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: listOfTask
                                                .map(
                                                  (e) => CardTaskTextOnly(
                                                      taskModel: e),
                                                )
                                                .toList(),
                                          ),
                                        ),
                                        const SizedBox(height: 8.0),
                                      ],
                                    ),
                                  );
                                },
                              );
                            },
                          ),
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
                                          style: AppFont.medium16),
                                      TextSpan(
                                          text: noteDetail.ringtone,
                                          style: AppFont.medium16),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          )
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
      // floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      // floatingActionButton: Container(
      //   padding: const EdgeInsets.symmetric(horizontal: 16),
      //   height: 48,
      //   child: BlocBuilder<NoteBloc, NoteState>(
      //     builder: (context, state) {
      //       return state.maybeWhen(
      //         orElse: () {
      //           return const SizedBox();
      //         },
      //         loading: () {
      //           return const Center(
      //             child: CircularProgressIndicator(),
      //           );
      //         },
      //         success: (noteModel, userData) {
      //           return BtnBox(
      //             btnTtext: 'Simpan',
      //             btnColor: platformFileUrl.isNotEmpty
      //                 ? AppColorPrimary.primary6
      //                 : AppColorNeutral.neutral2,
      //             textColor: platformFileUrl.isNotEmpty
      //                 ? AppColorNeutral.neutral1
      //                 : AppColorNeutral.neutral4,
      //             onClick: () {},
      //           );
      //         },
      //       );
      //     },
      //   ),
      // ),
    );
  }
}
