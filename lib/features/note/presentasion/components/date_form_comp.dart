import 'package:flutter/material.dart';

class DateFormComp extends StatefulWidget {
  final String label;
  final DateTime initialDateTime;
  final DateTime firstDate;
  final DateTime lastDate;
  final Function(DateTime) onDateTimeSelected;

  DateFormComp({
    required this.label,
    required this.initialDateTime,
    required this.firstDate,
    required this.lastDate,
    required this.onDateTimeSelected,
  });

  @override
  _DateFormCompState createState() => _DateFormCompState();
}

class _DateFormCompState extends State<DateFormComp> {
  late DateTime _selectedDateTime;
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selectedDateTime = widget.initialDateTime;
    _controller.text = "${_selectedDateTime.toLocal()}".split(' ')[0] +
        " " +
        _selectedDateTime.toLocal().toString().split(' ')[1].substring(0, 5);
  }

  Future<void> _pickDateTime() async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: _selectedDateTime,
      firstDate: widget.firstDate,
      lastDate: widget.lastDate,
    );

    if (date != null) {
      TimeOfDay? time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(_selectedDateTime),
      );

      if (time != null) {
        setState(() {
          _selectedDateTime =
              DateTime(date.year, date.month, date.day, time.hour, time.minute);
          _controller.text = "${_selectedDateTime.toLocal()}".split(' ')[0] +
              " " +
              _selectedDateTime
                  .toLocal()
                  .toString()
                  .split(' ')[1]
                  .substring(0, 5);
        });
        widget.onDateTimeSelected(_selectedDateTime);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: _controller,
      decoration: InputDecoration(
        labelText: widget.label,
        suffixIcon: Icon(Icons.calendar_today),
      ),
      readOnly: true,
      onTap: _pickDateTime,
    );
  }
}
