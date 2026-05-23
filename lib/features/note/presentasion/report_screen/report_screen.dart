import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/buttons/btn_text_reguler.dart';
import '../../../home/presentasion/widgets/loading_shimmer/loading_note.dart';
import '../../data/blocs/note_detail_bloc/note_detail_bloc.dart';
import '../../data/blocs/report_cubit/report_cubit.dart';
import '../../data/model/note_model.dart';
import '../components/component_tracking.dart';
import '../components/status_comp_card.dart';

class ReportScreen extends StatefulWidget {
  final NoteModel noteModel;
  const ReportScreen({super.key, required this.noteModel});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  bool isEnable = true;
  @override
  void initState() {
    context.read<ReportCubit>().getReport(widget.noteModel.noteId!);
    if (widget.noteModel.status == 'completed') isEnable = false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: 80,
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
            height: MediaQuery.of(context).size.height * 0.8,
            child: BlocConsumer<NoteDetailBloc, NoteDetailState>(
              listener: (context, state) {},
              builder: (context, state) {
                return state.maybeWhen(
                  orElse: () => const SizedBox(),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  success: (noteDetail) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        BtnTextReguler(
                          btnText: "Update progress",
                          textColor: isEnable
                              ? AppColorPrimary.primary6
                              : AppColorNeutral.neutral3,
                          onClick: isEnable
                              ? () {
                                  context.read<NoteDetailBloc>().add(
                                      NoteDetailEvent.onUpdateStatus(
                                          widget.noteModel.noteId!));
                                }
                              : null,
                        ),
                        const SizedBox(width: 10.0),
                        StatusCompCard(status: noteDetail.status),
                        const SizedBox(width: 10.0),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      body: Container(
        height: MediaQuery.of(context).size.height,
        margin: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Progress Catatan',
              style: AppFont.semiBold20,
            ),
            const SizedBox(height: 20),
            BlocBuilder<ReportCubit, ReportState>(
              builder: (context, historyState) {
                return historyState.maybeWhen(
                  orElse: () {
                    return const Center(child: Text("Something Wrong!!!"));
                  },
                  loading: () {
                    return const LoadingNote();
                  },
                  success: (history) {
                    if (history.isEmpty) {
                      return Container(
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height * 0.78,
                        margin: const EdgeInsets.only(left: 28),
                        alignment: Alignment.center,
                        child: Column(
                          children: [
                            ComponentTracking(
                              index: 0,
                              user: 'Anda',
                              message: 'telah membuat catatan',
                              date: DateFormat('dd/MM/yyyy')
                                  .format(history.first.createdAt)
                                  .toString(),
                            ),
                          ],
                        ),
                      );
                    }
                    return SingleChildScrollView(
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height * 0.78,
                        margin: const EdgeInsets.only(left: 28),
                        alignment: Alignment.center,
                        child: Column(
                          children: [
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.78,
                              child: ListView.builder(
                                physics: const BouncingScrollPhysics(),
                                itemCount: history.length,
                                itemBuilder: (context, index) {
                                  final data = history[index];
                                  // kemuingkian masih BUG
                                  String dateUpload = DateFormat('dd/MM/yyyy')
                                      .format(data.createdAt);
                                  if (data.fileUrl != null) {
                                    return ComponentTracking(
                                      index: index,
                                      lengthOfHistory: history.length,
                                      user: data.userData.username,
                                      message: data.action,
                                      fileUrl: data.fileUrl,
                                      fileName: data.fileName,
                                      date: dateUpload.toString(),
                                    );
                                  }
                                  return ComponentTracking(
                                    index: index,
                                    lengthOfHistory: history.length,
                                    user: data.userData
                                        .username, //ganti dengan username
                                    message: data.action,
                                    date: dateUpload.toString(),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
