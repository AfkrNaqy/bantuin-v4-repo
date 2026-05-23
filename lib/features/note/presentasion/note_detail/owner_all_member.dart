import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/buttons/btn_box.dart';
import '../../../../core/widgets/buttons/btn_outline.dart';
import '../../../../core/widgets/form_field/text_field_decoration.dart';
import '../../../invitation/data/bloc/invitation_bloc.dart';
import '../../../profile/data/models/user_field_model.dart';
import '../../data/blocs/note_bloc/note_bloc.dart';
import '../../data/model/note_model.dart';
import 'owner_all_task.dart';

class OwnerAllMember extends StatefulWidget {
  final String noteId;
  final List<UserFieldModel> members;
  final NoteModel noteModel;
  OwnerAllMember({
    super.key,
    required this.members,
    required this.noteId,
    required this.noteModel,
  });

  @override
  State<OwnerAllMember> createState() => _OwnerAllMemberState();
}

class _OwnerAllMemberState extends State<OwnerAllMember> {
  final TextEditingController _emailMemberC = TextEditingController();
  bool _isColab = true;
  String? _emailError;

  @override
  void initState() {
    // TODO: implement initState
    if (widget.noteModel.teamId != '') _isColab = false;
    super.initState();
  }

  @override
  void dispose() {
    _emailMemberC.dispose();
    super.dispose();
  }

  bool _isFormValid() {
    setState(() {
      // Validasi Email
      if (_emailMemberC.text.isEmpty) {
        _emailError = "Email tidak boleh kosong";
      } else if (!_emailMemberC.text.contains('@')) {
        _emailError = "Format email salah";
      } else {
        _emailError = null;
      }
    });

    // Jika semua error bernilai null, berarti form valid
    return _emailError == null;
  }

  // Widget email member
  Widget messageCollaboration() {
    // int maxLength = 250;
    return SizedBox(
      child: Column(
        children: [
          const Divider(thickness: 1, color: AppColorNeutral.neutral2),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(text: 'Email', style: AppFont.semiBold16),
                    const TextSpan(
                      text: ' *',
                      style: TextStyle(color: AppColor.errorColor),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _emailMemberC,
                maxLines: 5,
                // maxLength: maxLength,
                keyboardType: TextInputType.multiline,
                autovalidateMode: AutovalidateMode.always,
                inputFormatters: [LengthLimitingTextInputFormatter(250)],
                decoration: TextFieldDecoration(
                  'ex : email@example.com',
                ).copyWith(errorText: _emailError),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Card of Member
  GestureDetector _cardMemberComp(BuildContext context, UserFieldModel data) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => OwnerAllTask(
            isDone:
                widget.noteModel.status == 'completed' ||
                    widget.noteModel.status == 'late'
                ? true
                : false,
            memberId: data.userId,
            noteId: widget.noteId,
            memberName: data.username,
          ),
        ),
      ),
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height * 0.1,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(color: AppColorNeutral.neutral4),
          borderRadius: BorderRadius.circular(8.0),
        ),
        padding: const EdgeInsets.all(10.0),
        margin: const EdgeInsets.only(bottom: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    ClipOval(
                      child: Image.network(data.photo, height: 50, width: 50),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(data.username, style: AppFont.medium16),
                        Text(
                          data.email,
                          style: AppFont.regular14.copyWith(
                            color: AppColorNeutral.neutral4,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                BlocConsumer<NoteBloc, NoteState>(
                  listener: (context, state) {
                    state.maybeWhen(
                      orElse: () {},
                      successPost: () {
                        widget.members.remove(data);
                        // context
                        //     .read<NoteBloc>()
                        //     .add(const NoteEvent.onFetch());
                      },
                    );
                  },
                  builder: (context, state) {
                    return state.maybeWhen(
                      orElse: () {
                        return BtnOutline(
                          title: 'Hapus',
                          titleColor:
                              widget.noteModel.status.compareTo('completed') ==
                                      0 ||
                                  widget.noteModel.status.compareTo('late') == 0
                              ? AppColorNeutral.neutral4
                              : AppColorRed.red6,
                          overColor: AppColorRed.red3,
                          outColor:
                              widget.noteModel.status.compareTo('completed') ==
                                      0 ||
                                  widget.noteModel.status.compareTo('late') == 0
                              ? AppColorNeutral.neutral4
                              : AppColorRed.red6,
                          onClick:
                              widget.noteModel.status.compareTo('completed') ==
                                      0 ||
                                  widget.noteModel.status.compareTo('late') == 0
                              ? null
                              : () {
                                  context.read<NoteBloc>().add(
                                    NoteEvent.onDeleteMember(
                                      widget.noteId,
                                      data.userId,
                                    ),
                                  );
                                  Navigator.pop(context);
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
          ],
        ),
      ),
    );
  }

  Padding addMemberPopup(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10.0),
      child: IconButton.filled(
        onPressed:
            widget.noteModel.status == 'completed' ||
                widget.noteModel.status == 'late'
            ? null
            : () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      title: Padding(
                        padding: const EdgeInsets.only(top: 16),
                        child: Text(
                          "Silahkan masukkan email yang diundang",
                          textAlign: TextAlign.center,
                          style: AppFont.medium16,
                        ),
                      ),
                      actionsPadding: const EdgeInsets.only(
                        left: 18,
                        right: 18,
                        bottom: 16,
                      ),
                      actions: [
                        messageCollaboration(),
                        const SizedBox(height: 24),
                        BlocConsumer<NoteBloc, NoteState>(
                          listener: (context, state) {
                            state.maybeWhen(
                              orElse: () {},
                              successPost: () {
                                context.read<NoteBloc>().add(
                                  const NoteEvent.onFetch(),
                                );
                              },
                              success: (noteModel, userData) {},
                            );
                          },
                          builder: (context, state) {
                            return state.maybeWhen(
                              orElse: () {
                                return BtnBox(
                                  btnTtext: 'Tambah',
                                  btnColor: AppColorPrimary.primary6,
                                  textColor: AppColorNeutral.neutral1,
                                  onClick: () {
                                    if (_isFormValid()) {
                                      context.read<InvitationBloc>().add(
                                        InvitationEvent.onSendInvitation(
                                          widget.noteId,
                                          widget.noteModel.subject,
                                          widget.noteModel.owner!,
                                          [_emailMemberC.text],
                                        ),
                                      );
                                      Navigator.pop(context);
                                    } else {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(_emailError!),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    }
                                  },
                                );
                              },
                              loading: () => const Center(
                                child: CircularProgressIndicator(),
                              ),
                            );
                          },
                        ),
                      ],
                    );
                  },
                );
                // setState(() {});
              },
        splashColor: AppColorPrimary.primary3,
        style: ButtonStyle(
          backgroundColor:
              widget.noteModel.status.compareTo('completed') == 0 ||
                  widget.noteModel.status.compareTo('late') == 0
              ? const WidgetStatePropertyAll(AppColorNeutral.neutral3)
              : const WidgetStatePropertyAll(AppColorPrimary.primary6),
          shape: const WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
          ),
        ),
        icon: Icon(
          Icons.add,
          color:
              widget.noteModel.status.compareTo('completed') == 0 ||
                  widget.noteModel.status.compareTo('late') == 0
              ? AppColorNeutral.neutral4
              : AppColorNeutral.neutral1,
        ),
      ),
    );
  }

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
        title: Text("Anggota Catatan", style: AppFont.regular20),
        actions: _isColab
            ? [addMemberPopup(context)]
            //Jika note tim
            : [],
      ),
      body: Container(
        height: MediaQuery.of(context).size.height,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: ListView.builder(
          itemCount: widget.members.length,
          itemBuilder: (context, index) {
            final data = widget.members[index];
            return _cardMemberComp(context, data);
          },
        ),
      ),
    );
  }
}
