import 'package:bantuin_app_v4/core/widgets/buttons/btn_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/form_field/widget_number_field.dart';
import '../../../../core/widgets/form_field/widget_text_field.dart';
import '../../data/bloc/profile_bloc.dart';
import '../../data/models/profile_model.dart';

class EditProfile extends StatefulWidget {
  final ProfileModel user;

  const EditProfile({required this.user, Key? key}) : super(key: key);

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _jobController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _usernameController.text = widget.user.username;
    _emailController.text = widget.user.email;
    _jobController.text = widget.user.job;
    _phoneController.text = widget.user.phone;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        elevation: 0,
        backgroundColor: AppColorNeutral.neutral1,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(
            //     builder: (context) => BottomNav(
            //       currentTab: 3,
            //       currentScreen: ProfileScreen(),
            //     ),
            //   ),
            // );
          },
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Edit Informasi Akun', style: AppFont.semiBold20),
              const SizedBox(height: 36),
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    WidgetTextField(
                      title: 'Username',
                      hintText: 'Username',
                      textController: _usernameController,
                      isNote: true,
                    ),
                    const SizedBox(height: 20.0),
                    WidgetTextField(
                      title: 'Email',
                      hintText: 'Masukkan email',
                      textController: _emailController,
                      onlyRead: true,
                      isNote: true,
                    ),
                    const SizedBox(height: 20.0),
                    WidgetTextField(
                      title: 'Pekerjaan',
                      hintText: 'Masukkan pekerjaan',
                      textController: _jobController,
                      isNote: true,
                    ),
                    const SizedBox(height: 20.0),
                    WidgetNumberField(
                      title: 'No Telepon',
                      hintText: 'Masukkan No Telepon',
                      textController: _phoneController,
                    ),
                    const SizedBox(height: 36.0),
                    BtnBox(
                      btnTtext: 'Simpan',
                      btnColor: AppColorPrimary.primary6,
                      textColor: AppColorNeutral.neutral1,
                      onClick: () {
                        final isValidForm = _formKey.currentState!.validate();
                        if (isValidForm) {
                          ProfileModel newUserData = widget.user.copyWith(
                            username: _usernameController.text,
                            job: _jobController.text,
                            phone: _phoneController.text,
                          );
                          // final data = ProfileModel(
                          //   userId: widget.user.userId,
                          //   username: _usernameController.text,
                          //   email: _emailController.text,
                          //   job: _jobController.text,
                          //   phone: _phoneController.text,
                          //   photo: widget.user.photo,
                          //   point: widget.user.point,
                          //   notesCount: widget.user.notesCount,
                          // );
                          try {
                            context.read<ProfileBloc>().add(
                              ProfileEvent.onEditProfile(newUserData),
                            );
                            //
                            Navigator.pop(context);
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(e.toString())),
                            );
                          }
                        }
                      },
                    ),
                    // ElevatedButton(
                    //   onPressed: () {},
                    //   style: ElevatedButton.styleFrom(
                    //     padding: const EdgeInsets.all(16.0),
                    //     elevation: 0,
                    //     backgroundColor: AppColor.activeColor,
                    //   ),
                    //   child: SizedBox(
                    //     width: MediaQuery.of(context).size.width,
                    //     child: Text(
                    //       'Simpan',
                    //       style: AppFont.medium16.copyWith(
                    //         color: AppColorNeutral.neutral1,
                    //       ),
                    //       textAlign: TextAlign.center,
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
