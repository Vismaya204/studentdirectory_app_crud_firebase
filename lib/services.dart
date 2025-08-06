import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

Future<void> crudoperations({
  required String name,
  required String email,
  required String phone,
  required BuildContext context,
}) async {
  try {
    await FirebaseFirestore.instance.collection("datas").add({
      "Name": name,
      "Email": email,
      "Phone": phone,
    });
    Navigator.pop(context);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("add data store ")));
  } catch (e) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(e.toString())));
  }
}

Stream<QuerySnapshot> getstudent() {
  return FirebaseFirestore.instance.collection("datas").snapshots();
}

Future<void> deletestu(String id) async {
  try {
    await FirebaseFirestore.instance.collection("datas").doc(id).delete();
  } catch (e) {}
}

Future<void> updatedata(
  String name,
  String email,
  String phone,
  BuildContext context,
  String id,
) async {
  try {
    await FirebaseFirestore.instance.collection("datas").doc(id).update({
      "Name": name,
      "Email": email,
      "Phone": phone,
    });
    Navigator.pop(context);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Updated successfully")));
  } catch (e) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(e.toString())));
  }
}
