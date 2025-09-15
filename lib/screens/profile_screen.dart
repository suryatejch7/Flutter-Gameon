import 'package:flutter/material.dart';
import 'dart:math';
import 'User/bookings_screen.dart';
import 'User/notification_preferences_screen.dart';
import 'package:flutter_app/widgets/profile_option_tile.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool loading = true;
  Map<String, dynamic>? user;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 700), () {
      setState(() {
        user = {
          'id': '1',
          'firstName': 'Surya',
          'lastName': 'Tej',
          'phone': '+91 9876543210',
          'profileImageUrl': '',
          'gender': 'Male',
          'age': 24,
        };
        loading = false;
      });
    });
  }

  double responsiveFontSize(BuildContext context, double base) {
    final width = MediaQuery.of(context).size.width;
    double scale = width / 375;
    scale = max(0.9, min(scale, 1.15));
    return base * scale;
  }

  @override
  Widget build(BuildContext context) {
    if (loading || user == null) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: const Center(
          child: CircularProgressIndicator(color: Color(0xFF047857)),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          Container(
            color: const Color(0xFF047857),
            padding: EdgeInsets.fromLTRB(20, MediaQuery.of(context).padding.top + 24, 20, 24),
            margin: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: NetworkImage(user!['profileImageUrl'].isNotEmpty
                      ? user!['profileImageUrl']
                      : 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&w=80&h=80&fit=crop&crop=face'),
                  backgroundColor: Colors.white,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${user!['firstName']} ${user!['lastName']}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: responsiveFontSize(context, 22),
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        user!['phone'],
                        style: TextStyle(
                          color: Color(0xFFD1FAE5),
                          fontSize: responsiveFontSize(context, 14),
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            user!['gender'],
                            style: TextStyle(
                              color: Color(0xFFD1FAE5),
                              fontSize: responsiveFontSize(context, 14),
                            ),
                          ),
                          SizedBox(width: 10),
                          Text(
                            user!['age'].toString(),
                            style: TextStyle(
                              color: Color(0xFFD1FAE5),
                              fontSize: responsiveFontSize(context, 14),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // New Profile Options List
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              children: [
                // Removed 'My Games' option
                ProfileOptionTile(
                  icon: Icons.bar_chart,
                  title: 'Stats',
                  onTap: () {},
                  fontSize: responsiveFontSize(context, 17),
                ),
                SizedBox(height: 12),
                ProfileOptionTile(
                  icon: Icons.calendar_today,
                  title: 'Bookings',
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => BookingsScreen()));
                  },
                  fontSize: responsiveFontSize(context, 17),
                ),
                SizedBox(height: 12),
                ProfileOptionTile(
                  icon: Icons.notifications_active,
                  title: 'Notification Preferences',
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => NotificationPreferencesScreen()));
                  },
                  fontSize: responsiveFontSize(context, 17),
                ),
                SizedBox(height: 12),
                ProfileOptionTile(
                  icon: Icons.settings,
                  title: 'Profile Settings',
                  onTap: () {},
                  fontSize: responsiveFontSize(context, 17),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

}