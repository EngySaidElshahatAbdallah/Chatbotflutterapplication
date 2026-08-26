import 'package:flutter/material.dart';

import '../main.dart';
import '../welcome_screen/welcome_screen.dart';

class ProfileScreen extends StatefulWidget {
  final AppState appState;

  const ProfileScreen({
    super.key,
    required this.appState,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool notifications = true;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 8),

          const Text(
            'Profile',
            style: TextStyle(
              color: orange,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Expanded(
            child: ListView(
              children: [
                ProfileItem(
                  icon: Icons.person,
                  title: 'Edit Profile',
                  onTap: () {},
                ),

                ProfileItem(
                  icon: Icons.key,
                  title: 'Change Password',
                  onTap: () {},
                ),

                ProfileItem(
                  icon: Icons.credit_card,
                  title: 'My Cards',
                  onTap: () {},
                ),

                const Padding(
                  padding: EdgeInsets.fromLTRB(
                    11,
                    18,
                    0,
                    8,
                  ),
                  child: Text(
                    'App Settings',
                    style: TextStyle(
                      color: orange,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                ListTile(
                  dense: true,
                  leading: const Icon(
                    Icons.notifications,
                    color: brown,
                  ),
                  title: const Text(
                    'Notifications',
                    style: TextStyle(
                      color: brown,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  trailing: Switch(
                    value: notifications,
                    activeColor: orange,
                    onChanged: (value) {
                      setState(() {
                        notifications = value;
                      });
                    },
                  ),
                ),

                ProfileItem(
                  icon: Icons.translate,
                  title: 'Language',
                  trailing: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'English',
                        style: TextStyle(
                          color: brown,
                          fontSize: 12,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(
                        Icons.chevron_right,
                        color: brown,
                      ),
                    ],
                  ),
                  onTap: () {},
                ),

                ProfileItem(
                  icon: Icons.logout,
                  title: 'Logout',
                  onTap: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => WelcomeScreen(
                          appState: widget.appState,
                        ),
                      ),
                          (route) => false,
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget? trailing;
  final VoidCallback onTap;

  const ProfileItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      leading: Icon(
        icon,
        color: brown,
        size: 22,
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: brown,
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
      ),
      trailing: trailing ??
          const Icon(
            Icons.chevron_right,
            color: brown,
          ),
      onTap: onTap,
    );
  }
}