import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/widgets/buttons/btn_box.dart';
import '../../../../core/widgets/form_field/text_field_decoration.dart';
import '../../../../core/widgets/form_field/widget_text_field.dart';
import '../../../../core/widgets/loading/widget_loading_screen.dart';
import '../../../profile/data/bloc/profile_bloc.dart';
import '../../data/blocs/note_bloc/note_bloc.dart';
import '../../data/blocs/ringtone_cubit/ringtone_cubit.dart';
import '../../data/model/note_model.dart';
import '../../data/model/ringtone_model.dart';
import '../components/email_picker.dart';
import '../components/ringtone_picker.dart';

class CreateNoteForm extends StatefulWidget {
  const CreateNoteForm({super.key});

  @override
  State<CreateNoteForm> createState() => _CreateNoteFormState();
}

class _CreateNoteFormState extends State<CreateNoteForm> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedRingtone;
  RingtoneModel? _selectedRingtoneModel;
  DateTime _selectedDate = DateTime.now();
  DateTime _selectedReminder = DateTime.now();
  List<String> _selectedEmails = [];
  final _descriptionController = TextEditingController();
  final _subjectController = TextEditingController();
  final _reminderController = TextEditingController();
  final _eventDateController = TextEditingController();

  void _handleEmailsChanged(List<String> selectedEmails) {
    _selectedEmails = selectedEmails;
    // setState(() {
    // });
  }

  @override
  void initState() {
    // TODO: implement initState
    context.read<RingtoneCubit>().fetchRingtone();
    super.initState();
  }

  @override
  void dispose() {
    _subjectController.dispose();
    _descriptionController.dispose();
    _reminderController.dispose();
    _eventDateController.dispose();
    super.dispose();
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
                Text("Buat Catatan", style: AppFont.semiBold20),
                //Field Subjek ==========
                const SizedBox(height: 24),
                WidgetTextField(
                  title: "Subjek",
                  hintText: "Tulis Subjek",
                  textController: _subjectController,
                  isNote: true,
                  validatorValue: (value) {
                    if (value!.isEmpty) {
                      return 'Anda belum memasukkan subjek';
                    }
                  },
                ),
                const SizedBox(height: 24),
                //Field Deskripsi ==========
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
                  },
                ),
                const SizedBox(height: 24),
                const Divider(color: AppColorNeutral.neutral6),
                Text("Masukkan email anggota", style: AppFont.regular14),
                const SizedBox(height: 4),
                MultipleEmailPicker(onChanged: _handleEmailsChanged),
                const SizedBox(height: 8),
                const Divider(color: AppColorNeutral.neutral6),
                const SizedBox(height: 8),
                //TANGGAL ACARA BEGIN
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
                // Date Picker
                TextFormField(
                  readOnly: true,
                  controller: _eventDateController,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  keyboardType: TextInputType.multiline,
                  style: AppFont.regular16w400,
                  onTap: () async {
                    final DateTime? selectedDate = await showDatePicker(
                      locale: const Locale('id', 'ID'),
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: _selectedDate.add(const Duration(days: 365)),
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
                  // ignore: body_might_complete_normally_nullable
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Anda belum memasukkan tanggal';
                    }
                  },
                  decoration: TextFieldDecoration("mm/dd/yyyy"),
                ),
                //TANGGAL ACARA END
                const SizedBox(height: 24),
                // PENGINGAT ACARA BEGIN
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
                // Reminder Picker
                TextFormField(
                  readOnly: true,
                  controller: _reminderController,
                  keyboardType: TextInputType.multiline,
                  style: AppFont.regular16w400,
                  onTap: () async {
                    final DateTime? selectedDate = await showDatePicker(
                      locale: const Locale('id', 'ID'),
                      context: context,
                      initialDate: DateTime.now(),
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
                  decoration: TextFieldDecoration(
                    'Pilih tanggal dan waktu pengingat.',
                  ),
                ),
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
                BlocBuilder<RingtoneCubit, RingtoneState>(
                  builder: (context, state) {
                    return state.maybeWhen(
                      orElse: () {
                        return RingtonePicker(
                          label: 'Ringtone',
                          listRingtone: const ["None", "None"],
                          initialRingtone: _selectedRingtone,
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
                          },
                        );
                      },
                    );
                  },
                ),
                const SizedBox(height: 50),
                BlocConsumer<NoteBloc, NoteState>(
                  builder: (context, state) {
                    return state.maybeWhen(
                      orElse: () {
                        return BtnBox(
                          btnTtext: "Buat Catatan",
                          btnColor: AppColorPrimary.primary6,
                          textColor: AppColorNeutral.neutral1,
                          onClick: () {
                            if (_formKey.currentState!.validate()) {
                              final data = NoteModel(
                                subject: _subjectController.text,
                                description: _descriptionController.text,
                                eventDate: _selectedDate,
                                reminder: _selectedReminder,
                                member: [],
                                ringtoneId: _selectedRingtoneModel!.ringtoneId!,
                                ringtone: _selectedRingtoneModel!.name,
                                noteType: 'personal',
                                status: '0%',
                                userId: '12',
                              );
                              context.read<NoteBloc>().add(
                                NoteEvent.onCreateNote(data, _selectedEmails),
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
                        context.read<ProfileBloc>().add(
                          const ProfileEvent.onNoteReduction(),
                        );
                        context.read<NoteBloc>().add(const NoteEvent.onFetch());
                      },
                      success: (_, user) {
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
