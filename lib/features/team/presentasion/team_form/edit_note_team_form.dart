import 'package:bantuin_app_v4/features/note/presentasion/components/update_popup.dart';
import 'package:bantuin_app_v4/features/profile/data/bloc/profile_bloc.dart';
import 'package:bantuin_app_v4/features/team/data/blocs/team_detail_cubit/team_detail_cubit.dart';
import 'package:bantuin_app_v4/features/team/data/models/column_detail_model.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/buttons/btn_box.dart';
import '../../../../core/widgets/form_field/text_field_decoration.dart';
import '../../../../core/widgets/form_field/widget_text_field.dart';
import '../../../../core/widgets/loading/widget_loading_screen.dart';
import '../../../note/data/blocs/ringtone_cubit/ringtone_cubit.dart';
import '../../../note/data/model/note_model.dart';
import '../../../note/data/model/ringtone_model.dart';
import '../../../note/presentasion/components/ringtone_picker.dart';
import '../../../profile/data/models/user_field_model.dart';
import '../../data/blocs/column_cubit/column_cubit.dart';
import '../../data/blocs/column_detail_cubit/column_detail_cubit.dart';
import '../../data/blocs/team_note_cubit/team_note_cubit.dart';
import '../components/column_picker.dart';
import '../components/comp_member_picker.dart';

class EditNoteTeamForm extends StatefulWidget {
  final String teamId;
  final String columnId;
  final NoteModel noteModel;
  const EditNoteTeamForm({
    super.key,
    required this.teamId,
    required this.columnId,
    required this.noteModel,
  });

  @override
  State<EditNoteTeamForm> createState() => _EditNoteTeamFormState();
}

class _EditNoteTeamFormState extends State<EditNoteTeamForm> {
  final _formKey = GlobalKey<FormState>();
  String? selectedColumnId;
  String? selectedRingtone;
  RingtoneModel? selectedRingtoneModel;
  ColumnDetailModel? selectedColumnModel;
  late DateTime _selectedDate;
  late DateTime _selectedReminder;
  // List<UserFieldModel> _member = [];
  late List<UserFieldModel> listOfMember;
  final columnDetailCubit = ColumnDetailCubit();

  //Controller
  final descriptionController = TextEditingController();
  final subjectController = TextEditingController();
  final reminderController = TextEditingController();
  final eventDateController = TextEditingController();

  @override
  void initState() {
    context.read<RingtoneCubit>().fetchRingtone();
    context.read<ColumnDetailCubit>().getListColumn(widget.noteModel.teamId!);
    context.read<TeamDetailCubit>().getTeamById(widget.teamId);
    context.read<ProfileBloc>().add(ProfileEvent.onStarted());
    listOfMember = widget.noteModel.member;
    subjectController.text = widget.noteModel.subject;
    descriptionController.text = widget.noteModel.description;
    _selectedDate = widget.noteModel.eventDate;
    _selectedReminder = widget.noteModel.reminder;
    reminderController.text = DateFormat(
      'EEEE, dd MMMM yyyy - HH:mm aa',
      'id_ID',
    ).format(widget.noteModel.reminder);
    eventDateController.text = DateFormat(
      'EEEE, dd MMMM yyyy - HH:mm aa',
      'id_ID',
    ).format(widget.noteModel.eventDate);
    selectedRingtone = widget.noteModel.ringtone;
    selectedRingtoneModel = RingtoneModel(
      ringtoneId: widget.noteModel.ringtoneId,
      name: widget.noteModel.ringtone,
    );
    selectedColumnId = widget.noteModel.columnId!;
    getNoteColumn();
    super.initState();
  }

  @override
  void dispose() {
    subjectController.dispose();
    descriptionController.dispose();
    reminderController.dispose();
    eventDateController.dispose();
    super.dispose();
  }

  void _handleMemberChanged(List<UserFieldModel> selectedMember) {
    listOfMember = selectedMember;
  }

  void getNoteColumn() {
    selectedColumnModel = columnDetailCubit.state.maybeWhen(
      orElse: () {
        return ColumnDetailModel(name: '', teamId: '');
      },
      success: (listOfColumn) => listOfColumn
          .where((element) => element.columnId == widget.columnId)
          .first,
    );
  }

  TextFormField compEventDate(
    TextEditingController eventDateController,
    BuildContext context,
  ) {
    return TextFormField(
      readOnly: true,
      controller: eventDateController,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      keyboardType: TextInputType.multiline,
      onTap: () async {
        final DateTime? selectedDate = await showDatePicker(
          locale: const Locale('id', 'ID'),
          context: context,
          initialDate: _selectedDate,
          firstDate: DateTime.now(),
          lastDate: DateTime.now().add(const Duration(days: 365)),
          builder: (context, child) => Theme(
            data: ThemeData().copyWith(
              colorScheme: const ColorScheme.light(
                onSurface: AppColorNeutral.neutral8,
                outlineVariant: AppColorNeutral.neutral3,
                primary: AppColorPrimary.primary6,
                scrim: AppColorNeutral.neutral3,
                secondary: AppColorRed.red3,
              ),
            ),
            child: child!,
          ),
        );
        if (selectedDate != null) {
          final DateTime now = DateTime.now();
          final TimeOfDay? selectedTime = await showTimePicker(
            helpText: 'Pilih waktu',
            // ignore: use_build_context_synchronously
            context: context,
            initialTime: TimeOfDay.now(),
            builder: (context, child) => Theme(
              data: ThemeData().copyWith(
                colorScheme: const ColorScheme.light(
                  outline: AppColorPrimary.primary4,
                  onSurface: AppColorNeutral.neutral8,
                  primary: AppColorPrimary.primary6,
                  secondary: AppColorPrimary.primary6,
                  onSecondary: AppColorNeutral.neutral1,
                ),
              ),
              child: child!,
            ),
          );
          if (selectedTime != null) {
            final DateTime selectedDateTime = DateTime(
              selectedDate.year,
              selectedDate.month,
              selectedDate.day,
              selectedTime.hour,
              selectedTime.minute,
            );
            if (selectedDateTime.isBefore(now)) {
              showDialog(
                // ignore: use_build_context_synchronously
                context: context,
                builder: (_) => AlertDialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  title: const Text('Peringatan'),
                  content: const Text(
                    'Anda tidak dapat memilih waktu sebelum waktu saat ini.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('OK'),
                    ),
                  ],
                ),
              );
            } else {
              _selectedDate = selectedDateTime;
              eventDateController.text = DateFormat(
                'EEEE, dd MMMM yyyy - HH:mm aa',
                'id_ID',
              ).format(selectedDateTime);
            }
          }
        }
      },
      // ignore: body_might_complete_normally_nullable
      validator: (value) {
        if (value!.isEmpty) {
          return 'Anda belum memasukkan tanggal';
        }
      },
      decoration: TextFieldDecoration("mm/dd/yyyy"),
    );
  }

  BlocBuilder<RingtoneCubit, RingtoneState> compRingtone() {
    return BlocBuilder<RingtoneCubit, RingtoneState>(
      builder: (context, state) {
        return state.maybeWhen(
          orElse: () {
            return RingtonePicker(
              label: 'Ringtone',
              listRingtone: const ["None", "None"],
              initialRingtone: selectedRingtone,
              onChanged: (value) {},
            );
          },
          loading: () {
            return const WidgetLoadingScreen();
          },
          success: (ringtones) {
            return RingtonePicker(
              label: 'Ringtone',
              listRingtone: ringtones.map((e) => e.name).toList(),
              initialRingtone: selectedRingtone,
              onChanged: (value) {
                selectedRingtone = value;
                selectedRingtoneModel = ringtones
                    .where((element) => element.name == selectedRingtone)
                    .first;
              },
            );
          },
        );
      },
    );
  }

  BlocBuilder<ColumnDetailCubit, ColumnDetailState> columnPicker() {
    return BlocBuilder<ColumnDetailCubit, ColumnDetailState>(
      builder: (context, state) {
        return state.maybeWhen(
          orElse: () {
            return ColumnPicker(
              label: 'Column',
              listColumn: const ["None", "None"],
              initialColumn: "None",
              onChanged: (value) {},
            );
          },
          loading: () {
            return const WidgetLoadingScreen();
          },
          success: (column) {
            String initialColumn = column
                .where((c) => c.columnId! == selectedColumnId)
                .first
                .name;
            return ColumnPicker(
              label: 'Column',
              listColumn: column.map((e) => e.name).toList(),
              initialColumn: initialColumn,
              onChanged: (value) {
                initialColumn = value!;
                selectedColumnModel = column
                    .where((element) => element.name == value)
                    .first;
              },
            );
          },
        );
      },
    );
  }

  TextFormField compReminder(
    TextEditingController reminderController,
    BuildContext context,
  ) {
    return TextFormField(
      readOnly: true,
      controller: reminderController,
      keyboardType: TextInputType.multiline,
      onTap: () async {
        final DateTime? selectedDate = await showDatePicker(
          locale: const Locale('id', 'ID'),
          context: context,
          initialDate: _selectedReminder,
          firstDate: DateTime.now(),
          lastDate: _selectedDate,
          builder: (context, child) => Theme(
            data: ThemeData().copyWith(
              colorScheme: const ColorScheme.light(
                onSurface: AppColorNeutral.neutral8,
                outlineVariant: AppColorNeutral.neutral3,
                primary: AppColorPrimary.primary6,
                scrim: AppColorNeutral.neutral3,
                secondary: AppColorRed.red3,
              ),
            ),
            child: child!,
          ),
        );
        if (selectedDate != null) {
          final DateTime now = DateTime.now();
          final TimeOfDay? selectedTime = await showTimePicker(
            helpText: 'Pilih waktu',
            // ignore: use_build_context_synchronously
            context: context,
            initialTime: TimeOfDay.now(),
            builder: (context, child) => Theme(
              data: ThemeData().copyWith(
                colorScheme: const ColorScheme.light(
                  outline: AppColorPrimary.primary4,
                  onSurface: AppColorNeutral.neutral8,
                  primary: AppColorPrimary.primary6,
                  secondary: AppColorPrimary.primary6,
                  onSecondary: AppColorNeutral.neutral1,
                ),
              ),
              child: child!,
            ),
          );
          if (selectedTime != null) {
            final DateTime selectedDateTime = DateTime(
              selectedDate.year,
              selectedDate.month,
              selectedDate.day,
              selectedTime.hour,
              selectedTime.minute,
            );
            if (selectedDateTime.isBefore(now)) {
              showDialog(
                // ignore: use_build_context_synchronously
                context: context,
                builder: (_) => AlertDialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  title: const Text('Peringatan'),
                  content: const Text(
                    'Anda tidak dapat memilih waktu sebelum waktu saat ini.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('OK'),
                    ),
                  ],
                ),
              );
            } else {
              _selectedReminder = selectedDateTime;
              reminderController.text = DateFormat(
                'EEEE, dd MMMM yyyy - HH:mm aa',
                'id_ID',
              ).format(selectedDateTime.toLocal());
            }
          }
        }
      },
      autovalidateMode: AutovalidateMode.onUserInteraction,
      // ignore: body_might_complete_normally_nullable
      validator: (value) {
        if (value!.isEmpty) {
          return 'Anda belum memasukkan tanggal';
        }
      },
      decoration: TextFieldDecoration('Pilih tanggal dan waktu pengingat.'),
    );
  }

  @override
  Widget build(BuildContext context) {
    final TeamNoteCubit teamNoteCubit = context.read<TeamNoteCubit>();
    final ColumnCubit columnCubit = context.read<ColumnCubit>();

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        leading: IconButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) {
                return UpdatePopUp();
              },
            );
            // Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
          color: Colors.black,
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Edit Catatan", style: AppFont.semiBold20),
                //Field Subjek ==========
                const SizedBox(height: 24),
                WidgetTextField(
                  title: "Subjek",
                  hintText: "Tulis Subjek",
                  textController: subjectController,
                  isNote: true,
                  validatorValue: (value) {
                    if (value!.isEmpty) {
                      return 'Anda belum memasukkan subjek';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                //Field Deskripsi ==========
                WidgetTextField(
                  title: "Deskripsi",
                  hintText: "Tulis Deskripsi",
                  textController: descriptionController,
                  isNote: true,
                  isDescription: 5,
                  validatorValue: (value) {
                    if (value!.isEmpty) {
                      return 'Anda belum memasukkan deskripsi';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(text: "Pilih Kolom", style: AppFont.regular14),
                      TextSpan(
                        text: ' *',
                        style: AppFont.regular14.copyWith(
                          color: AppColorRed.red6,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                columnPicker(),
                const SizedBox(height: 24),
                const Divider(color: AppColorNeutral.neutral6),
                const SizedBox(height: 10),
                // Component to pick member into note,e
                // CompMemberPicker(
                //   listOfMember: listOfMember,
                //   onChanged: _handleMemberChanged,
                // ),
                BlocBuilder<ProfileBloc, ProfileState>(
                  builder: (context, state) {
                    return state.maybeWhen(
                      orElse: () => SizedBox(),
                      loading: () => Center(child: CircularProgressIndicator()),
                      success: (userProfile) =>
                          BlocBuilder<TeamDetailCubit, TeamDetailState>(
                            builder: (context, state) {
                              return state.maybeWhen(
                                orElse: () => SizedBox(),
                                loading: () =>
                                    Center(child: CircularProgressIndicator()),
                                success: (teamDetail) {
                                  List<UserFieldModel> userOfTeam =
                                      teamDetail.member;
                                  for (var i = 0; i < userOfTeam.length; i++) {
                                    final userData = userOfTeam[i];
                                    if (userProfile.userId! ==
                                        userData.userId) {
                                      int indexOfMember = userOfTeam.indexOf(
                                        userData,
                                      );
                                      userOfTeam.removeAt(indexOfMember);
                                    }
                                  }
                                  if (userProfile.userId! !=
                                      teamDetail.ownerId) {
                                    userOfTeam.add(teamDetail.ownerData);
                                  }
                                  return CompMemberPicker(
                                    onChanged: _handleMemberChanged,
                                    listOfMember: userOfTeam,
                                    memberNote: listOfMember,
                                  );
                                },
                              );
                            },
                          ),
                    );
                  },
                ),
                const SizedBox(height: 8),
                const Divider(color: AppColorNeutral.neutral6),
                const SizedBox(height: 8),
                //TANGGAL ACARA BEGIN
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(text: "Tanggal Acara", style: AppFont.regular14),
                      TextSpan(
                        text: ' *',
                        style: AppFont.regular14.copyWith(
                          color: AppColorRed.red6,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                // Date Picker
                compEventDate(eventDateController, context),
                //TANGGAL ACARA END
                const SizedBox(height: 24),
                // PENGINGAT ACARA BEGIN
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "Pengingat Acara",
                        style: AppFont.regular14,
                      ),
                      TextSpan(
                        text: ' *',
                        style: AppFont.regular14.copyWith(
                          color: AppColorRed.red6,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                // Reminder Picker
                compReminder(reminderController, context),
                // PENGINGAT ACARA END
                const SizedBox(height: 24),
                // PILIH RINGTONE
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Tambahkan ringtones',
                        style: AppFont.regular14,
                      ),
                      TextSpan(
                        text: ' *',
                        style: AppFont.regular14.copyWith(
                          color: AppColorRed.red6,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                compRingtone(),
                // CompRintone(
                //   selectedRingtone: _selectedRingtone,
                //   selectedRingtoneModel: _selectedRingtoneModel,
                // ),D
                const SizedBox(height: 50),
                BlocConsumer<TeamNoteCubit, TeamNoteState>(
                  builder: (context, state) {
                    return state.maybeWhen(
                      orElse: () {
                        return BtnBox(
                          btnTtext: "Simpan",
                          btnColor: AppColorPrimary.primary6,
                          textColor: AppColorNeutral.neutral1,
                          onClick: () {
                            if (_formKey.currentState!.validate()) {
                              final data = widget.noteModel.copyWith(
                                columnId: selectedColumnModel!.columnId,
                                description: descriptionController.text,
                                eventDate: _selectedDate,
                                member: listOfMember,
                                reminder: _selectedReminder,
                                ringtone: selectedRingtone,
                                ringtoneId: selectedRingtoneModel!.ringtoneId,
                                subject: subjectController.text,
                              );
                              // edit tim cubit
                              teamNoteCubit.updateNote(
                                widget.noteModel.noteId!,
                                data,
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Isi bagian yang belum terisi'),
                                  backgroundColor: AppColorRed.red6,
                                ),
                              );
                            }
                          },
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
                      error: (message) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(message),
                            backgroundColor: AppColorRed.red6,
                          ),
                        );
                      },
                      successPost: () {
                        teamNoteCubit.fetchTeamNote(widget.noteModel.teamId!);
                        columnCubit.fetchColumn(widget.noteModel.teamId!);
                        // context.read<NoteBloc>().add(const NoteEvent.onFetch());
                      },
                      success: (listTeamNote, userData) {
                        Navigator.pop(context);
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
