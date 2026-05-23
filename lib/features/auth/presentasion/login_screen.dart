import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/constants/constant.dart';
import '../../../core/widgets/bottom_navigation/bottom_navigation.dart';
import '../../../core/widgets/buttons/btn_box.dart';
import '../../../core/widgets/buttons/btn_text_reguler.dart';
import '../../../core/widgets/form_field/widget_email_field.dart';
import '../../../core/widgets/form_field/widget_password_field.dart';
import '../../home/presentasion/home_screen.dart';
import '../data/auth_bloc/auth_bloc.dart';
import '../data/model/fire_login.dart';
import 'forgot_password_screen.dart';
import 'register_screen.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  bool obscure = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: const EdgeInsets.only(top: 40),
        margin: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                margin: const EdgeInsets.all(40.0),
                alignment: Alignment.center,
                child: SvgPicture.asset("assets/images/logoApp.svg"),
              ),
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //Form Email POIN
                    WidgetEmailField(
                      title: "E-Mail",
                      hintText: "Masukkan E-Mail anda",
                      textController: _emailController,
                    ),
                    const SizedBox(height: 20.0),
                    WidgetPasswordField(
                      title: "Kata Sandi",
                      hintText: "Masukkan kata sandi anda",
                      obscure: obscure,
                      isRegister: false,
                      textController: _passwordController,
                      onClick: () {
                        setState(() {
                          obscure = !obscure;
                        });
                      },
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        BtnTextReguler(
                          btnText: "Lupa Kata Sandi?",
                          onClick: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        ForgotPasswordScreen()));
                          },
                          textColor: AppColorPrimary.primary6,
                        ),
                      ],
                    ),

                    const SizedBox(height: 36.0),
                    BlocListener<AuthBloc, AuthState>(
                      listener: (context, state) {
                        state.maybeWhen(
                          orElse: () {},
                          success: (authResponseModel) {
                            Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => BottomNav(
                                      currentScreen: HomeScreen(),
                                      currentTab: 0),
                                ));
                          },
                          error: (message) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(message),
                                backgroundColor: Colors.red,
                              ),
                            );
                          },
                        );
                      },
                      child: BlocBuilder<AuthBloc, AuthState>(
                        builder: (context, state) {
                          return state.maybeWhen(
                            orElse: () {
                              return BtnBox(
                                btnTtext: "Masuk",
                                btnColor: AppColorPrimary.primary6,
                                onClick: () {
                                  final isValidForm =
                                      _formKey.currentState!.validate();
                                  if (isValidForm) {
                                    final data = FireLogin(
                                        email: _emailController.text,
                                        password: _passwordController.text);
                                    context
                                        .read<AuthBloc>()
                                        .add(AuthEvent.login(data));
                                  }
                                },
                                textColor: AppColorNeutral.neutral1,
                              );
                            },
                            loading: () {
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              RichText(
                text: TextSpan(
                  text: 'Belum punya akun? ',
                  style: AppFont.medium14,
                  children: [
                    TextSpan(
                      text: 'Daftar',
                      style: AppFont.semiBold16
                          .copyWith(color: AppColorPrimary.primary6),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          // navigasi ke halaman pendaftaran
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => RegisterScreen()),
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
