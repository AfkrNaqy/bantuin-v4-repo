import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/bloc/invitation_bloc.dart';
import 'widgets/card_invitation.dart';
import '../../../core/widgets/loading/widget_loading_screen.dart';
import '../../../core/constants/constant.dart';

class InvitationScreen extends StatefulWidget {
  const InvitationScreen({super.key});

  @override
  State<InvitationScreen> createState() => _InvitationScreenState();
}

class _InvitationScreenState extends State<InvitationScreen> {
  @override
  void initState() {
    context.read<InvitationBloc>().add(const InvitationEvent.onFetch());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Undangan",
          style: AppFont.regular20,
        ),
        toolbarHeight: 80,
      ),
      body: BlocBuilder<InvitationBloc, InvitationState>(
        builder: (context, state) {
          return state.maybeWhen(
            orElse: () {
              return const Center(child: Text('Terjadi kesalahan'));
            },
            loading: () {
              return const WidgetLoadingScreen();
            },
            success: (invitation) {
              if (invitation.isEmpty) {
                return const Center(child: Text('Tidak ada undangan'));
              }
              return ListView.builder(
                itemCount: invitation.length,
                itemBuilder: (context, index) {
                  final data = invitation[index];
                  return CardInvitation(invitation: data);
                },
              );
            },
          );
        },
      ),
    );
  }
}
