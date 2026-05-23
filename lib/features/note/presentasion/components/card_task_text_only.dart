import 'package:flutter/material.dart';

import '../../data/model/task_model.dart';
import '../../../../core/constants/constant.dart';

class CardTaskTextOnly extends StatelessWidget {
  final TaskModel taskModel;
  const CardTaskTextOnly({super.key, required this.taskModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 5),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: AppColorNeutral.neutral3),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: 220,
                child: Text(
                  taskModel.task,
                  style: AppFont.medium16,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                taskModel.isUploaded! ? 'Sudah Upload' : 'Belum Upload',
                style: AppFont.medium16.copyWith(
                  color: taskModel.isUploaded!
                      ? AppColorPrimary.primary6
                      : AppColorRed.red6,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
