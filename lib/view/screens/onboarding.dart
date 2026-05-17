import 'package:flutter/material.dart';
import 'package:todo_test/view/screens/login.dart';

import '../widgets/custom_button.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Image.asset('assets/images/image1.png'),
          Text(
            'Task Management & \n To-Do List',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          Text(
            'This productive tool is designed to help\n you better manage your task\n project-wise conveniently!',
            style: TextStyle(color: Colors.grey),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: CustomButton(
              txt: 'Let\'s Start ->',
              onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => Login())),
            ),
          ),
        ],
      ),
    );
  }
}
