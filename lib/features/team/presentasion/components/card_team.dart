import 'package:flutter/material.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/loading/widget_image_network.dart';
import '../../data/models/team_model.dart';
import '../note_team/team_workspace_v2.dart';


class CardTeam extends StatelessWidget {
  final TeamModel teamModel;
  const CardTeam({super.key, required this.teamModel});

  @override
  Widget build(BuildContext context) {
    final listOfMember = teamModel.member;
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => TeamWorkspaceV2(teamModel: teamModel),
          ),
        );
      },
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(16.0),
        ),
        padding: const EdgeInsets.all(10.0),
        margin: const EdgeInsets.only(bottom: 16.0),
        child: Row(
          children: [
            Container(
              margin: const EdgeInsets.all(8),
              // color: AppColor.activeColor,
              child: WidgetImageNetwork(
                height: 80,
                width: 80,
                imageUrl: teamModel.img,
              ),
            ),
            const SizedBox(width: 16.0),
            Container(
              padding: const EdgeInsets.only(top: 8.0),
              width: MediaQuery.of(context).size.width * 0.5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  Text(
                    teamModel.name,
                    style: AppFont.semiBold16w500,
                    overflow: TextOverflow.ellipsis,
                  ),
                  listOfMember.isEmpty
                      ? Text(
                          'Belum ada member',
                          style: AppFont.regular14,
                        )
                      : SizedBox(
                          height: 60,
                          width: MediaQuery.of(context).size.width * 0.5,
                          child: listOfMember.length > 4
                              ? Row(
                                  children: [
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width *
                                          0.25,
                                      child: Stack(
                                        children: List.generate(
                                          0,
                                          (index) {
                                            final memberData =
                                                listOfMember[index];
                                            double position = index * 25;
                                            return Positioned(
                                              left: position,
                                              child: CircleAvatar(
                                                backgroundImage: NetworkImage(
                                                    memberData.photo),
                                                radius: 20,
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                    Text(
                                      ' + ${listOfMember.length - 4} Orang',
                                      style: AppFont.regular14,
                                    ),
                                  ],
                                )
                              : SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.25,
                                  child: Stack(
                                    children: List.generate(
                                      listOfMember.length,
                                      (index) {
                                        final memberData = listOfMember[index];
                                        double position = index * 25;
                                        return Positioned(
                                          left: position,
                                          child: CircleAvatar(
                                            backgroundImage:
                                                NetworkImage(memberData.photo),
                                            radius: 16,
                                          ),
                                        );
                                      },
                                    ),
                                  ),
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
