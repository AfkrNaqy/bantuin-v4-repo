import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/buttons/btn_outline.dart';
import '../../../../core/widgets/buttons/btn_small.dart';
import '../../../../core/widgets/loading/widget_image_network.dart';
import '../../../profile/data/models/user_field_model.dart';
import '../../data/blocs/team_cubit/team_cubit.dart';

class CardMemberData extends StatelessWidget {
  final String teamId;
  final UserFieldModel memberData;
  final bool isOwner;
  final bool isFirst;
  const CardMemberData({
    super.key,
    required this.teamId,
    required this.memberData,
    required this.isOwner,
    required this.isFirst,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8.0),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColorNeutral.neutral2),
        borderRadius: BorderRadius.circular(6.0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              WidgetImageNetwork(
                height: 60,
                width: 60,
                imageUrl: memberData.photo,
              ),
              const SizedBox(width: 18),
              isFirst
                  ? RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: memberData.username,
                            style: AppFont.semiBold16,
                          ),
                          TextSpan(text: ' (Admin)', style: AppFont.regular14),
                        ],
                      ),
                    )
                  : Text(memberData.username, style: AppFont.semiBold16),
            ],
          ),
          isFirst
              ? const SizedBox()
              : isOwner
              ? _btnDeleteMember(context)
              : const SizedBox(),
        ],
      ),
    );
  }

  IconButton _btnDeleteMember(BuildContext context) {
    return IconButton(
      splashColor: AppColorPrimary.primary6,
      onPressed: () {
        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: Text(
                'Apakah anda yakin ingin mengeluarkan anggota ini?',
                textAlign: TextAlign.center,
                style: AppFont.semiBold16,
              ),
              actions: [
                Row(
                  children: [
                    Expanded(
                      child: BtnOutline(
                        title: 'Batal',
                        titleColor: AppColorNeutral.neutral10,
                        overColor: AppColorNeutral.neutral3,
                        outColor: AppColorNeutral.neutral3,
                        onClick: () {
                          Navigator.pop(context);
                          Navigator.pop(context);
                        },
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: BtnSmall(
                        title: 'Iya',
                        titleColor: AppColorRed.red1,
                        overColor: AppColorRed.red3,
                        btnColor: AppColorRed.red6,
                        onClick: () {
                          context.read<TeamCubit>().deleteMember(
                            teamId,
                            memberData.userId,
                          );
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        );
      },
      icon: SvgPicture.asset(
        'assets/icons/Thrash.svg',
        color: AppColorRed.red6,
      ),
    );
  }

  // AlertDialog popupDeleteMember(BuildContext context) {
  //   return AlertDialog(
  //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  //     title: Text(
  //       'Apakah anda yakin ingin mengeluarkan anggota ini?',
  //       textAlign: TextAlign.center,
  //       style: AppFont.semiBold16,
  //     ),
  //     actions: [
  //       SizedBox(
  //         width: MediaQuery.of(context).size.width,
  //         // alignment: Alignment.center,
  //         child: Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           children: [
  //             Expanded(
  //               child: BtnOutline(
  //                 title: 'Batal',
  //                 titleColor: AppColorNeutral.neutral10,
  //                 overColor: AppColorNeutral.neutral3,
  //                 outColor: AppColorNeutral.neutral3,
  //                 onClick: () {
  //                   Navigator.pop(context);
  //                 },
  //               ),
  //             ),
  //             SizedBox(width: 10),
  //             Expanded(
  //               child: BtnSmall(
  //                 title: 'Iya',
  //                 titleColor: AppColorRed.red1,
  //                 overColor: AppColorRed.red3,
  //                 btnColor: AppColorRed.red6,
  //                 onClick: () {
  //                   context.read<TeamCubit>().deleteMember(
  //                     teamId,
  //                     memberData.userId,
  //                   );
  //                 },
  //               ),
  //             ),
  //           ],
  //         ),
  //       ),
  //     ],
  //   );
  // }
}
