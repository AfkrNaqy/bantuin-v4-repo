import 'package:flutter/material.dart';

import '../../../../core/constants/constant.dart';


class DropdownPicker extends StatefulWidget {
  final String title;
  final String label;
  final String? initialValue;
  final ValueChanged<String?> onChanged;
  final List<String> listOfValue;
  const DropdownPicker({
    super.key,
    this.initialValue,
    required this.label,
    required this.title,
    required this.onChanged,
    required this.listOfValue,
  });

  @override
  State<DropdownPicker> createState() => _DropdownPickerState();
}

class _DropdownPickerState extends State<DropdownPicker> {
  String? _selectedValue;
  final valueController = TextEditingController();

  @override
  void initState() {
    _selectedValue = widget.initialValue;
    super.initState();
  }

  void _onRingtoneSelected(String member) {
    _selectedValue = member;
    widget.onChanged(member);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(text: widget.label, style: AppFont.regular14),
              TextSpan(
                  text: ' *',
                  style: AppFont.regular14.copyWith(color: AppColorRed.red6)),
            ],
          ),
        ),
        const SizedBox(height: 4),
        DropdownButtonFormField(
          value: _selectedValue,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          // ignore: body_might_complete_normally_nullable
          validator: (value) {
            if (value == null) {
              return 'Anda belum memilih member';
            }
          },
          items: widget.listOfValue
              .map((item) => DropdownMenuItem<String>(
                    value: item,
                    child: Text(item, style: AppFont.regular14),
                  ))
              .toList(),
          onChanged: (value) {
            setState(() {
              _selectedValue = value as String;
              valueController.text = _selectedValue!;
              _onRingtoneSelected(valueController.text);
            });
          },
          // onTap: () => _onRingtoneSelected(valueController.text),
          icon: const Icon(Icons.keyboard_arrow_down),
          hint: Text(
            widget.title,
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
            errorBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: AppColorNeutral.neutral2),
              borderRadius: BorderRadius.circular(3),
            ),
            focusedErrorBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: AppColorPrimary.primary6)),
          ),
        ),
      ],
    );
  }
}
