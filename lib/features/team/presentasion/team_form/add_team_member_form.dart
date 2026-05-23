import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/buttons/btn_box.dart';
import '../../../note/presentasion/components/email_picker.dart';
import '../../data/blocs/team_cubit/team_cubit.dart';
import '../../data/models/team_model.dart';


class AddTeamMemberForm extends StatefulWidget {
  final TeamModel teamModel;
  const AddTeamMemberForm({super.key, required this.teamModel});

  @override
  State<AddTeamMemberForm> createState() => _AddTeamMemberFormState();
}

class _AddTeamMemberFormState extends State<AddTeamMemberForm> {
  List<String> _selectedEmails = [];

  void _handleEmailsChanged(List<String> selectedEmails) {
    _selectedEmails = selectedEmails;
    // setState(() {
    // });
  }

  @override
  Widget build(BuildContext context) {
    final TeamCubit teamCubit = context.read<TeamCubit>();
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        elevation: 1,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
          color: Colors.black,
        ),
      ),
      body: Container(
        height: MediaQuery.of(context).size.height * 0.85,
        width: MediaQuery.of(context).size.width,
        margin: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tambah Anggota',
                  style: AppFont.semiBold20,
                ),
                const SizedBox(height: 24),
                Text(
                  "Masukan email anggota",
                  style: AppFont.regular14,
                ),
                const SizedBox(height: 4),
                MultipleEmailPicker(onChanged: _handleEmailsChanged),
              ],
            ),
            BtnBox(
              btnTtext: 'Tambahkan anggota',
              btnColor: AppColorPrimary.primary6,
              textColor: AppColorNeutral.neutral1,
              onClick: () {
                if (_selectedEmails.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Masukkan email anggota'),
                      backgroundColor: AppColorRed.red6,
                    ),
                  );
                } else {
                  teamCubit.addMember(widget.teamModel, _selectedEmails);
                  Navigator.pop(context);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
