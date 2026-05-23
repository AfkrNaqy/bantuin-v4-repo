import 'package:flutter/material.dart';

import '../../../../core/constants/constant.dart';


class ColumnPicker extends StatefulWidget {
  final String label;
  final String? initialColumn;
  final ValueChanged<String?> onChanged;
  final List<String> listColumn;

  const ColumnPicker({
    Key? key,
    required this.label,
    this.initialColumn,
    required this.listColumn,
    required this.onChanged,
  }) : super(key: key);

  @override
  _ColumnPickerState createState() => _ColumnPickerState();
}

class _ColumnPickerState extends State<ColumnPicker> {
  String? _selectedColumn;
  final cColumn = TextEditingController();

  @override
  void initState() {
    _selectedColumn = widget.initialColumn;
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    cColumn.dispose();
    super.dispose();
  }

  void _onRingtoneSelected(String ringtone) {
    _selectedColumn = ringtone;
    widget.onChanged(ringtone);
  }

@override
  Widget build(BuildContext context) {
    return DropdownButtonFormField(
      value: _selectedColumn,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      style: AppFont.regular16w400,
      // ignore: body_might_complete_normally_nullable
      validator: (value) {
        if (value == null) {
          return 'Anda belum memilih nada dering';
        }
      },
      items: widget.listColumn
          .map((item) => DropdownMenuItem<String>(
                value: item,
                child: Text(item, style: AppFont.regular14),
              ))
          .toList(),
      onChanged: (value) {
        setState(() {
          _selectedColumn = value as String;
          cColumn.text = _selectedColumn!;
          _onRingtoneSelected(cColumn.text);
        });
      },
      // onTap: () => _onRingtoneSelected(cColumn.text),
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
