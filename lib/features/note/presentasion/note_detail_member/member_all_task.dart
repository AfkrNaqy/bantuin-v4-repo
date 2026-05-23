import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/blocs/task_member_bloc/task_member_bloc.dart';
import '../../data/model/note_model.dart';
import '../components/card_task_member.dart';

class MemberAllTask extends StatefulWidget {
  final NoteModel noteModel;
  const MemberAllTask({super.key, required this.noteModel});

  @override
  State<MemberAllTask> createState() => _MemberAllTaskState();
}

class _MemberAllTaskState extends State<MemberAllTask> {
  @override
  void initState() {
    context
        .read<TaskMemberBloc>()
        .add(TaskMemberEvent.onGetTaskWhenMember(widget.noteModel.noteId!));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
          color: Colors.black,
        ),
      ),
      body: Container(
        height: MediaQuery.of(context).size.height * 0.89,
        margin: const EdgeInsets.all(16),
        child: BlocListener<TaskMemberBloc, TaskMemberState>(
          listener: (context, state) {
            state.maybeWhen(
              orElse: () {},
              successPost: () {
                context.read<TaskMemberBloc>().add(
                    TaskMemberEvent.onGetTaskWhenMember(
                        widget.noteModel.noteId!));
              },
            );
          },
          child: BlocBuilder<TaskMemberBloc, TaskMemberState>(
            builder: (context, state) {
              return state.maybeWhen(
                orElse: () => const Center(
                  child: Text('Terjadi Kesalahan'),
                ),
                loading: () => const Center(
                  child: CircularProgressIndicator(),
                ),
                success: (listOfTask) {
                  return ListView.builder(
                    itemCount: listOfTask.length,
                    itemBuilder: (context, index) {
                      final data = listOfTask[index];
                      return CardTaskMember(
                        data: data,
                        noteId: widget.noteModel.noteId!,
                        status: widget.noteModel.status,
                      );
                      // return CardTaskMember(
                      //   data: data,
                      //   noteId: widget.noteModel.noteId,
                      //   status: widget.noteModel.note.status,
                      // );
                    },
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
