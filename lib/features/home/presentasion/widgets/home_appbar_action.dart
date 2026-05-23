import 'package:flutter/material.dart';

import '../../../../core/constants/constant.dart';
import '../../../notification/presentasion/notification_screen.dart';


class HomeAppBarAction extends StatelessWidget {
  const HomeAppBarAction({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 20, top: 20),
      child: Stack(
        children: [
          IconButton(
            splashRadius: 20,
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => const NotificationScreen(),
              ));
            },
            icon: const Icon(
              Icons.notifications_none_outlined,
              color: AppColorNeutral.neutral4,
              size: 30,
            ),
          ),
          Positioned(
            right: 0,
            top: 0,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(10),
              ),
              constraints: const BoxConstraints(
                minWidth: 16,
                minHeight: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
