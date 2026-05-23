import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../data/model/file_task_model.dart';
import '../../data/model/task_model.dart';
import '../../data/blocs/task_member_bloc/task_member_bloc.dart';
import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/buttons/btn_box.dart';
import '../../../../core/widgets/buttons/btn_outline.dart';
import '../components/file_member_name.dart';
import '../note_detail/preview_file.dart';

class CardTaskMember extends StatefulWidget {
  final TaskModel data;
  final String noteId;
  final String status;
  const CardTaskMember({
    super.key,
    required this.data,
    required this.noteId,
    required this.status,
  });

  @override
  State<CardTaskMember> createState() => _CardTaskMemberState();
}

class _CardTaskMemberState extends State<CardTaskMember> {
  List<FileTaskModel> oldFile = [];
  List<File> fileUrl = [];
  List<PlatformFile> platformFileUrl = [];

  @override
  Widget build(BuildContext context) {
    // handle changes file
    void _handleFilesChanged(int index) {
      platformFileUrl.removeAt(index);
      fileUrl.removeAt(index);
      setState(() {});
    }

    // Pick file on device
    void _pickFile() async {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        compressionQuality: 80,
        allowMultiple: true,
        allowedExtensions: ['jpg', 'png', 'pdf'],
      );

      if (result != null && result.files.single.path != null) {
        /// Load result and file details
        // ignore: unused_local_variable
        PlatformFile file = result.files.first;

        /// normal file
        File _file = File(result.files.single.path!);
        setState(() {
          platformFileUrl.add(result.files.first);
          fileUrl.add(_file);
          _handleFilesChanged;
        });
      } else {
        /// User canceled the picker
      }
    }

    // Pick multiple file
    void _pickMultipleFiles() async {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowMultiple: true,
        compressionQuality: 80,
        allowedExtensions: ['jpg', 'png', 'pdf'],
      );

      if (result != null) {
        setState(() {
          platformFileUrl = result.files;
          fileUrl = result.paths.map((path) => File(path!)).toList();
        });
      } else {
        // User canceled the picker
      }
    }

    // Show file have picked
    Widget openFiles() {
      return Column(
        children: [
          const SizedBox(height: 16),
          SizedBox(
            height: platformFileUrl.length * 95,
            width: MediaQuery.of(context).size.width,
            child: Column(
              children: platformFileUrl
                  .map(
                    (e) => FileMemberName(
                      platformFileUrl: e,
                      onClick: () {
                        _handleFilesChanged(platformFileUrl.indexOf(e));
                        // setState(() {});
                      },
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      );
    }

    // Show file have uploaded
    Widget uploadedFile() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('File yang telah diupload'),
          const SizedBox(height: 16),
          Column(
            children: widget.data.file!
                .map(
                  (e) => GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              PreviewFile(url: e.fileUrl, fileName: e.fileName),
                        ),
                      );
                    },
                    child: Column(
                      children: [
                        Container(
                          height: 60,
                          width: MediaQuery.of(context).size.width,
                          margin: const EdgeInsets.only(bottom: 8.0),
                          padding: const EdgeInsets.only(left: 10.0),
                          alignment: Alignment.centerLeft,
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColorNeutral.neutral2),
                            borderRadius: BorderRadius.circular(8),
                            color: Colors.white,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    SvgPicture.asset(
                                      'assets/icons/Document.svg',
                                      color: AppColorPrimary.primary6,
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        e.fileName,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              BlocConsumer<TaskMemberBloc, TaskMemberState>(
                                listener: (context, state) {
                                  state.maybeWhen(
                                    orElse: () {},
                                    successPost: () {
                                      context.read<TaskMemberBloc>().add(
                                        TaskMemberEvent.onFetch(
                                          widget.data.memberId,
                                          widget.data.noteId,
                                        ),
                                      );
                                    },
                                  );
                                },
                                builder: (context, state) {
                                  return state.maybeWhen(
                                    orElse: () {
                                      return IconButton(
                                        onPressed: () {
                                          context.read<TaskMemberBloc>().add(
                                            TaskMemberEvent.onDeleteFileTask(
                                              widget.data.taskId!,
                                              e.id,
                                            ),
                                          );
                                        },
                                        icon: const Icon(
                                          Icons.delete_rounded,
                                          color: AppColorRed.red6,
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      );
    }

    Widget btnSimpan() {
      return BlocConsumer<TaskMemberBloc, TaskMemberState>(
        listener: (context, state) {
          state.maybeWhen(
            orElse: () {},
            successPost: () {
              context.read<TaskMemberBloc>().add(
                TaskMemberEvent.onFetch(
                  widget.data.memberId,
                  widget.data.noteId,
                ),
              );
              // setState(() {});
            },
            success: (_) {
              platformFileUrl = [];
            },
          );
        },
        builder: (context, state) {
          return state.maybeWhen(
            orElse: () {
              return BtnBox(
                btnTtext: 'Simpan',
                btnColor: AppColorPrimary.primary6,
                textColor: AppColorNeutral.neutral1,
                onClick: () {
                  final List<String> listOfname = platformFileUrl
                      .map((e) => e.name)
                      .toList();
                  context.read<TaskMemberBloc>().add(
                    TaskMemberEvent.onUploadFileTask(
                      widget.data.taskId!,
                      fileUrl,
                      listOfname,
                      widget.noteId,
                    ),
                  );
                },
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
          );
        },
      );
    }

    Widget btnUpload() {
      return BtnOutline(
        title: 'Upload',
        titleColor: widget.status == 'completed' || widget.status == 'late'
            ? AppColorNeutral.neutral3
            : AppColorNeutral.neutral10,
        overColor: AppColorNeutral.neutral3,
        outColor: widget.status == 'completed' || widget.status == 'late'
            ? AppColorNeutral.neutral3
            : AppColorNeutral.neutral6,
        onClick: widget.status == 'completed' || widget.status == 'late'
            ? null
            : () {
                showModalBottomSheet(
                  backgroundColor: Colors.transparent,
                  context: context,
                  builder: (context) => Container(
                    height: MediaQuery.of(context).size.height * 0.15,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        //CAMERA FAETURED
                        ElevatedButton(
                          onPressed: () async {
                            if (platformFileUrl.isEmpty) {
                              _pickMultipleFiles();
                            } else {
                              _pickFile();
                            }
                          },
                          style: ButtonStyle(
                            overlayColor: WidgetStateProperty.all(
                              AppColorNeutral.neutral2,
                            ),
                            padding: WidgetStateProperty.all(
                              const EdgeInsets.symmetric(vertical: 10),
                            ),
                            elevation: WidgetStateProperty.all(0),
                            backgroundColor: WidgetStateProperty.all(
                              Colors.white,
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.phone_iphone_rounded,
                                color: Colors.black,
                              ),
                              const SizedBox(width: 32),
                              Text(
                                "Pilih file di HP",
                                style: AppFont.semiBold16,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
      );
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 16),
      decoration: BoxDecoration(
        border: Border.all(color: AppColorNeutral.neutral3),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  widget.data.task,
                  overflow: TextOverflow.ellipsis,
                  style: AppFont.semiBold16,
                ),
              ),
              Row(
                children: [
                  platformFileUrl.isEmpty ? const SizedBox() : btnSimpan(),
                  const SizedBox(width: 8),
                  btnUpload(),
                ],
              ),
              // BTN upload
            ],
          ),
          const SizedBox(height: 4),
          const Divider(),
          // widget file have picked
          platformFileUrl.isEmpty ? SizedBox() : openFiles(),
          const SizedBox(height: 8),
          // widget file have been uploaded
          widget.data.file!.isEmpty
              ? const SizedBox(height: 8)
              : uploadedFile(),
        ],
      ),
    );
  }
}
