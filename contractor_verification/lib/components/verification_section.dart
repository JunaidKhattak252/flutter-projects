import 'dart:async';

import 'package:flutter/material.dart';
import 'my_button.dart';

class VerificationSection extends StatelessWidget {
  final FutureOr<void> Function() onVerify;

  const VerificationSection({super.key, required this.onVerify});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      // decoration: BoxDecoration(
      //   color: Colors.indigo.shade50,
      //   borderRadius: BorderRadius.circular(12),
      //   border: Border.all(color: Colors.indigo.shade200),
      // ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Icon(Icons.verified_user, color: Colors.green, size: 40),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              children: [MyButton(text: "Start Verification", onTap: onVerify)],
            ),
          ),
        ],
      ),
    );
  }
}
