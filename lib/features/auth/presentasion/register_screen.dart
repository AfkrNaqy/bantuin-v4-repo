import 'package:bantuin_app_v4/core/constants/constant.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/widgets/buttons/btn_box.dart';
import '../../../core/widgets/form_field/widget_number_field.dart';
import '../../../core/widgets/form_field/widget_password_field.dart';
import '../../../core/widgets/form_field/widget_text_field.dart';
import '../data/auth_bloc/auth_bloc.dart';
import '../data/model/fire_register.dart';
import 'verify_screen.dart';


class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _jobController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _passwordConfirmationController =
      TextEditingController();
  bool obscure = true;
  bool obscure2 = true;

  @override
  void initState() {
    context.read<AuthBloc>().add(const AuthEvent.started());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
          color: Colors.black,
        ),
      ),
      body: Container(
        margin: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Daftar akun',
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
                    // =====> Username POIN
                    WidgetTextField(
                        title: 'Username',
                        hintText: 'Username',
                        textController: _usernameController,
                        isNote: true,
                        validatorValue: (username) {
                          if (username!.isEmpty) {
                            return "Masukkan username anda";
                          }
                          return null;
                        }),
                    const SizedBox(height: 20.0),
                    //===== EMAIL POIN
                    WidgetTextField(
                        title: "E-Mail",
                        hintText: "Masukkan e-mail anda",
                        textController: _emailController,
                        isNote: true,
                        validatorValue: (email) {
                          if (email!.isEmpty) {
                            return "Masukkan e-mail anda";
                          } else {
                            bool isEmailValid = EmailValidator.validate(email);
                            if (!isEmailValid) {
                              return "Maaf e-mail tidak valid";
                            }
                          }
                          return null;
                        }),
                    const SizedBox(height: 20.0),
                    WidgetNumberField(
                      title: "Nomor Telepon",
                      hintText: 'Masukkan nomor anda',
                      textController: _phoneController,
                      validatorValue: (phone) {
                        if (phone!.isEmpty) {
                          return "Masukkan pekerjaan anda";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20.0),
                    //=====> JOB POIN
                    WidgetTextField(
                      title: "Pekerjaan",
                      hintText: 'Masukkan pekerjaan anda',
                      textController: _jobController,
                      isNote: true,
                      validatorValue: (job) {
                        if (job!.isEmpty) {
                          return "Masukkan pekerjaan anda";
                        }
                        return null;
                      },
                    ),
                    // ======== Password POIN
                    const SizedBox(height: 20.0),
                    WidgetPasswordField(
                        title: 'Kata sandi',
                        hintText: 'Masukan kata sandi anda',
                        obscure: obscure,
                        isRegister: true,
                        textController: _passwordController,
                        onClick: () {
                          setState(() {
                            obscure = !obscure;
                          });
                        }),

                    const SizedBox(height: 20.0),
                    // CONFIRM PASSWORD
                    WidgetPasswordField(
                      title: 'Ulangi kata sandi',
                      hintText: 'Masukan kata sandi lagi',
                      obscure: obscure2,
                      isRegister: true,
                      textController: _passwordConfirmationController,
                      onClick: () {
                        setState(() {
                          if (obscure2) {
                            obscure2 = false;
                          } else {
                            obscure2 = true;
                          }
                        });
                      },
                    ),
                    const SizedBox(height: 36.0),
                    BlocConsumer<AuthBloc, AuthState>(
                      listener: (context, state) {
                        state.maybeWhen(
                          orElse: () {},
                          success: (_) {
                            Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const VerifyScreen(),
                                ));
                          },
                          error: (message) {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                title: const Text('Terjadi Kesalahan'),
                                content: Text(message),
                              ),
                            );
                          },
                        );
                      },
                      builder: (context, state) {
                        return state.maybeWhen(
                          orElse: () {
                            return BtnBox(
                              btnTtext: "Daftar",
                              btnColor: AppColorPrimary.primary6,
                              onClick: () {
                                final isValidForm =
                                    _formKey.currentState!.validate();
                                if (isValidForm) {
                                  final data = FireRegister(
                                    username: _usernameController.text,
                                    email: _emailController.text,
                                    phone: _phoneController.text,
                                    job: _jobController.text,
                                  );
                                  context.read<AuthBloc>().add(
                                      AuthEvent.register(
                                          data, _passwordController.text));
                                  // Navigator.pop(context);
                                }
                              },
                              textColor: AppColorNeutral.neutral1,
                            );
                          },
                          loading: () {
                            return const Center(
                                child: CircularProgressIndicator());
                          },
                          error: (message) {
                            return Text(message);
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
