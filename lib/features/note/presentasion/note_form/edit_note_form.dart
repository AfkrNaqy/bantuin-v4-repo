import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/buttons/btn_box.dart';
import '../../../../core/widgets/form_field/text_field_decoration.dart';
import '../../../../core/widgets/form_field/widget_text_field.dart';
import '../../../../core/widgets/loading/widget_loading_screen.dart';
import '../../data/blocs/note_bloc/note_bloc.dart';
import '../../data/blocs/ringtone_cubit/ringtone_cubit.dart';
import '../../data/model/note_model.dart';
import '../../data/model/ringtone_model.dart';
import '../components/ringtone_picker.dart';
import '../components/email_picker.dart';
import '../components/update_popup.dart';

class EditNoteForm extends StatefulWidget {
  final NoteModel noteDetail;
  const EditNoteForm({super.key, required this.noteDetail});

  @override
  State<EditNoteForm> createState() => _EditNoteFormState();
}

class _EditNoteFormState extends State<EditNoteForm> {
  // List<DateTime> _selectedDatesReminder = [];
  final _formKey = GlobalKey<FormState>();
  final _subjectController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _eventDateController = TextEditingController();
  final _reminderController = TextEditingController();
  final _ringtoneController = TextEditingController();
  late DateTime _selectedReminder;
  late DateTime _selectedDate;
  String? _selectedRingtone;
  RingtoneModel? _selectedRingtoneModel;

  List<String> _selectedEmails = [];

  void _handleEmailsChanged(List<String> selectedEmails) {
    _selectedEmails = selectedEmails;
    // setState(() {
    // });
  }

  @override
  void initState() {
    context.read<RingtoneCubit>().fetchRingtone();
    _subjectController.text = widget.noteDetail.subject;
    _descriptionController.text = widget.noteDetail.description;
    _eventDateController.text = DateFormat(
      'EEEE, dd MMMM yyyy - HH:mm aa',
      'id_ID',
    ).format(widget.noteDetail.eventDate);
    _reminderController.text = DateFormat(
      'EEEE, dd MMMM yyyy - HH:mm aa',
      'id_ID',
    ).format(widget.noteDetail.reminder);
    _ringtoneController.text = widget.noteDetail.ringtone;
    _selectedRingtone = widget.noteDetail.ringtone;
    _selectedDate = widget.noteDetail.eventDate;
    _selectedReminder = widget.noteDetail.reminder;
    _selectedRingtoneModel = RingtoneModel(
      ringtoneId: widget.noteDetail.ringtoneId,
      name: widget.noteDetail.ringtone,
    );
    super.initState();
  }

  @override
  void dispose() {
    _subjectController.dispose();
    _descriptionController.dispose();
    _eventDateController.dispose();
    _reminderController.dispose();
    _ringtoneController.dispose();
    super.dispose();
  }

  TextFormField _eventdateField(BuildContext context) {
    return TextFormField(
      controller: _eventDateController,
      decoration: TextFieldDecoration("event date"),
      readOnly: true,
      onTap: () async {
        final date = await showDatePicker(
          locale: const Locale('id', 'ID'),
          context: context,
          initialDate: _selectedDate,
          firstDate: DateTime.now(),
          lastDate: DateTime(2100),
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
        if (date != null) {
          final DateTime now = DateTime.now();
          final TimeOfDay? selectedTime = await showTimePicker(
            helpText: 'Pilih waktu',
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
              date.year,
              date.month,
              date.day,
              selectedTime.hour,
              selectedTime.minute,
            );
            if (selectedDateTime.isBefore(now)) {
              showDialog(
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
              _eventDateController.text = DateFormat(
                'EEEE, dd MMMM yyyy - HH:mm aa',
                'id_ID',
              ).format(selectedDateTime);
            }
          }
        }
      },
      validator: (value) {
        // ignore: unnecessary_null_comparison
        if (_selectedDate == null) {
          return 'Anda belum memasukkan tanggal';
        }
        return null;
      },
    );
  }

  TextFormField _reminderField(BuildContext context) {
    return TextFormField(
      controller: _reminderController,
      decoration: TextFieldDecoration('Pilih tanggal dan waktu pengingat.'),
      readOnly: true,
      onTap: () async {
        final date = await showDatePicker(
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
        if (date != null) {
          final DateTime now = DateTime.now();
          final TimeOfDay? selectedTime = await showTimePicker(
            helpText: 'Pilih waktu',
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
              date.year,
              date.month,
              date.day,
              selectedTime.hour,
              selectedTime.minute,
            );
            if (selectedDateTime.isBefore(now)) {
              showDialog(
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
              _reminderController.text = DateFormat(
                'EEEE, dd MMMM yyyy - HH:mm aa',
                'id_ID',
              ).format(selectedDateTime);
            }
          }
        }
      },
      validator: (value) {
        // ignore: unnecessary_null_comparison
        if (_selectedReminder == null) {
          return 'Anda belum memasukkan tanggal';
        }
        return null;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // final formKey = GlobalKey<FormState>();
    // final ringtones = Provider.of<RingtoneViewModel>(context, listen: false);
    // ignore: unused_local_variable
    int? ringtoneId;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        toolbarHeight: 80,
        // backgroundColor: AppColorNeutral.neutral1,
        // elevation: 0,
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
          margin: const EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Edit Catatan", style: AppFont.semiBold20),
                const SizedBox(height: 24),
                //SUBJEK
                WidgetTextField(
                  title: "Subjek",
                  hintText: "Tulis Subjek",
                  textController: _subjectController,
                  isNote: true,
                  validatorValue: (value) {
                    if (value!.isEmpty) {
                      return 'Anda belum memasukkan subjek';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                //Description
                WidgetTextField(
                  title: "Deskripsi",
                  hintText: "Tulis Deskripsi",
                  textController: _descriptionController,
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
                const Divider(thickness: 1),
                const SizedBox(height: 24),
                Text("Masukan email anggota", style: AppFont.regular14),
                const SizedBox(height: 4),
                //EMAIL COMPONENT
                MultipleEmailPicker(onChanged: _handleEmailsChanged),
                const Divider(thickness: 1),
                const SizedBox(height: 24),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Masukkan tanggal acara',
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
                //DATE COMPONENT
                _eventdateField(context),
                const SizedBox(height: 24),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Tambahkan pengingat',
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
                //REMINDER COMPONENT
                _reminderField(context),
                const SizedBox(height: 24),
                //REPEAT COMPONENT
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
                const SizedBox(height: 4),
                //RINGTONE COMPONENT
                BlocBuilder<RingtoneCubit, RingtoneState>(
                  builder: (context, state) {
                    return state.maybeWhen(
                      orElse: () {
                        return RingtonePicker(
                          label: 'Ringtone',
                          listRingtone: const ["None", "None"],
                          initialRingtone: "None",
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
                          initialRingtone: _selectedRingtone,
                          onChanged: (value) {
                            _selectedRingtone = value;
                            _selectedRingtoneModel = ringtones
                                .where(
                                  (element) =>
                                      element.name == _selectedRingtone,
                                )
                                .first;
                            // setState(() {
                            // });
                          },
                        );
                      },
                      error: (message) => Center(child: Text(message)),
                    );
                  },
                ),
                const SizedBox(height: 24),
                BlocConsumer<NoteBloc, NoteState>(
                  listener: (context, state) {
                    state.maybeWhen(
                      orElse: () {},
                      successPost: () {
                        context.read<NoteBloc>().add(const NoteEvent.onFetch());
                      },
                      success: (_, userData) {
                        // Navigator.pop(context);
                      },
                    );
                  },
                  builder: (context, state) {
                    return state.maybeWhen(
                      orElse: () {
                        return BtnBox(
                          btnTtext: "Simpan",
                          btnColor: AppColorPrimary.primary6,
                          textColor: AppColorNeutral.neutral1,
                          onClick: () {
                            if (_formKey.currentState!.validate()) {
                              final data = widget.noteDetail.copyWith(
                                noteId: widget.noteDetail.noteId,
                                subject: _subjectController.text,
                                description: _descriptionController.text,
                                eventDate: _selectedDate,
                                reminder: _selectedReminder,
                                ringtoneId: _selectedRingtoneModel!.ringtoneId,
                                ringtone: _selectedRingtoneModel!.name,
                                noteType: widget.noteDetail.noteType,
                                status: widget.noteDetail.status,
                                userId: widget.noteDetail.userId,
                              );
                              context.read<NoteBloc>().add(
                                NoteEvent.onEditNote(
                                  data,
                                  data.noteId!,
                                  _selectedEmails,
                                ),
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
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
