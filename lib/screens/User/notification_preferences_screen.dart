import 'package:flutter/material.dart';

class NotificationPreferencesScreen extends StatefulWidget {
  const NotificationPreferencesScreen({super.key});

  @override
  State<NotificationPreferencesScreen> createState() => _NotificationPreferencesScreenState();
}

class _NotificationPreferencesScreenState extends State<NotificationPreferencesScreen> {
  final Map<String, bool> notificationTypes = {
    'Game Reminders': true,
    'Booking Updates': true,
    'Promotions': false,
    'App Announcements': true,
  };
  bool saving = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF047857),
        title: const Text('Notification Preferences', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Select the notifications you want to receive:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF047857))),
            const SizedBox(height: 24),
            ...notificationTypes.keys.map((type) => CheckboxListTile(
                  value: notificationTypes[type],
                  onChanged: (val) => setState(() => notificationTypes[type] = val ?? false),
                  title: Text(type, style: const TextStyle(fontSize: 15, color: Color(0xFF047857), fontWeight: FontWeight.w500)),
                  activeColor: const Color(0xFF047857),
                  controlAffinity: ListTileControlAffinity.leading,
                  contentPadding: EdgeInsets.zero,
                )),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF047857),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: saving
                    ? null
                    : () async {
                        setState(() => saving = true);
                        await Future.delayed(const Duration(seconds: 1));
                        setState(() => saving = false);
                        Navigator.pop(context);
                      },
                child: saving
                    ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : const Text('Confirm', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
