import 'package:flutter/material.dart';

class ProfileItem extends StatelessWidget {
  const ProfileItem({
    super.key,
    required this.title,
    required this.icon,
    this.trailingwidget,
  });
  final String title;
  final IconData icon;
  final Widget? trailingwidget;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, size: 30, color: Color(0xff804F1E)),
      title: Text(
        title,
        style: TextStyle(
          color: Color(0xff804F1E),
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
      trailing:
          trailingwidget ??
          Icon(Icons.arrow_forward_ios, color: Color(0xff804F1E), size: 15),
    );
  }
}
