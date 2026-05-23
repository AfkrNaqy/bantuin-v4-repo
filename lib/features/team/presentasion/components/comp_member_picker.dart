import 'package:flutter/material.dart';

import '../../../../core/constants/constant.dart';
import '../../../profile/data/models/user_field_model.dart';

// ignore: must_be_immutable
class CompMemberPicker extends StatefulWidget {
  final List<UserFieldModel> listOfMember;
  final void Function(List<UserFieldModel> selectedMember) onChanged;
  List<UserFieldModel>? memberNote;
  CompMemberPicker({
    super.key,
    this.memberNote, 
    required this.listOfMember,
    required this.onChanged,
  });

  @override
  State<CompMemberPicker> createState() => _CompMemberPickerState();
}

class _CompMemberPickerState extends State<CompMemberPicker> {
  String? selectedMemberName; // Nilai yang saat ini dipilih di DropdownButton
  List<UserFieldModel> selectedMember = []; // List nama orang yang terpilih

  @override
  void initState() {
    if (widget.memberNote != null) selectedMember = widget.memberNote!;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Pilih Member:',
          style: AppFont.regular14,
        ),
        const SizedBox(height: 4),
        Container(
          width: MediaQuery.of(context).size.width,
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
              border: Border.all(color: AppColorNeutral.neutral2),
              borderRadius: BorderRadius.circular(4)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: DropdownButton<String>(
                  value: selectedMemberName,
                  hint: const Text('Pilih Member'),
                  borderRadius: BorderRadius.circular(4),
                  underline: SizedBox(height: 0),
                  icon: SizedBox(),
                  // menuWidth: 150,
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedMemberName = newValue;
                      if (newValue != null &&
                          selectedMemberName!.contains(newValue)) {
                        final memberData = widget.listOfMember
                            .where(
                              (e) =>
                                  e.username ==
                                  selectedMemberName!,
                            )
                            .first;
                        selectedMember.add(memberData);
                        widget.onChanged(selectedMember);
                      }
                    });
                  },
                  items: widget.listOfMember
                      .map(
                        (e) => DropdownMenuItem(
                          value: e.username,
                          child: Text(e.username),
                        ),
                      )
                      .toList(),
                ),
              ),
              Icon(
                Icons.keyboard_arrow_down_outlined,
                size: 22,
              )
            ],
          ),
        ),
        const SizedBox(height: 30),
        // const Text(
        //   'Nama Orang yang Terpilih:',
        //   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        // ),
        // const SizedBox(height: 10),
        selectedMember.isEmpty
            ? const Text('Belum ada member yang terpilih.')
            : Wrap(
                spacing: 8.0, // Jarak antar chip
                runSpacing: 4.0, // Jarak antar baris chip
                children: selectedMember.map((member) {
                  return Chip(
                    label: Text(member.username),
                    onDeleted: () {
                      setState(() {
                        selectedMember.remove(member);
                        // Jika nama yang dihapus adalah yang terakhir dipilih di dropdown,
                        // reset nilai dropdown agar tidak terlihat aneh.
                        if (selectedMemberName == member.username) {
                          selectedMemberName = null;
                        }
                      });
                    },
                  );
                }).toList(),
              ),
      ],
    );
  }
}
