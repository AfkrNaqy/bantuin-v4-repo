import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class MemberPreviewFile extends StatefulWidget {
  final PlatformFile url;
  final bool? isAdmin;
  const MemberPreviewFile({super.key, required this.url, this.isAdmin});

  @override
  State<MemberPreviewFile> createState() => _MemberPreviewFileState();
}

class _MemberPreviewFileState extends State<MemberPreviewFile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
          color: Colors.black,
        ),
      ),
      body: Container(
        alignment: Alignment.center,
        child: widget.url.extension == 'jpg' || widget.url.extension == 'png'
            ? Image.file(File(widget.url.path!))
            : widget.url.extension == 'pdf'
            ? SfPdfViewer.file(File(widget.url.path!))
            : const SizedBox(),
      ),
    );
  }
}
