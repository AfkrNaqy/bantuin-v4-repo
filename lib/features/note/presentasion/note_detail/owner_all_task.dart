import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/buttons/btn_box.dart';
import '../../../../core/widgets/form_field/text_field_decoration.dart';
import '../../data/blocs/task_member_bloc/task_member_bloc.dart';
import '../../data/model/task_model.dart';

// ignore: must_be_immutable
class OwnerAllTask extends StatefulWidget {
  bool isDone;
  String noteId;
  String memberId;
  String memberName;

  OwnerAllTask({
    super.key,
    required this.isDone,
    required this.memberId,
    required this.noteId,
    required this.memberName,
  });

  @override
  State<OwnerAllTask> createState() => _OwnerAllTaskState();
}

class _OwnerAllTaskState extends State<OwnerAllTask> {
  // NANTI GET BERDASARKAN ID NOTE DAN ID MEMBER
  // BIKIN BLOC SENDIRI
  final _taskController = TextEditingController();
  String? _taskError;

  @override
  void initState() {
    context
        .read<TaskMemberBloc>()
        .add(TaskMemberEvent.onFetch(widget.memberId, widget.noteId));
    super.initState();
  }

  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  bool _isFormValid() {
    setState(() {
      if (_taskController.text.isEmpty) {
        _taskError = "Tugas tidak boleh kosong";
      } else {
        _taskError = null;
      }
      // Validasi tugas
    });

    // Jika semua error bernilai null, berarti form valid
    return _taskError == null;
  }

  Widget messageCollaboration() {
    // int maxLength = 250;
    return SizedBox(
      child: Column(
        children: [
          Divider(
            thickness: 1,
            color: AppColorNeutral.neutral2,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Tugas',
                      style: AppFont.semiBold16,
                    ),
                    const TextSpan(
                      text: ' *',
                      style: TextStyle(
                        color: AppColor.errorColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _taskController,
                maxLines: 5,
                // maxLength: maxLength,
                keyboardType: TextInputType.multiline,
                // autovalidateMode: AutovalidateMode.always,
                inputFormatters: [LengthLimitingTextInputFormatter(250)],
                decoration: TextFieldDecoration('Tulis Tugas')
                    .copyWith(errorText: _taskError),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Padding _addMemberTaskPopup(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10.0),
      child: IconButton.filled(
        onPressed: widget.isDone
            ? null
            : () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      title: Padding(
                        padding: const EdgeInsets.only(top: 16),
                        child: Text(
                          "Silahkan tulis tugas untuk anggota anda",
                          textAlign: TextAlign.center,
                          style: AppFont.semiBold16,
                        ),
                      ),
                      actionsPadding: const EdgeInsets.only(
                          left: 18, right: 18, bottom: 16),
                      actions: [
                        messageCollaboration(),
                        const SizedBox(height: 24),
                        BlocConsumer<TaskMemberBloc, TaskMemberState>(
                          listener: (context, state) {
                            state.maybeWhen(
                              orElse: () {},
                              successPost: () {
                                context.read<TaskMemberBloc>().add(
                                    TaskMemberEvent.onFetch(
                                        widget.memberId, widget.noteId));
                                _taskController.text = "";
                              },
                              success: (listOfTask) {
                                Navigator.pop(context);
                              },
                            );
                          },
                          builder: (context, state) {
                            return state.maybeWhen(
                              orElse: () {
                                return BtnBox(
                                  btnTtext: 'Tambah',
                                  btnColor: AppColorPrimary.primary6,
                                  textColor: AppColorNeutral.neutral1,
                                  onClick: () {
                                    if (_isFormValid()) {
                                      final request = TaskModel(
                                        memberId: widget.memberId,
                                        memberName: widget.memberName,
                                        noteId: widget.noteId,
                                        task: _taskController.text,
                                      );
                                      context.read<TaskMemberBloc>().add(
                                          TaskMemberEvent.onAddTask(request));
                                    } else {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text('Tugas masih kosong'),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    }
                                  },
                                );
                              },
                              loading: () => const Center(
                                  child: CircularProgressIndicator()),
                            );
                          },
                        ),
                      ],
                    );
                  },
                );
              },
        splashColor: AppColorPrimary.primary3,
        style: ButtonStyle(
            backgroundColor: widget.isDone
                ? const WidgetStatePropertyAll(AppColorNeutral.neutral3)
                : const WidgetStatePropertyAll(AppColorPrimary.primary6),
            shape: const WidgetStatePropertyAll(RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(8))))),
        icon: Icon(
          Icons.add,
          color: widget.isDone
              ? AppColorNeutral.neutral4
              : AppColorNeutral.neutral1,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        /**TOMBOL UNTUK TAMBAH TUGAS */
        title: Text(
          'Tugas member : ${widget.memberName}',
          style: AppFont.regular20,
        ),
        centerTitle: true,
        toolbarHeight: 80,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
          color: Colors.black,
        ),
        actions: [
          // BUTTON ADD TASK MEMBER
          _addMemberTaskPopup(context),
        ],
      ),
      // NANTI PASANG BLOC BUILDER
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16),
        child: BlocBuilder<TaskMemberBloc, TaskMemberState>(
          builder: (context, state) {
            return state.maybeWhen(
              orElse: () => Center(child: Text('Terjadi Kesalahan')),
              loading: () => const Center(
                child: CircularProgressIndicator(),
              ),
              success: (listOfTask) {
                if (listOfTask.isEmpty) {
                  return Center(child: Text('Belum ada tugas'));
                }
                return ListView.builder(
                  itemCount: listOfTask.length,
                  itemBuilder: (context, index) {
                    final data = listOfTask[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColorNeutral.neutral4),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  data.task,
                                  style: AppFont.semiBold16,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Container(
                                padding: EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                    color: data.isUploaded!
                                        ? AppColorPrimary.primary6
                                        : AppColorRed.red6,
                                    borderRadius: BorderRadius.circular(5)),
                                child: Text(
                                  data.isUploaded!
                                      ? 'Sudah upload'
                                      : 'Belum upload',
                                  style: AppFont.medium16.copyWith(
                                      color: AppColorNeutral.neutral1),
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
              error: (message) {
                return Center(
                  child: Text(message),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
