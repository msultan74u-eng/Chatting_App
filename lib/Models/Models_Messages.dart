

import 'package:cloud_firestore/cloud_firestore.dart';
import '../Constants/Constants.dart';

class Messages {
  Messages(this.message, this.id, this.date);

  final String? message;
  final String id;
  final DateTime date;

  factory Messages.fromJson(jsonData) {
    return Messages(
      jsonData[kMessagesText],
      jsonData['id'],
      (jsonData['date'] as Timestamp).toDate(),   // ✔ هنا الحل
    );
  }
}
