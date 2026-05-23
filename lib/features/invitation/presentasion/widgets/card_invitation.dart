import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../data/models/invitation_model.dart';
import '../../data/bloc/invitation_bloc.dart';
import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/buttons/btn_outline.dart';
import '../../../../core/widgets/buttons/btn_small.dart';

class CardInvitation extends StatelessWidget {
  final InvitationModel invitation;
  const CardInvitation({super.key, required this.invitation});

  @override
  Widget build(BuildContext context) {
    var startTime = invitation
        .createdAt; // TODO: change this to your DateTime from firebase
    var currentTime = DateTime.now();
    var diff = currentTime.difference(startTime).inMinutes;
    final invData = invitation;
    String diffStatus = 'menit';
    switch (diff) {
      case > 24:
        diff = currentTime.difference(startTime).inDays;
        diffStatus = 'hari';
        break;
      case > 60:
        diff = currentTime.difference(startTime).inHours;
        diffStatus = 'jam';
        break;
      default:
        diff;
        diffStatus;
    }
    // bool isEnable = true;
    return Container(
      height: 200,
      width: MediaQuery.of(context).size.width,
      decoration: const BoxDecoration(
        color: AppColorNeutral.neutral1,
        border: Border(
          bottom: BorderSide(color: AppColorNeutral.neutral3),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  height: 60,
                  width: 70,
                  alignment: Alignment.topCenter,
                  margin: const EdgeInsets.only(right: 16),
                  decoration: BoxDecoration(
                    // borderRadius: BorderRadius.circular(50),
                    color: AppColorPrimary.primary2,
                    shape: BoxShape.circle,
                    image: DecorationImage(
                        fit: BoxFit.fill,
                        image: NetworkImage(invitation.sender.photo)),
                  ),
                  child: Text(''),
                ),
              ],
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //Text Component
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                                text: invData.sender.username,
                                style: AppFont.semiBold16),
                            TextSpan(
                                text: " ${invData.message}.",
                                style: AppFont.medium16),
                          ],
                        ),
                      ),
                      Text('$diff $diffStatus yang lalu',
                          style: AppFont.regular14
                              .copyWith(color: AppColorNeutral.neutral5)),
                      const SizedBox(height: 12),
                      invData.teamId! == 'null'
                          ? Row(
                              spacing: 8,
                              children: [
                                SvgPicture.asset(
                                  'assets/icons/Task 2.svg',
                                  height: 25,
                                  width: 25,
                                  color: AppColorPrimary.primary6,
                                ),
                                Text(
                                  invData.note!,
                                  style: AppFont.medium16.copyWith(
                                      color: AppColorPrimary.primary6),
                                ),
                              ],
                            )
                          : Row(
                              spacing: 8,
                              children: [
                                SvgPicture.asset(
                                  'assets/icons/Team_Icon.svg',
                                  height: 25,
                                  width: 25,
                                  color: AppColorPrimary.primary6,
                                ),
                                Text(
                                  invData.teamName!,
                                  style: AppFont.medium16.copyWith(
                                      color: AppColorPrimary.primary6),
                                ),
                              ],
                            ),
                    ],
                  ),
                  //Button Component
                  SizedBox(
                    height: 45,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        BtnOutline(
                          onClick: () {
                            context.read<InvitationBloc>().add(
                                InvitationEvent.onConfirm(
                                    invitation.invitationId!, 'tolak'));
                            context
                                .read<InvitationBloc>()
                                .add(const InvitationEvent.onFetch());
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                              content: Text(
                                  'Anda menolak undangan dari : ${invitation.sender.username}'),
                              backgroundColor: AppColorRed.red6,
                            ));
                          },
                          title: "Tolak",
                          outColor: AppColorRed.red6,
                          titleColor: AppColorRed.red6,
                          overColor: AppColorRed.red3,
                        ),
                        const SizedBox(width: 10),
                        BtnSmall(
                          onClick: () {
                            context.read<InvitationBloc>().add(
                                InvitationEvent.onConfirm(
                                    invitation.invitationId!, 'terima'));
                            context
                                .read<InvitationBloc>()
                                .add(const InvitationEvent.onFetch());
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                              content: Text(
                                  'Anda menerima undangan dari : ${invitation.sender.username}'),
                              backgroundColor: AppColorPrimary.primary6,
                            ));
                          },
                          title: "Terima",
                          overColor: AppColorPrimary.primary4,
                          titleColor: AppColorNeutral.neutral1,
                          btnColor: AppColorPrimary.primary6,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
