import 'package:flutter/material.dart';

import '../../../../core/constants/constant.dart';

class StatusCompCard extends StatefulWidget {
  final String status;
  const StatusCompCard({
    super.key,
    required this.status,
  });

  @override
  State<StatusCompCard> createState() => _StatusCompCardState();
}

class _StatusCompCardState extends State<StatusCompCard> {
  late Color statusColor;
  late Color statusTextColor;
  late String statusText;
  void _getColor() {
    if (widget.status == '0%') {
      statusColor = AppColorRed.red3;
      statusTextColor = AppColorRed.red6;
    } else if (widget.status == 'completed' || widget.status == '100%') {
      statusColor = AppColor.completeColor;
      statusTextColor = Color.fromARGB(255, 14, 96, 39);
    } else {
      statusColor = AppColor.halfToFull;
      statusTextColor = Color.fromARGB(255, 197, 79, 0);
    }
  }

  void _getStatus() {
    if (widget.status == 'completed') {
      statusText = 'Catatan Selesai';
    }
    if (widget.status == 'late') {
      statusText = 'Anda Telat';
    } else {
      statusText = widget.status;
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    _getStatus();
    _getColor();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4.0),
      decoration: BoxDecoration(
        color: statusColor,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Text(
        statusText,
        style: AppFont.regular14.copyWith(color: statusTextColor),
      ),
    );
  }
}

class NoteType extends StatefulWidget {
  final String noteTypeConvert;
  const NoteType({
    super.key,
    required this.noteTypeConvert,
  });

  @override
  State<NoteType> createState() => _NoteTypeState();
}

class _NoteTypeState extends State<NoteType> {
  late String noteType;
  late Color colorType;
  late Color colorTextType;

  void _getNoteType() {
    if (widget.noteTypeConvert == 'personal') {
      colorTextType = AppColorNeutral.neutral10;
      colorType = AppColorNeutral.neutral3;
    }
    if (widget.noteTypeConvert == 'collaboration') {
      colorTextType = AppColorPrimary.primary6;
      colorType = AppColorPrimary.primary3;
    }
  }

  @override
  void initState() {
    if (widget.noteTypeConvert == 'team') {
      noteType = 'Tim';
    } else if (widget.noteTypeConvert == 'collaboration') {
      noteType = 'Kolaborasi';
    } else {
      noteType = 'Personal';
    }

    // switch (widget.noteTypeConvert) {
    //   case 'team':
    //     noteType = 'Tim';
    //     break;
    //   case 'collaboration':
    //     noteType = 'Kolaborasi';
    //     break;
    //   default:
    //     noteType = 'Personal';
    //     break;
    // }
    _getNoteType();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      decoration: BoxDecoration(
        color: AppColorPrimary.primary3,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Text(
        noteType,
        style: AppFont.medium16.copyWith(color: AppColorPrimary.primary6),
      ),
    );
  }
}
