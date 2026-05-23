import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/constant.dart';
import '../../../profile/data/models/user_field_model.dart';
import '../../data/models/team_model.dart';
import '../components/card_member_data.dart';
import '../team_form/add_team_member_form.dart';

class ListTeamMember extends StatefulWidget {
  final TeamModel teamModel;
  final bool isOwner;
  const ListTeamMember({
    super.key,
    required this.teamModel,
    required this.isOwner,
  });

  @override
  State<ListTeamMember> createState() => _ListTeamMemberState();
}

class _ListTeamMemberState extends State<ListTeamMember> {
  final List<UserFieldModel> _listMember = [];
  @override
  void initState() {
    // TODO: implement initState
    _listMember.add(widget.teamModel.ownerData);
    if (widget.teamModel.member.isNotEmpty) {
      for (var i = 0; i < widget.teamModel.member.length; i++) {
        final memberData = widget.teamModel.member[i];
        // print(memberData.username);
        _listMember.add(memberData);
        // print(_listMember.length);
      }
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        // backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
          color: Colors.black,
        ),
        actions: [
          widget.isOwner
              ? Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: IconButton(
                    splashRadius: 25,
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) =>
                              AddTeamMemberForm(teamModel: widget.teamModel),
                        ),
                      );
                    },
                    icon: SvgPicture.asset(
                      height: 25,
                      width: 25,
                      'assets/icons/Add user.svg',
                      color: AppColorPrimary.primary6,
                    ),
                  ),
                )
              : const SizedBox(),
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.88,
                child: ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  itemCount: _listMember.length,
                  itemBuilder: (context, index) {
                    // print(index);
                    final data = _listMember[index];
                    if (index == 0) {
                      return CardMemberData(
                        teamId: widget.teamModel.teamId!,
                        memberData: data,
                        isOwner: widget.isOwner,
                        isFirst: true,
                      );
                    }
                    return CardMemberData(
                      teamId: widget.teamModel.teamId!,
                      memberData: data,
                      isOwner: widget.isOwner,
                      isFirst: false,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
