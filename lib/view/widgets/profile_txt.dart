import 'package:flutter/material.dart';

class ProfileText extends StatelessWidget {
  const ProfileText({
    super.key,
    required this.txtName,
    required this.txtvalue,
  });

  final String txtName;
  final String txtvalue;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            txtName,
            style: TextStyle(
              color: Colors.grey,
              fontSize: 10,
            ),
          ),
          Text(
            txtvalue,
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
