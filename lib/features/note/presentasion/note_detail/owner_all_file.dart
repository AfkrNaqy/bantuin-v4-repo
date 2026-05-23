import 'package:flutter/material.dart';

import '../../../../core/constants/constant.dart';
import '../../data/model/task_model.dart';
import '../components/card_all_file.dart';


class OwnerAllFile extends StatefulWidget {
  final List<TaskModel> listOfFile;
  const OwnerAllFile({super.key, required this.listOfFile});

  @override
  State<OwnerAllFile> createState() => _OwnerAllFileState();
}

class _OwnerAllFileState extends State<OwnerAllFile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Semua Dokumen',
          style: AppFont.regular20,
        ),
        centerTitle: true,
        toolbarHeight: 80,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back,
            color: AppColorNeutral.neutral10,
          ),
        ),
      ),
      body: Container(
        margin: const EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: widget.listOfFile.length,
          itemBuilder: (context, index) {
            final data = widget.listOfFile[index];
            return CardAllFile(data: data);
          },
        ),
      ),
    );
  }
}
