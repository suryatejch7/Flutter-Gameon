import 'package:flutter/material.dart';

class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key});

  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> {
  final List<String> tabList = ['Upcoming', 'Previous', 'Cancelled'];
  String activeTab = 'Upcoming';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: const Color(0xFF047857),
        title: const Text('Bookings', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(24),
            ),
            height: 48,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final tabCount = tabList.length;
                final tabWidth = constraints.maxWidth / tabCount;
                final selectedIndex = tabList.indexOf(activeTab);
                return Stack(
                  children: [
                    AnimatedPositioned(
                      left: tabWidth * selectedIndex,
                      top: 0,
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.ease,
                      child: Container(
                        width: tabWidth,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.07),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Row(
                      children: tabList.map((t) {
                        return Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => activeTab = t),
                            child: Container(
                              height: 40,
                              alignment: Alignment.center,
                              child: Text(
                                t,
                                style: TextStyle(
                                  color: activeTab == t ? const Color(0xFF047857) : const Color(0xFF6B7280),
                                  fontWeight: activeTab == t ? FontWeight.bold : FontWeight.w500,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                );
              },
            ),
          ),
          Expanded(
            child: Builder(
              builder: (context) {
                if (activeTab == 'Upcoming') {
                  return _bookingListPlaceholder('No upcoming bookings');
                } else if (activeTab == 'Previous') {
                  return _bookingListPlaceholder('No previous bookings');
                } else {
                  return _bookingListPlaceholder('No cancelled bookings');
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _bookingListPlaceholder(String text) {
    return Center(
      child: Text(text, style: const TextStyle(color: Color(0xFF6B7280), fontSize: 16)),
    );
  }
}
