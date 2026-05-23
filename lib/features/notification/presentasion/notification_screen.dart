import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/constant.dart';
import '../data/cubit/notification_cubit.dart';
import 'components/card_notif.dart';


class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => NotificationScreenState();
}

class NotificationScreenState extends State<NotificationScreen> {
  // @override
  // void initState() {
  //   // TODO: implement initState
  //   context.read<NotificationCubit>().add(const NotificationEvent.onFetch());
  //   super.initState();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Notification",
          style: AppFont.regular20,
        ),
        toolbarHeight: 80,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
          color: Colors.black,
        ),
      ),
      body: BlocBuilder<NotificationCubit, NotificationState>(
        builder: (context, notif) {
          return notif.maybeWhen(
            orElse: () {
              return Container();
            },
            loading: () {
              return const Center(child: CircularProgressIndicator());
            },
            success: (notif) {
              final data = notif;
              if (data.isEmpty) {
                return const Center(child: Text("Belum ada notifikasi masuk"));
              }
              return ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, index) {
                  return CardNotif(notifModel: data[index]);
                },
              );
            },
            error: (error) {
              return Center(
                child: Text(error),
              );
            },
          );
        },
      ),
    );
  }
}
