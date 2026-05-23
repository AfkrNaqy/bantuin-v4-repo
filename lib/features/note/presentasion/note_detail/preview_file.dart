import 'dart:isolate';
import 'dart:ui';

import 'package:awesome_snackbar_content/awesome_snackbar_content.dart'; 
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class PreviewFile extends StatefulWidget {
  final String fileName;
  final String url;
  const PreviewFile({super.key, required this.url, required this.fileName});

  @override
  State<PreviewFile> createState() => _PreviewFileState();
}

class _PreviewFileState extends State<PreviewFile> {
  // late DownloaderUtils options;
  // late DownloaderCore core;
  late final String path;
  ReceivePort _port = ReceivePort();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    FlutterDownloader.registerCallback(downloadCallback);
    IsolateNameServer.registerPortWithName(
        _port.sendPort, 'downloader_send_port');
    _port.listen((dynamic data) {
      // String id = data[0];
      // int progress = data[2];
      DownloadTaskStatus status = data[1];
      if (status == DownloadTaskStatus.complete) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Download Berhasil'),
          ),
        );
      }

      if (status == DownloadTaskStatus.failed) {
        ScaffoldMessenger.of(context).showMaterialBanner(
          const MaterialBanner(
            elevation: 0,
            backgroundColor: Colors.transparent,
            forceActionsBelow: true,
            // content: Text('Gagal'),
            content: AwesomeSnackbarContent(
              title: 'Gagal!!',
              message: 'Gagal unduh file',
              contentType: ContentType.failure,
              inMaterialBanner: true,
            ),
            actions: [SizedBox.shrink()],
          ),
        );
      }

      setState(() {});
    });

    FlutterDownloader.registerCallback(downloadCallback);
  }

  @override
  void dispose() {
    IsolateNameServer.removePortNameMapping('downloader_send_port');
    super.dispose();
  }

  @pragma('vm:entry-point')
  static void downloadCallback(String id, int status, int progress) {
    final SendPort? send =
        IsolateNameServer.lookupPortByName('downloader_send_port');
    send!.send([id, status, progress]);
  }

  Future download(String url) async {
    final plugin = DeviceInfoPlugin();
    final android = await plugin.androidInfo;
    // await Permission.storage.request();
    // var status = await Permission.storage.request();
    final baseStorage = await getExternalStorageDirectories();
    final storageStatus = android.version.sdkInt < 33
        ? await Permission.storage.request()
        : PermissionStatus.granted;
    if (storageStatus.isGranted) {
      // We didn't ask for permission yet or the permission has been denied before but not permanently.
      await FlutterDownloader.enqueue(
        fileName: widget.fileName,
        url: url,
        headers: {}, // optional: header send with url (auth token etc)
        savedDir: baseStorage!.first.path,
        showNotification:
            true, // show download progress in status bar (for Android)
        openFileFromNotification:
            true, // click on notification to open downloaded file (for Android)
        saveInPublicStorage: true,
        requiresStorageNotLow: false,
      );
    }
  }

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
        actions: [
          IconButton(
            onPressed: () {
              download(widget.url);
            },
            icon: Icon(Icons.download_sharp),
            color: Colors.black,
          )
        ],
      ),
      body: Container(
        alignment: Alignment.center,
        child: Image.network(widget.url),
      ),
    );
  }
}
