import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/buttons/btn_box.dart';
import '../../../../core/widgets/form_field/widget_password_field.dart';
import '../../data/bloc/profile_bloc.dart';


class EditPassword extends StatefulWidget {
  const EditPassword({super.key});

  @override
  State<EditPassword> createState() => _EditPasswordState();
}

class _EditPasswordState extends State<EditPassword> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _passwordNewController = TextEditingController();
  final TextEditingController _passwordConfirmationController =
      TextEditingController();
  bool obscure = true;
  bool obscure2 = true;
  bool obscure3 = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
          color: Colors.black,
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Ubah Kata Sandi',
                style: AppFont.semiBold20,
              ),
              const SizedBox(
                height: 36,
              ),
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //Kata sandi baru
                    const SizedBox(
                      height: 16,
                    ),
                    WidgetPasswordField(
                      title: 'Kata sandi baru',
                      hintText: 'Masukan kata sandi baru anda',
                      obscure: obscure2,
                      isRegister: false,
                      textController: _passwordNewController,
                      onClick: () {
                        setState(() {
                          obscure2 = !obscure2;
                        });
                      },
                    ),
                    const SizedBox(height: 20.0),
                    // CONFIRM PASSWORD
                    WidgetPasswordField(
                      title: 'Ulangi kata sandi baru',
                      hintText: 'Masukan kata sandi baru anda lagi',
                      obscure: obscure3,
                      isRegister: false,
                      textController: _passwordConfirmationController,
                      onClick: () {
                        setState(() {
                          obscure3 = !obscure3;
                        });
                      },
                    ),
                    const SizedBox(height: 36.0),
                    BlocConsumer<ProfileBloc, ProfileState>(
                      builder: (context, state) {
                        return state.maybeWhen(
                          orElse: () {
                            return BtnBox(
                              btnTtext: 'Simpan',
                              btnColor: AppColorPrimary.primary6,
                              textColor: AppColorNeutral.neutral1,
                              onClick: () {
                                final isValidForm =
                                    _formKey.currentState!.validate();
                                var isSame = _passwordNewController.text ==
                                    _passwordConfirmationController.text
                                        ;
                                if (isValidForm) {
                                  if (isSame == true) {
                                    context.read<ProfileBloc>().add(
                                        ProfileEvent.onEditPassword(
                                            _passwordNewController.text));
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        backgroundColor: AppColorRed.red6,
                                        content: Text('Kata sandi tidak sama'),
                                      ),
                                    );
                                  }
                                }
                              },
                            );
                          },
                          loading: () =>
                              const Center(child: CircularProgressIndicator()),
                        );
                      },
                      listener: (context, state) {
                        state.maybeWhen(
                          orElse: () {},
                          successPost: () {
                            context
                                .read<ProfileBloc>()
                                .add(const ProfileEvent.onStarted());
                          },
                          success: (_) {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                backgroundColor: AppColorPrimary.primary6,
                                content: Text('Berhasil mengubah kata sandi'),
                              ),
                            );
                          },
                          error: (message) {
                            return ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(message),
                                backgroundColor: Colors.red,
                              ),
                            );
                          },
                        );
                      },
                    )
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
