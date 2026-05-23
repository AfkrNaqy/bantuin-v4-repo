import 'package:flutter/material.dart';
import 'package:timeline_tile/timeline_tile.dart';

import '../../../../core/constants/constant.dart';

class ComponentTracking extends StatelessWidget {
  final int index;
  final int? lengthOfHistory;
  final String? fileUrl;
  final String? fileName;
  final String user;
  final String message;
  final String date;
  const ComponentTracking({
    super.key,
    required this.index,
    required this.user,
    required this.message,
    required this.date,
    this.lengthOfHistory,
    this.fileName,
    this.fileUrl,
  });

  @override
  Widget build(BuildContext context) {
    // final history = Provider.of<HistoryViewModel>(context, listen: false);
    return TimelineTile(
      indicatorStyle: const IndicatorStyle(
        width: 12,
        height: 12,
      ),
      afterLineStyle: const LineStyle(
        color: Color.fromARGB(255, 193, 199, 205),
        thickness: 1,
      ),
      beforeLineStyle: const LineStyle(
        color: Color.fromARGB(255, 193, 199, 205),
        thickness: 1,
      ),
      isFirst: index == 0 ? true : false,
      isLast: index == lengthOfHistory ? true : false,
      endChild: Container(
        margin: const EdgeInsets.symmetric(horizontal: 27, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              date,
              style: AppFont.medium16,
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              children: [
                RichText(
                  overflow: TextOverflow.visible,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: user,
                        style: AppFont.semiBold16,
                      ),
                      TextSpan(
                        text: " $message.",
                        style: AppFont.medium16,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            // message.compareTo("mengupload file") == 0
            //     ? BtnTextReguler(
            //         btnText: "Lihat file",
            //         textColor: AppColorPrimary.primary6,
            //         onClick: () {
            //           Navigator.push(
            //               context,
            //               MaterialPageRoute(
            //                 builder: (context) =>
            //                     PreviewFile(url: fileUrl!, fileName: fileName!),
            //               ));
            //         },
            //       )
            //     : const SizedBox(),
          ],
        ),
      ),
    );
  }
}
