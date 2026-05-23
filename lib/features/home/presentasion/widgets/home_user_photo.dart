import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../profile/data/bloc/profile_bloc.dart';


class HomeUserPhoto extends StatelessWidget {
  const HomeUserPhoto({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 8, left: 12),
      child: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          return state.maybeWhen(
            orElse: () {
              return const CircleAvatar(
                backgroundImage: AssetImage('assets/images/backtim.png'),
              );
            },
            success: (userProfile) {
              return CircleAvatar(
                backgroundImage: NetworkImage(userProfile.photo),
              );
            },
          );
        },
      ),
    );
  }
}
