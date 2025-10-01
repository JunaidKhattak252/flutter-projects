import 'dart:io';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:contractor_verification/components/info_card.dart';
import 'package:contractor_verification/components/info_card_list.dart';
import 'package:contractor_verification/components/my_button.dart';

class HelperDetailsScreen extends StatelessWidget {
  final String name;
  final String address;
  final List<String> jobPreferences;
  final String hourlyRate;
  final File imageFile;

  const HelperDetailsScreen({
    super.key,
    required this.name,
    required this.address,
    required this.jobPreferences,
    required this.hourlyRate,
    required this.imageFile,
  });

  // Future<void> saveHelperDetails({required String name,required String address,
  // required List<String>jonPreferences,
  // required String hourlyRate,
  // required File imageFile}) async {
  //   try {
  //     // Upload image to Firebase Storage
  //     final storageRef = FirebaseStorage.instance.ref().child(
  //       "helpers/${DateTime.now().millisecondsSinceEpoch}.jpg",
  //     );

  //     UploadTask uploadTask = storageRef.putFile(imageFile);
  //     TaskSnapshot snapshot = await uploadTask;

  //     final imageUrl = await snapshot.ref.getDownloadURL();

  //     // Save helper details to Firestore
  //     await FirebaseFirestore.instance.collection('helpers').add({
  //       'name': name,
  //       'address': address,
  //       'jobPreferences': jobPreferences,
  //       'hourlyRate': hourlyRate,
  //       'imageUrl': imageUrl,
  //       'timestamp': FieldValue.serverTimestamp(),
  //     });
  //   } catch (e) {
  //     print("Error saving helper details: $e");
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 40),
            Center(
              child: CircleAvatar(
                radius: 60,
                backgroundImage: FileImage(imageFile),
              ),
            ),
            const SizedBox(height: 20),
            InfoCard(title: "Name", value: name),
            InfoCard(title: "Address", value: address),
            InfoCard(title: "Hourly Rate", value: "\$$hourlyRate/hr"),
            InfoCardList(title: "Job Preferences", items: jobPreferences),

            const SizedBox(height: 20),
            MyButton(
              text: 'Save',
              onTap: () {
                // saveHelperDetails(
                //   name: name,
                //   address: address,
                //   jonPreferences: jobPreferences,
                //   hourlyRate: hourlyRate,
                //   imageFile: imageFile,
                // );
              },
            ),
          ],
        ),
      ),
    );
  }
}
