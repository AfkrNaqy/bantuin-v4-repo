import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:shimmer/shimmer.dart';

import '../../../../core/constants/constant.dart';
import '../../../profile/data/bloc/profile_bloc.dart';

class HomeUserName extends StatelessWidget {
  const HomeUserName({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        return state.maybeWhen(
          orElse: () {
            return Row(
              children: [
                const CircleAvatar(
                  backgroundImage: AssetImage('assets/images/backtim.png'),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Unkown",
                      style: AppFont.semiBold16,
                    ),
                    Text(
                      "Unkown",
                      style: AppFont.regular14
                          .copyWith(color: AppColorNeutral.neutral6),
                    ),
                  ],
                ),
              ],
            );
          },
          loading: () {
            return const ShimmerAppBarHome();
          },
          success: (userProfile) {
            return Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(userProfile.photo),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      userProfile.username,
                      style: AppFont.semiBold16,
                    ),
                    Text(
                      userProfile.job,
                      style: AppFont.regular14
                          .copyWith(color: AppColorNeutral.neutral6),
                    ),
                  ],
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class ShimmerAppBarHome extends StatelessWidget {
  const ShimmerAppBarHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColorNeutral.neutral5,
      highlightColor: AppColorNeutral.neutral2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.only(bottom: 10),
            height: 15,
            width: 50,
            color: Colors.amber,
          ),
          Container(
            height: 15,
            width: 70,
            color: Colors.amber,
          ),
        ],
      ),
    );
  }
}
