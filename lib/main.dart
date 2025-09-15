import 'package:flutter/material.dart';
import 'screens/register_screen.dart';
import 'screens/User/home_screen.dart';
import 'screens/User/profile_screen.dart';
import 'screens/User/social_screen.dart';
import 'screens/User/venue_list_screen.dart';
import 'screens/User/venue_detail_screen.dart';
import 'screens/User/quick_book_screen.dart';
import 'screens/User/join_game_screen.dart';
import 'screens/User/create_game_screen.dart';
import 'screens/User/join_game_details_screen.dart';
import 'screens/Client/owner_dashboard_screen.dart';
import 'screens/Client/add_edit_event_screen.dart';
import 'screens/Client/event_detail_screen.dart';
import 'screens/Client/booking_management_screen.dart';
import 'screens/Client/booking_analytics_screen.dart';
import 'screens/Client/venue_profile_screen.dart';
import 'screens/analytics_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/register',
      routes: {
        '/register': (context) => RegisterScreen(),
        '/home': (context) => const MainUserNav(),
        '/profile': (context) => ProfileScreen(),
        '/social': (context) => SocialScreen(),
        '/venues': (context) => VenueListScreen(),
        '/venue_details': (context) => VenueDetailScreen(),
        '/quick_book': (context) => QuickBookScreen(),
        '/join_game': (context) => JoinGameScreen(),
        '/join_game_details': (context) => JoinGameDetailsScreen(),
        '/create_game': (context) => CreateGameScreen(),
        '/client_dashboard': (context) => OwnerDashboardScreen(),
        '/add_event': (context) => const AddEditEventScreen(),
        '/edit_event': (context) => const AddEditEventScreen(isEdit: true),
        '/event_detail': (context) => const EventDetailScreen(),
        '/booking_management': (context) => const BookingManagementScreen(),
        '/booking_analytics': (context) => const BookingAnalyticsScreen(),
        '/venue_profile': (context) => const VenueProfileScreen(),
        '/analytics': (context) => AnalyticsScreen(),
      },
    );
  }
}

class MainUserNav extends StatefulWidget {
  const MainUserNav({super.key});

  @override
  State<MainUserNav> createState() => _MainUserNavState();
}

class _MainUserNavState extends State<MainUserNav> {
  int _selectedIndex = 0;
  static final List<Widget> _pages = [
    HomeScreen(),
    VenueListScreen(),
    SocialScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFF047857),
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.sports_tennis), label: 'Venues'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Social'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
