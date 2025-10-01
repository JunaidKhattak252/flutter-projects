import 'dart:io';
import 'package:contractor_verification/components/info_card.dart';
import 'package:contractor_verification/components/info_card_list.dart';
import 'package:contractor_verification/components/my_button.dart';
import 'package:flutter/material.dart';

class ContractorDetailsScreen extends StatelessWidget {
  final String name;
  final String address;
  final String teamMembers;
  final List<String> services;
  final File imageFile;

  const ContractorDetailsScreen({
    super.key,
    required this.name,
    required this.address,
    required this.teamMembers,
    required this.services,
    required this.imageFile,
  });

  @override
  Widget build(BuildContext context) {
    // Future<void> saveContractorDetails({
    //   required String name,
    //   required String address,
    //   required String teamMembers,
    //   required List<String> services,
    //   required File imageFile,
    // }) async {
    //   try {
    //     //now upload image to firebase storage first
    //     final storageRef = FirebaseStorage.instance.ref().child(
    //       "contractors/${DateTime.now().millisecondsSinceEpoch}.jpg",
    //     );

    //     UploadTask uploadTask = storageRef.putFile(imageFile);
    //     TaskSnapshot snapshot = await uploadTask;

    //     //download image url to store that in firestore
    //     final imageUrl = await snapshot.ref.getDownloadURL();

    //     //now save contractor details to firestore
    //     await FirebaseFirestore.instance.collection('contractors').add({
    //       'name': name,
    //       'address': address,
    //       'teamMembers': teamMembers,
    //       'services': services,
    //       'imageUrl': imageUrl,
    //       'timestamp': FieldValue.serverTimestamp(),
    //     });
    //   } catch (e) {
    //     print("Error saving contractor details: $e");
    //   }
    // }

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
            InfoCard(title: "Team Members", value: teamMembers),
            InfoCardList(title: "Services", items: services),
            MyButton(
              text: 'Save',
              onTap: () {
                // saveContractorDetails(
                //   name: name,
                //   address: address,
                //   teamMembers: teamMembers,
                //   services: services,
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
