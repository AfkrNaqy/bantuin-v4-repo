import 'package:flutter/material.dart';

import '../../../../core/constants/constant.dart';

class RingtonePicker extends StatefulWidget {
  final String label;
  final String? initialRingtone;
  final ValueChanged<String?> onChanged;
  final List<String> listRingtone;

  const RingtonePicker({
    Key? key,
    required this.label,
    this.initialRingtone,
    required this.listRingtone,
    required this.onChanged,
  }) : super(key: key);

  @override
  _RingtonePickerState createState() => _RingtonePickerState();
}

class _RingtonePickerState extends State<RingtonePicker> {
  String? _selectedRingtone;
  final ringtoneController = TextEditingController();

  @override
  void initState() {
    _selectedRingtone = widget.initialRingtone;
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    ringtoneController.dispose();
    super.dispose();
  }

  void _onRingtoneSelected(String ringtone) {
    _selectedRingtone = ringtone;
    widget.onChanged(ringtone);
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField(
      value: _selectedRingtone,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      style: AppFont.regular16w400,
      // ignore: body_might_complete_normally_nullable
      validator: (value) {
        if (value == null) {
          return 'Anda belum memilih nada dering';
        }
      },
      items: widget.listRingtone
          .map((item) => DropdownMenuItem<String>(
                value: item,
                child: Text(item, style: AppFont.regular14),
              ))
          .toList(),
      onChanged: (value) {
        setState(() {
          _selectedRingtone = value as String;
          ringtoneController.text = _selectedRingtone!;
          _onRingtoneSelected(ringtoneController.text);
        });
      },
      // onTap: () => _onRingtoneSelected(ringtoneController.text),
      icon: const Icon(Icons.keyboard_arrow_down),
      hint: Text(
        'Pilih nada dering',
        style: AppFont.medium16.copyWith(color: AppColorNeutral.neutral5),
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColorNeutral.neutral1,
        focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: AppColorNeutral.neutral2)),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColorNeutral.neutral2),
          borderRadius: BorderRadius.circular(3),
        ),
        disabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColorNeutral.neutral2),
          borderRadius: BorderRadius.circular(3),
        ),
        errorStyle: AppFont.regular14.copyWith(color: AppColorRed.red6),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColorRed.red6),
          borderRadius: BorderRadius.circular(3),
        ),
        focusedErrorBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColorPrimary.primary6),
        ),
      ),
    );
  }
}
