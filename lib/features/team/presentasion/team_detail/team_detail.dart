import 'package:bantuin_app_v4/features/profile/data/bloc/profile_bloc.dart';
import 'package:bantuin_app_v4/features/team/data/blocs/team_detail_cubit/team_detail_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/buttons/btn_box.dart';
import '../../../../core/widgets/buttons/btn_outline.dart';
import '../../../../core/widgets/buttons/btn_small.dart';
import '../../../../core/widgets/loading/widget_image_network.dart';
import '../../data/blocs/team_cubit/team_cubit.dart';
import '../../data/models/team_model.dart';
import '../team_form/edit_team_form.dart';
// import 'dart:io';
// import 'package:image_picker/image_picker.dart';

class TeamDetail extends StatefulWidget {
  final TeamModel teamModel;
  const TeamDetail({super.key, required this.teamModel});

  @override
  State<TeamDetail> createState() => _TeamDetailState();
}

class _TeamDetailState extends State<TeamDetail> {
  // File? _image;
  // final picker = ImagePicker();

  // Future<void> _getImage() async {
  //   final pickedFile = await picker.pickImage(source: ImageSource.gallery);

  //   setState(() {
  //     if (pickedFile != null) {
  //       _image = File(pickedFile.path);
  //     }
  //   });
  // }

  @override
  void initState() {
    context.read<ProfileBloc>().add(ProfileEvent.onStarted());
    super.initState();
  }

  BtnBox _btnDeleteTim(BuildContext context, TeamModel teamDetail) {
    return BtnBox(
      btnTtext: 'Hapus Tim',
      btnColor: AppColorRed.red6,
      textColor: AppColorNeutral.neutral1,
      onClick: () {
        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: Text(
                'Apakah anda yakin untuk menghapus tim?',
                textAlign: TextAlign.center,
                style: AppFont.semiBold16,
              ),
              content: Text(
                'Semua catatan dan kolom tim akan terhapus',
                textAlign: TextAlign.center,
                style: AppFont.regular14.copyWith(
                  color: AppColorNeutral.neutral5,
                ),
              ),
              actions: [
                Container(
                  width: MediaQuery.of(context).size.width,
                  alignment: Alignment.center,
                  child: Row(
                    spacing: 10,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: BtnOutline(
                          title: 'Batal',
                          titleColor: AppColorNeutral.neutral10,
                          overColor: AppColorNeutral.neutral3,
                          outColor: AppColorNeutral.neutral3,
                          onClick: () {
                            Navigator.pop(context);
                          },
                        ),
                      ),
                      Expanded(
                        child: BtnSmall(
                          title: 'Iya',
                          titleColor: AppColorRed.red1,
                          overColor: AppColorRed.red3,
                          btnColor: AppColorRed.red6,
                          onClick: () {
                            context.read<TeamCubit>().deleteTeam(
                              teamDetail.teamId!,
                            );
                            Navigator.pop(context);
                            Navigator.pop(context);
                            Navigator.pop(context);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
          color: Colors.black,
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: BlocConsumer<TeamDetailCubit, TeamDetailState>(
        listener: (context, state) {
          state.maybeWhen(
            orElse: () {},
            successPost: () => context.read<TeamDetailCubit>().getTeamById(
              widget.teamModel.teamId!,
            ),
          );
        },
        builder: (context, state) {
          return state.maybeWhen(
            orElse: () => SizedBox(),
            loading: () => Center(child: CircularProgressIndicator()),
            success: (teamDetail) {
              final ownerId = teamDetail.ownerId;
              bool isOwner = true;
              return Container(
                margin: const EdgeInsets.all(16),
                child: BlocBuilder<ProfileBloc, ProfileState>(
                  builder: (context, state) {
                    return state.maybeWhen(
                      orElse: () => SizedBox(),
                      success: (userProfile) {
                        if (ownerId != userProfile.userId!) {
                          isOwner = false;
                        }
                        return Column(
                          children: [
                            WidgetImageNetwork(
                              height: 170,
                              width: 170,
                              imageUrl: teamDetail.img,
                            ),
                            const SizedBox(height: 36.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Informasi Tim',
                                  style: AppFont.semiBold20,
                                ),
                                // logic user login as admin team
                                isOwner
                                    ? InkWell(
                                        onTap: () {
                                          Navigator.of(context).push(
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  EditTeamForm(
                                                    teamModel: teamDetail,
                                                  ),
                                            ),
                                          );
                                        },
                                        child: Text(
                                          'Ubah',
                                          style: AppFont.medium16.copyWith(
                                            color: AppColorPrimary.primary6,
                                          ),
                                        ),
                                      )
                                    : SizedBox(),
                              ],
                            ),
                            const SizedBox(height: 24.0),
                            Container(
                              alignment: Alignment.centerLeft,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Nama Tim',
                                    style: AppFont.medium16.copyWith(
                                      color: AppColorNeutral.neutral4,
                                    ),
                                  ),
                                  const SizedBox(height: 10.0),
                                  Text(
                                    teamDetail.name,
                                    style: AppFont.semiBold16,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 24.0),
                            const Divider(
                              thickness: 1,
                              color: AppColorNeutral.neutral2,
                            ),
                            // Logic user login as admin team
                            isOwner
                                ? _btnDeleteTim(context, teamDetail)
                                : SizedBox(),
                          ],
                        );
                      },
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
