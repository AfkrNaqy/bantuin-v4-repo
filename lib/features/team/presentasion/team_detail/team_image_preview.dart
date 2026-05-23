import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/buttons/btn_box.dart';
import '../../data/blocs/team_cubit/team_cubit.dart';


class TeamImagePreview extends StatelessWidget {
  final String teamId;
  final File image;
  const TeamImagePreview({
    super.key,
    required this.image,
    required this.teamId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.center,
        margin: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.file(
              image,
              height: MediaQuery.of(context).size.height * 0.71,
              // width: 200,
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: BtnBox(
          btnTtext: 'Simpan',
          btnColor: AppColorPrimary.primary6,
          textColor: AppColorNeutral.neutral1,
          onClick: () {
            context.read<TeamCubit>().editTeamImage(teamId, image);
            Navigator.pop(context);
          },
        ),
      ),
    );
  }
}
