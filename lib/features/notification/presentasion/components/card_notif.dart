import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/constant.dart';
import '../../data/models/notification_model.dart';


class CardNotif extends StatefulWidget {
  final NotificationModel notifModel;

  const CardNotif({
    super.key,
    required this.notifModel,
    // required this.note,
  });

  @override
  State<CardNotif> createState() => _CardNotifState();
}

class _CardNotifState extends State<CardNotif> {
  @override
  Widget build(BuildContext context) {
    // final pesan = widget.notif.body.length;
    // // int id = notif.senderPlace;
    // if (widget.notif.sender == 'null') {
    //   return const SizedBox
    //       .shrink();
    // }
    final dateEvent = DateFormat("EEEE, dd-MM-yyyy", "id_ID")
        .format(widget.notifModel.eventDate);
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      height: 150,
      width: 280,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: const Border.fromBorderSide(
            BorderSide(color: AppColorNeutral.neutral2, width: 1)),
        borderRadius: BorderRadius.circular(4),
        color: AppColorNeutral.neutral1,
      ),
      child: Row(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                alignment: Alignment.center,
                height: 50,
                width: 50,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  widget.notifModel.user[0].toUpperCase(),
                  style: GoogleFonts.ibmPlexSans(
                    fontSize: 24,
                    fontStyle: FontStyle.normal,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(
            width: 12,
          ),
          Expanded(
            // Menggunakan Expanded untuk mengatur tinggi kontainer
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  // Menggunakan Flexible untuk mengatur tinggi pada RichText
                  child: RichText(
                    overflow: TextOverflow.visible,
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: widget.notifModel.user,
                          style: AppFont.semiBold16,
                        ),
                        TextSpan(
                          text:
                              " ${widget.notifModel.subject}",
                          style: AppFont.medium16,
                        ),
                        // TextSpan(
                        //   text: "\n ${widget.notif.send}",
                        //   style: AppFont.medium16,
                        // ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text('Tanggal acara : $dateEvent'),
                // SizedBox(
                //   width: MediaQuery.of(context).size.width - 100,
                //   child: Row(
                //     mainAxisAlignment: MainAxisAlignment.start,
                //     children: [
                //       // ClipOval(child: Image.network(widget.notif.photo, width: 50,height: 50,)),
                //       SizedBox(
                //         width: 8,
                //       ),
                //       Flexible(
                //         child: Text(
                //           widget.notif.placeName == 'null'
                //               ? ''
                //               : widget.notif.placeName,
                //           style: AppFont.medium16,
                //           overflow: TextOverflow.ellipsis,
                //           maxLines: 1,
                //         ),
                //       ),
                //     ],
                //   ),
                // ),
                // if (widget.notif.notifType == 'client')
                //   Flexible(
                //     // Menggunakan Flexible untuk mengatur tinggi pada RichText
                //     child: SizedBox(
                //       width: MediaQuery.of(context).size.width - 100,
                //       child: RichText(
                //         overflow: TextOverflow.visible,
                //         text: TextSpan(
                //           children: [
                //             TextSpan(
                //               text: "Pesan :",
                //               style: AppFont.semiBold16,
                //             ),
                //             TextSpan(
                //               text: " ${widget.notif.body}",
                //               style: AppFont.medium16,
                //             ),
                //           ],
                //         ),
                //       ),
                //     ),
                //   ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
