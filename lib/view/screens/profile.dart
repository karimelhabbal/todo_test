import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/constant/app_color.dart';
import '../widgets/profile_txt.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            ProfileText(txtName: 'NAME', txtvalue: 'Karim ElHABBAL'),
            Container(
              padding: EdgeInsets.all(10),
              margin: EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(10)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('PHONE', style: TextStyle(color: Colors.grey, fontSize: 10)),
                      Text(
                        '+20123 456-789',
                        style: TextStyle(color: Colors.grey.shade600, fontSize: 14, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  IconButton(
                    onPressed: () {
                      copyText('koko');
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('The text coppied to clipboard')));
                    },
                    icon: Icon(FontAwesomeIcons.copy, color: AppColor.main),
                  ),
                ],
              ),
            ),
            // ProfileText(
            //   txtName: 'PHONE',
            //   txtvalue: '+20123 456-789',
            // ),
            ProfileText(txtName: 'LEVEL', txtvalue: 'Senior'),
            ProfileText(txtName: 'YEARS OF EXPERIENCE', txtvalue: '7 Years'),
            ProfileText(txtName: 'LOCATION', txtvalue: 'Manzala Egypt'),
          ],
        ),
      ),
    );
  }

  void copyText(String txt) {
    Clipboard.setData(ClipboardData(text: txt));
  }
}
