import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/constant.dart';
import '../../../core/widgets/buttons/btn_box.dart';
import '../../../core/widgets/form_field/widget_email_field.dart';
import '../data/forgot_password_bloc/forgot_password_bloc.dart';
import 'login_screen.dart';

// ignore: must_be_immutable
class ForgotPasswordScreen extends StatelessWidget {
  ForgotPasswordScreen({super.key});

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  bool obscure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const LoginScreen()),
            );
          },
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding:
              EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.2),
          margin: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Lupa Kata Sandi',
                style: AppFont.semiBold20,
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                'Masukan email anda dibawah untuk mereset kata sandi anda.',
                style: AppFont.medium16,
              ),
              const SizedBox(
                height: 20,
              ),
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20.0),
                    WidgetEmailField(
                      title: 'Email',
                      hintText: 'Masukkan Email',
                      textController: _emailController,
                    ),
                    const SizedBox(height: 36.0),
                    BlocConsumer<ForgotPasswordBloc, ForgotPasswordState>(
                      builder: (context, state) {
                        return state.maybeWhen(
                          orElse: () {
                            return BtnBox(
                              btnTtext: 'Kirim',
                              btnColor: AppColorPrimary.primary6,
                              textColor: AppColorNeutral.neutral1,
                              onClick: () async {
                                final isValidForm =
                                    _formKey.currentState!.validate();
                                if (isValidForm) {
                                  context.read<ForgotPasswordBloc>().add(
                                      ForgotPasswordEvent.onChange(
                                          _emailController.text));
                                  Navigator.pop(context);
                                }
                              },
                            );
                          },
                          loading: () {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          },
                        );
                      },
                      listener: (context, state) {
                        state.maybeWhen(
                          orElse: () {},
                          success: (status) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(status),
                                backgroundColor: AppColorPrimary.primary6,
                              ),
                            );
                            // return Fluttertoast.showToast(
                            //       msg: 'Berhasil mengirim email');
                          },
                          error: (message) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(message),
                                backgroundColor: AppColorNeutral.neutral6,
                              ),
                            );
                          },
                        );
                      },
                    ),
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
