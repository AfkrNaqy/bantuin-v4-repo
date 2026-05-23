import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/constant.dart';
import '../../data/model/task_model.dart';
import '../note_detail/preview_file.dart';

class CardAllFile extends StatelessWidget {
  const CardAllFile({
    super.key,
    required this.data,
  });

  final TaskModel data;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 16),
      decoration: BoxDecoration(
          border: Border.all(color: AppColorNeutral.neutral3),
          borderRadius: BorderRadius.circular(4)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${data.task} - ${data.memberName}',
            style: AppFont.semiBold16,
          ),
          const SizedBox(height: 4),
          const Divider(),
          const SizedBox(height: 16),
          data.file!.isEmpty
              ? const Center(
                  child: Text('Belum ada file'),
                )
              : Column(
                  children: data.file!
                      .map(
                        (e) => GestureDetector(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => PreviewFile(
                                          url: e.fileUrl,
                                          fileName: e.fileName,
                                        )));
                          },
                          child: Container(
                            height: 60,
                            width: MediaQuery.of(context).size.width,
                            margin: const EdgeInsets.only(bottom: 8.0),
                            padding:
                                const EdgeInsets.only(left: 10.0, right: 24),
                            alignment: Alignment.centerLeft,
                            decoration: BoxDecoration(
                              border:
                                  Border.all(color: AppColorNeutral.neutral2),
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.white,
                            ),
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
                        ),
                      )
                      .toList(),
                ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
