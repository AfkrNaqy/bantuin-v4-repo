import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/date_symbol_data_local.dart';

import '../../../core/constants/constant.dart';
import '../../home/presentasion/widgets/loading_shimmer/loading_note.dart';
import '../../invitation/data/bloc/invitation_bloc.dart';
import '../../invitation/presentasion/widgets/card_invitation.dart';


class NewAllInvitation extends StatefulWidget {
  const NewAllInvitation({super.key});

  @override
  State<NewAllInvitation> createState() => _NewAllInvitationState();
}

class _NewAllInvitationState extends State<NewAllInvitation> {
  @override
  void initState() {
    // TODO: implement initState
    initializeDateFormatting('id_ID', null);
    context.read<InvitationBloc>().add(InvitationEvent.onFetch());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        backgroundColor: Colors.white,
        elevation: 1,
        shadowColor: AppColorNeutral.neutral3,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
          color: Colors.black,
        ),
        title: Text(
          "Undangan Hari Ini",
          style: AppFont.semiBold20,
        ),
      ),
      body: Container(
        child: BlocBuilder<InvitationBloc, InvitationState>(
          builder: (context, state) {
            return state.maybeWhen(
              orElse: () {
                return const Center(
                  child: Text("Something Wrong!!!"),
                );
              },
              loading: () {
                return const LoadingNote();
              },
              success: (invModel) {
                if (invModel.isEmpty) {
                  return const Center(child: Text('Tidak Ada Undangan Masuk'));
                }
                return ListView.builder(
                  itemCount: invModel.length,
                  itemBuilder: (context, index) {
                    final data = invModel[index];
                    return CardInvitation(invitation: data);
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
