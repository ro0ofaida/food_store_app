import 'package:flutter/material.dart';
import 'package:flutter_project1/widgets/profile_item.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool switchValue = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "Profile",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: Color(0xffFF5E00),
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProfileItem(title: "Edit Profile", icon: Icons.person),
          ProfileItem(title: "Change Password", icon: Icons.key),
          ProfileItem(title: "My Cards", icon: Icons.credit_card),
          Padding(
            padding: const EdgeInsets.all(19.0),
            child: Text(
              "App Settings",
              style: TextStyle(
                color: Color(0xffFF5E00),
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: 19),
            value: switchValue,
            onChanged: (value) {
              setState(() {
                switchValue = value;
              });
            },
            activeTrackColor: Color(0xffFF5E00),
            title: Text(
              'Notifications',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xff906233),
              ),
            ),
            secondary: Icon(
              Icons.notifications,
              color: Color(0xff804F1E),
              size: 30,
            ),
          ),
          ProfileItem(
            title: "Language",
            icon: Icons.translate,
            trailingwidget: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "English",
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xff804F1E),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(width: 10),
                Icon(
                  Icons.arrow_forward_ios,
                  color: Color(0xff804F1E),
                  size: 15,
                ),
              ],
            ),
          ),
          ProfileItem(title: "Logout", icon: Icons.logout),
        ],
      ),
    );
  }
}
