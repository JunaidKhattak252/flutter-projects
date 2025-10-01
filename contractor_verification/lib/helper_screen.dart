import 'dart:io';

import 'package:contractor_verification/components/multi_service_autocomplete.dart';
import 'package:contractor_verification/components/my_button.dart';
import 'package:contractor_verification/components/my_text_field.dart';
import 'package:contractor_verification/components/profile_image_picker.dart';
import 'package:contractor_verification/components/verification_section.dart';
import 'package:contractor_verification/helper_detail_screen.dart';
import 'package:contractor_verification/utils/verification_services.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class HelperScreen extends StatefulWidget {
  const HelperScreen({super.key});

  @override
  State<HelperScreen> createState() => _HelperScreenState();
}

class _HelperScreenState extends State<HelperScreen> {
  VerificationServices verify = VerificationServices();

  List<String> selectedServices = [];
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController hourlyRateController = TextEditingController();

  File? imageFile;
  List<String> jobPreferences = [];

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
    }

    if (selectedServices.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select at least 1 job preference"),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HelperDetailsScreen(
          name: nameController.text.trim(),
          address: addressController.text.trim(),
          jobPreferences: selectedServices,
          hourlyRate: hourlyRateController.text.trim(),
          imageFile: imageFile!,
        ),
      ),
    );
  }

  final helperJobs = [
    'Packing Helper',
    'Loading & Unloading Helper',
    'Furniture Assembler / Disassembler',
    'Driver (Van / Truck)',
    'Electrician',
    'Plumber',
    'Painter',
    'Cleaner',
    'Gardener',
    'Security Guard',
    'IT / Network Setup Helper',
    'Carpenter',
    'Household Appliance Installer',
    'General Labour',
    'Pet Relocation Helper',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Helper Information"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ProfileImagePicker(imageFile: imageFile, onTap: pickImage),

              const SizedBox(height: 20),
              MyTextField(hintText: 'Name', controller: nameController),
              MyTextField(hintText: 'Address', controller: addressController),
              MyTextField(
                hintText: 'Hourly Rate',
                controller: hourlyRateController,
                keyboardType: TextInputType.number,
                prefixText: "\$ ",
                suffixText: " /hr",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your horly rate";
                  }
                  if (double.tryParse(value) == null) {
                    return "Please enter a valid number";
                  }
                  return null;
                },
              ),

              MultiServiceAutocomplete(
                options: helperJobs,
                onChanged: (services) {
                  setState(() {
                    selectedServices = services;
                  });
                },
              ),

              VerificationSection(onVerify: verify.startVerification),

              MyButton(text: "Submit", onTap: _submitForm),
            ],
          ),
        ),
      ),
    );
  }
}
