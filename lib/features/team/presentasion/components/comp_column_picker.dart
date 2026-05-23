import 'package:bantuin_app_v4/features/team/data/models/column_detail_model.dart';
import 'package:flutter/material.dart';



// ignore: must_be_immutable
class CompColumnPicker extends StatelessWidget {
  String? selectedColumn;
  ColumnDetailModel? selectedColumnModel;
  final ValueChanged<String?> onChanged;
  CompColumnPicker({
    super.key,
    required this.selectedColumn,
    required this.selectedColumnModel,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Text('data'),
    );
  }
}
