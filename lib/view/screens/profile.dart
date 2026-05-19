import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:todo_test/controller/auth/auth_cubit.dart';

import '../../core/constant/app_color.dart';
import '../widgets/profile_txt.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, state) {
          if (state is AuthSuccess) {
            final user = state.user;
            return Padding(
              padding: const EdgeInsets.all(16),
              child: ListView(
                children: [
                  ProfileText(txtName: 'NAME', txtvalue: user.name),
                  Container(
                    padding: const EdgeInsets.all(10),
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('PHONE', style: TextStyle(color: Colors.grey, fontSize: 10)),
                            Text(
                              user.phone,
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        IconButton(
                          onPressed: () {
                            _copyText(user.phone, context);
                          },
                          icon: Icon(FontAwesomeIcons.copy, color: AppColor.main),
                        ),
                      ],
                    ),
                  ),
                  ProfileText(txtName: 'LEVEL', txtvalue: user.experienceLevel),
                  ProfileText(txtName: 'YEARS OF EXPERIENCE', txtvalue: '${user.experienceYears} Years'),
                  ProfileText(txtName: 'LOCATION', txtvalue: user.address),
                ],
              ),
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  void _copyText(String txt, BuildContext context) {
    Clipboard.setData(ClipboardData(text: txt));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Phone number copied to clipboard')),
    );
  }
}
