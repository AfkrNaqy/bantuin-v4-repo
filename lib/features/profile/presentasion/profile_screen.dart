import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/constants/constant.dart';
import '../../../core/widgets/loading/widget_loading_screen.dart';
import '../../../core/widgets/buttons/btn_box.dart';
import '../../../core/widgets/buttons/btn_text_reguler.dart';
import '../data/bloc/profile_bloc.dart';
import '../../auth/data/auth_bloc/auth_bloc.dart';
import '../../auth/presentasion/login_screen.dart';
import 'edit_profile/edit_password.dart';
import 'edit_profile/edit_profile.dart';
import 'edit_profile/image_preview.dart';
import 'components/profile_comp.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // PlatformFile platformFileUrl = PlatformFile(name: '', size: 0, path: '');
  File? _image;
  final picker = ImagePicker();
  @override
  void initState() {
    // TODO: implement initState
    // context.read<ProfileBloc>().add(ProfileEvent.onStarted());
    context.read<ProfileBloc>().add(const ProfileEvent.onStarted());
    super.initState();
  }

  Future<File?> _getImage() async {
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1080, // Membatasi lebar gambar
      maxHeight: 1080, // Membatasi tinggi gambar
      imageQuality: 80,
    );

    if (pickedFile != null) {
      final file = File(pickedFile.path);
      setState(() {
        _image = file;
      });
      return file;
    }
    return null;
  }

  //OLD

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, profileState) {
            return profileState.maybeWhen(
              orElse: () {
                return const Center(child: Text("Something Wrong"));
              },
              loading: () {
                return const WidgetLoadingScreen();
              },
              success: (userProfile) {
                return SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 50),
                    child: SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            height: 200,
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              image: DecorationImage(
                                image: NetworkImage(userProfile.photo),
                                fit: BoxFit.contain,
                              ),
                            ),
                            child: const Text(" "),
                          ),
                          BtnTextReguler(
                            btnText: 'Ubah Gambar',
                            textColor: AppColorPrimary.primary6,
                            textStyle: AppFont.regular16w400.copyWith(
                              color: AppColorPrimary.primary6,
                            ),
                            onClick: () async {
                              final selectedImage = await _getImage();
                              if (selectedImage != null && mounted) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        ImagePreview(image: selectedImage),
                                  ),
                                );
                              }
                            },
                          ),
                          // DATA USER
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 24,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Informasi Personal",
                                      style: AppFont.semiBold20,
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                EditProfile(user: userProfile),
                                          ),
                                        );
                                      },
                                      child: Text(
                                        "Ubah",
                                        style: AppFont.medium16.copyWith(
                                          color: AppColorPrimary.primary6,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                ProfileComp(
                                  data: "Nama",
                                  isi: userProfile.username,
                                ),
                                ProfileComp(
                                  data: "Email",
                                  isi: userProfile.email,
                                ),
                                ProfileComp(
                                  data: "Pekerjaan",
                                  isi: userProfile.job,
                                ),
                                ProfileComp(
                                  data: "Nomor Telepon",
                                  isi: userProfile.phone,
                                ),
                              ],
                            ),
                          ),
                          //Batas data pribadi
                          // UBAH PASSWORD
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 50.0,
                            ),
                            child: BtnBox(
                              btnTtext: 'Ubah Password',
                              btnColor: AppColorPrimary.primary6,
                              textColor: AppColorNeutral.neutral1,
                              onClick: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const EditPassword(),
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 8),
                          // BTN KELUAR
                          BlocConsumer<AuthBloc, AuthState>(
                            builder: (context, state) {
                              return state.maybeWhen(
                                orElse: () {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 50.0,
                                    ),
                                    child: BtnBox(
                                      btnTtext: 'Keluar',
                                      btnColor: AppColorRed.red6,
                                      textColor: AppColorNeutral.neutral1,
                                      onClick: () {
                                        context.read<AuthBloc>().add(
                                          const AuthEvent.logout(),
                                        );
                                      },
                                    ),
                                  );
                                },
                                loading: () {
                                  return const WidgetLoadingScreen();
                                },
                              );
                            },
                            listener: (context, state) {
                              state.maybeWhen(
                                orElse: () {},
                                success: (_) {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const LoginScreen(),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
