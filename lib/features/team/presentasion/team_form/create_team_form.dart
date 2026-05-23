import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/buttons/btn_box.dart';
import '../../../../core/widgets/form_field/text_field_decoration.dart';
import '../../../note/presentasion/components/email_picker.dart';
import '../../data/blocs/team_cubit/team_cubit.dart';

// import '../../../widgets/form_field/text_field_decoration.dart';

class CreateTeamForm extends StatefulWidget {
  const CreateTeamForm({super.key});

  @override
  State<CreateTeamForm> createState() => _CreateTeamFormState();
}

class _CreateTeamFormState extends State<CreateTeamForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController timNameController = TextEditingController();
  List<String> _selectedEmails = [];

  void _handleEmailsChanged(List<String> selectedEmails) {
    _selectedEmails = selectedEmails;
    // setState(() {
    // });
  }

  // @override
  // void initState() {
  //   // TODO: implement initState
  //   super.initState();
  // }

  @override
  void dispose() {
    // TODO: implement dispose
    timNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final TeamCubit teamCubit = context.read<TeamCubit>();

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
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height * 0.85,
          width: MediaQuery.of(context).size.width,
          margin: const EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Buat Tim",
                      style: AppFont.semiBold20,
                    ),
                    const SizedBox(height: 24),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(text: 'Nama Tim', style: AppFont.regular14),
                          TextSpan(
                              text: ' *',
                              style: AppFont.regular14
                                  .copyWith(color: AppColorRed.red6)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    TextFormField(
                      controller: timNameController,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      decoration: TextFieldDecoration('Tulis Nama Tim'),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Anda belum memasukkan nama tim';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),
                    const Divider(thickness: 1),
                    const SizedBox(height: 24),
                    Text(
                      "Masukan email anggota",
                      style: AppFont.medium14,
                    ),
                    const SizedBox(height: 4),
                    MultipleEmailPicker(onChanged: _handleEmailsChanged),
                    const SizedBox(height: 24),
                    const SizedBox(height: 24),
                  ],
                ),
                BlocBuilder<TeamCubit, TeamState>(
                  builder: (context, state) {
                    return state.maybeWhen(
                      orElse: () {
                        return BtnBox(
                          btnTtext: 'Buat Tim',
                          btnColor: AppColorPrimary.primary6,
                          textColor: AppColorNeutral.neutral1,
                          onClick: () {
                            if (_formKey.currentState!.validate()) {
                              if (_selectedEmails.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Masukkan email anggota'),
                                    backgroundColor: AppColorRed.red6,
                                  ),
                                );
                              } else {
                                teamCubit.createTim(
                                    timNameController.text, _selectedEmails);
                                // context.read<TeamCubit>().createTim(
                                //     timNameController.text, _selectedEmails);
                                Navigator.pop(context);
                              }
                            }
                          },
                        );
                      },
                      loading: () =>
                          const Center(child: CircularProgressIndicator()),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      // bottomNavigationBar: BottomAppBar(
      //   elevation: 0,
      //   color: AppColorNeutral.neutral1,
      //   child: Padding(
      //     padding: const EdgeInsets.only(bottom: 10.0),
      //     child: BlocBuilder<TeamCubit, TeamState>(
      //       builder: (context, state) {
      //         return state.maybeWhen(
      //           orElse: () {
      //             return BtnBox(
      //               btnTtext: 'Buat Tim',
      //               btnColor: AppColorPrimary.primary6,
      //               textColor: AppColorNeutral.neutral1,
      //               onClick: () {
      //                 context
      //                     .read<TeamCubit>()
      //                     .createTim(timNameController.text, _selectedEmails);
      //                 Navigator.pop(context);
      //               },
      //             );
      //           },
      //           loading: () => const Center(child: CircularProgressIndicator()),
      //         );
      //       },
      //     ),
      //   ),
      // ),

      // bottomNavigationBar: BottomAppBar(
      //   elevation: 0,
      //   padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      //   child: Row(
      //       mainAxisSize: MainAxisSize.max,
      //       mainAxisAlignment: MainAxisAlignment.spaceAround,
      //       children: [
      //         Expanded(
      //           child: SizedBox(
      //             height: 44,
      //             child: Consumer<TeamViewModel>(
      //               builder: (context, value, child) => ElevatedButton(
      //                 onPressed: () async {
      //                   try {
      //                     await value
      //                         .addTeam(PostTimModel(
      //                             title: timNameController.text,
      //                             email: _selectedEmails))
      //                         .then((value) => Fluttertoast.showToast(
      //                             msg: 'Berhasil membuat tim'))
      //                         .then((value) => Navigator.push(context,
      //                                 MaterialPageRoute(builder: (context) {
      //                               return BottomMenu(
      //                                 currentTab: 2,
      //                                 currentScreen: const TimScreen(),
      //                               );
      //                             })));
      //                   } catch (e) {
      //                     await Fluttertoast.showToast(msg: e.toString());
      //                   }
      //                   // Navigator.push(context,
      //                   //     MaterialPageRoute(builder: (context) {
      //                   //   return BottomMenu(
      //                   //     currentTab: 2,
      //                   //     currentScreen: const TimScreen(),
      //                   //   );
      //                   // }));
      //                 },
      //                 style: const ButtonStyle(
      //                   padding: MaterialStatePropertyAll(
      //                     EdgeInsets.symmetric(horizontal: 120, vertical: 15),
      //                   ),
      //                   elevation: MaterialStatePropertyAll(0),
      //                   backgroundColor:
      //                       MaterialStatePropertyAll(AppColor.activeColor),
      //                 ),
      //                 child: Center(
      //                   child: Text(
      //                     'Buat Tim',
      //                     style: AppFont.medium14,
      //                   ),
      //                 ),
      //               ),
      //             ),
      //           ),
      //         ),
      //       ]),
      // ),

      // bottomNavigationBar: ButtonFormToScreenTim(
      //     timModel: PostTimModel(
      //         title: timNameController.text, email: _selectedEmails)),
    );
  }
}
