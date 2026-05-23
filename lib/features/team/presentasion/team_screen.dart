import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/constants/constant.dart';
import '../data/blocs/team_cubit/team_cubit.dart';
import 'components/card_team.dart';
import 'team_form/create_team_form.dart';


class TeamScreen extends StatefulWidget {
  const TeamScreen({super.key});

  @override
  State<TeamScreen> createState() => _TeamScreenState();
}

class _TeamScreenState extends State<TeamScreen> {
  @override
  void initState() {
    context.read<TeamCubit>().fetchTeam();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // final TeamCubit teamCubit = context.read<TeamCubit>();
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        titleSpacing: 15,
        centerTitle: true,
        title: Text(
          'Tim',
          style: AppFont.regular20,
        ),
        automaticallyImplyLeading: false,
      ),
      body: Container(
        margin: const EdgeInsets.all(16),
        child: BlocBuilder<TeamCubit, TeamState>(
          builder: (context, state) {
            return state.maybeWhen(
              orElse: () {
                return const Center(child: Text('Terjadi Kesalahan'));
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              success: (listofTeam) {
                if (listofTeam.isEmpty) {
                  return const Center(child: Text('Belum ada tim yang dibuat'));
                }
                return ListView.builder(
                  itemCount: listofTeam.length,
                  itemBuilder: (context, index) {
                    final teamData = listofTeam[index];
                    return CardTeam(teamModel: teamData);
                  },
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: 85.0),
        child: FloatingActionButton(
          backgroundColor: AppColorPrimary.primary6,
          onPressed: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CreateTeamForm(),
                ));
          },
          child: SvgPicture.asset(
            "assets/icons/Add Team 2.svg",
            height: 26,
            width: 26,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
