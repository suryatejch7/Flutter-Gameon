import 'package:flutter/material.dart';

class JoinGameDetailsScreen extends StatefulWidget {
  const JoinGameDetailsScreen({super.key});

  // You can pass game/venue data here in the future
  @override
  State<JoinGameDetailsScreen> createState() => _JoinGameDetailsScreenState();
}

class _JoinGameDetailsScreenState extends State<JoinGameDetailsScreen> {
  int joiningCount = 1;
  final int maxAvailable = 2; // Example: 2 spots left

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF047857),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('Game Details', style: TextStyle(color: Colors.white)),
      ),
      body: ListView(
        children: [
          // Venue image
          Image.network(
            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80',
            width: double.infinity,
            height: 200,
            fit: BoxFit.cover,
          ),
          Container(
            color: const Color(0xFF047857),
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(24, 20, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Mahindra Court', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                SizedBox(height: 4),
                Text('Located at Mahindra University, Bahadurpally', style: TextStyle(color: Colors.white, fontSize: 16)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.person, color: Color(0xFF047857)),
                    SizedBox(width: 8),
                    Text('Organizer: Rajamouli', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: const [
                    Icon(Icons.phone, color: Color(0xFF047857), size: 18),
                    SizedBox(width: 8),
                    Text('+91 9876543210', style: TextStyle(fontSize: 15)),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Icon(Icons.people, color: Color(0xFF047857)),
                    const SizedBox(width: 8),
                    const Text('Players: ', style: TextStyle(fontSize: 16)),
                    Text('2/4', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF047857))),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Color(0xFFFEF3C7),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text('2 spots left', style: TextStyle(color: Color(0xFFB45309), fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const Text('How many are joining?', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove_circle, color: Color(0xFF047857)),
                      onPressed: joiningCount > 1 ? () => setState(() => joiningCount--) : null,
                    ),
                    Text('$joiningCount', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    IconButton(
                      icon: const Icon(Icons.add_circle, color: Color(0xFF047857)),
                      onPressed: joiningCount < maxAvailable ? () => setState(() => joiningCount++) : null,
                    ),
                    const SizedBox(width: 12),
                    Text('of $maxAvailable available', style: const TextStyle(color: Color(0xFF6B7280))),
                  ],
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF047857),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                    ),
                    onPressed: () {
                      // TODO: Handle join logic
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Joined with $joiningCount player(s)!')),
                      );
                    },
                    child: const Text('Join Game', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
