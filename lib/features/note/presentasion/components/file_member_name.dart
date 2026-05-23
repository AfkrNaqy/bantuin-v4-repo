import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/constant.dart';

class FileMemberName extends StatelessWidget {
  final PlatformFile platformFileUrl;
  final VoidCallback? onClick;
  const FileMemberName({
    super.key,
    required this.platformFileUrl,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Navigator.push(context, MaterialPageRoute(builder: (context) => ,));
      },
      child: Container(
        height: 60,
        width: MediaQuery.of(context).size.width,
        margin: const EdgeInsets.only(bottom: 8.0),
        padding: const EdgeInsets.only(left: 10.0),
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: AppColorNeutral.neutral2,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: 280,
              child: Text(
                platformFileUrl.name,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            IconButton(
              onPressed: onClick,
              icon: const Icon(
                Icons.delete_rounded,
                color: AppColorRed.red6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
