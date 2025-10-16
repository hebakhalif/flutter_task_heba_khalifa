import 'package:flutter/material.dart';

Widget buildDivider() {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Divider(
      color: Colors.grey.shade300,
      thickness: 1, 
      height: 1, 
    ),
  );
}
