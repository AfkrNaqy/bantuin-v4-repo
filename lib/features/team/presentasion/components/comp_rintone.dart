import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/loading/widget_loading_screen.dart';
import '../../../note/data/blocs/ringtone_cubit/ringtone_cubit.dart';
import '../../../note/data/model/ringtone_model.dart';
import '../../../note/presentasion/components/ringtone_picker.dart';


// ignore: must_be_immutable
class CompRintone extends StatelessWidget {
  String? selectedRingtone;
  RingtoneModel? selectedRingtoneModel;
  CompRintone({
    super.key,
    required this.selectedRingtone,
    required this.selectedRingtoneModel,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: BlocBuilder<RingtoneCubit, RingtoneState>(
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
                      .where(
                        (element) => element.name == selectedRingtone,
                      )
                      .first;
                },
              );
            },
          );
        },
      ),
    );
  }
}
