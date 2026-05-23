import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/constant.dart';
import '../../data/model/file_task_model.dart';
import '../note_detail/preview_file.dart';

class CardDetailFile extends StatelessWidget {
  const CardDetailFile({
    super.key,
    required this.data,
  });

  final FileTaskModel data;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 5),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => PreviewFile(
                        url: data.fileUrl,
                        fileName: data.fileName,
                      )));
        },
        child: Container(
          height: 60,
          width: MediaQuery.of(context).size.width,
          margin: const EdgeInsets.only(bottom: 8.0),
          padding: const EdgeInsets.only(left: 10.0, right: 16),
          alignment: Alignment.centerLeft,
          decoration: BoxDecoration(
            border: Border.all(color: AppColorNeutral.neutral2),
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
              SizedBox(
                width: 160,
                child: Text(
                  data.fileName,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 20),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20.0),
                child: VerticalDivider(
                  width: 5,
                  color: Colors.grey.shade400,
                  thickness: 1.5,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Text(
                  'Dari ${data.memberName}',
                  style: AppFont.regular14,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
