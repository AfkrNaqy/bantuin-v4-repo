import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/constant.dart';


class ProfileComp extends StatelessWidget {
  final String data, isi;
  const ProfileComp({
    super.key,
    required this.data,
    required this.isi,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            this.data,
            style: AppFont.medium16.copyWith(color: AppColorNeutral.neutral5),
          ),
          // const SizedBox(height: 4),
          Text(
            this.isi,
            style: AppFont.medium16.copyWith(color: AppColorNeutral.neutral10),
          ),
        ],
      ),
    );
  }
}
