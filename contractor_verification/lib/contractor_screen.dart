import 'dart:io';
import 'package:contractor_verification/components/profile_image_picker.dart';
import 'package:contractor_verification/components/verification_section.dart';
import 'package:contractor_verification/utils/sumsub_token_generator.dart';
import 'package:contractor_verification/utils/verification_services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_idensic_mobile_sdk_plugin/flutter_idensic_mobile_sdk_plugin.dart';
import 'package:image_picker/image_picker.dart';

import 'package:contractor_verification/components/multi_service_autocomplete.dart';
import 'package:contractor_verification/components/my_button.dart';
import 'package:contractor_verification/components/my_text_field.dart';

import 'contractor_details_screen.dart';

class ContractorScreen extends StatefulWidget {
  const ContractorScreen({super.key});

  @override
  State<ContractorScreen> createState() => _ContractorScreenState();
}

class _ContractorScreenState extends State<ContractorScreen> {
  VerificationServices verify = VerificationServices();
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController teamController = TextEditingController();

  File? imageFile;
  List<String> selectedServices = [];

  Future<void> pickImage() async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      setState(() {
        imageFile = File(pickedFile.path);
      });
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (imageFile == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please select a profile picture")),
        );
        return;
      }

      if (selectedServices.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please select at least 1 service")),
        );
        return;
      }

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ContractorDetailsScreen(
            name: nameController.text,
            address: addressController.text,
            teamMembers: teamController.text,
            services: selectedServices,
            imageFile: imageFile!,
          ),
        ),
      );
    }
  }

  final contractorServices = [
    'Plumbing',
    'Electrical',
    'HVAC (Heating, Ventilation, Air Conditioning)',
    'Roofing',
    'Painting',
    'Flooring',
    'Landscaping',
    'Pest Control',
    'Cleaning (Home / Commercial)',
    'Window & Door Installation',
    'Garage Door Repair',
    'Fence Installation & Repair',
    'Siding / Exterior Cladding',
    'Deck / Patio Construction',
    'Mold Removal',
    'Solar Panel Installation',
    'Insulation Installation',
    'Appliance Repair',
    'General Handyman / Home Maintenance',
    'Water Damage Restoration',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contractor Information"),
        backgroundColor: Colors.indigo,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ProfileImagePicker(imageFile: imageFile, onTap: pickImage),
              const SizedBox(height: 20),

              MyTextField(hintText: "Name", controller: nameController),
              MyTextField(hintText: "Address", controller: addressController),
              MyTextField(hintText: "Team Members", controller: teamController),

              MultiServiceAutocomplete(
                options: contractorServices,
                onChanged: (services) {
                  setState(() {
                    selectedServices = services;
                  });
                },
              ),

              // Row with Icon + Start Verification Button
              VerificationSection(onVerify: verify.startVerification),

              MyButton(text: "Submit", onTap: _submitForm),
            ],
          ),
        ),
      ),
    );
  }
}
