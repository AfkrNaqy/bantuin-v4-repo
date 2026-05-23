import 'package:cloud_firestore/cloud_firestore.dart';

import '../model/ringtone_model.dart';

class RingtoneFirebase {
  FirebaseFirestore _ringtone = FirebaseFirestore.instance;

  Future<List<RingtoneModel>> fetchRingtone() async {
    var data = await _ringtone.collection('ringtone').get().then(
      (value) {
        var result = value.docs.map(
          (e) => RingtoneModel.fromJson(e.id, e.data()),
        );
        return result.toList();
      },
    );
    return data;
  }
}
