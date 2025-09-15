import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class JoinGameScreen extends StatefulWidget {
  const JoinGameScreen({super.key});

  @override
  State<JoinGameScreen> createState() => _JoinGameScreenState();
}

class _JoinGameScreenState extends State<JoinGameScreen> {
  bool filterModalVisible = false;
  String selectedSport = 'Badminton';
  DateTime selectedDate = DateTime.now();
  TimeOfDay startTime = TimeOfDay.now();
  TimeOfDay endTime = TimeOfDay.now();
  final List<String> sports = ['Badminton', 'Tennis', 'Table Tennis', 'Squash', 'Football', 'Basketball'];

  final List<Map<String, dynamic>> games = [
    {
      'id': '1',
      'sport': 'Badminton',
      'venue': 'Mahindra Court',
      'court': 'Court B2',
      'date': '2025-08-17',
      'time': '20:47',
      'image': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80',
      'players': 3,
      'maxPlayers': 4,
      'price': 40,
      'organizer': 'Rajamouli',
      'status': '1 spot left',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.only(bottom: 20),
            children: [
              // Edge-to-edge header
              Container(
                color: Color(0xFF047857),
                width: double.infinity,
                padding: EdgeInsets.fromLTRB(24, MediaQuery.of(context).padding.top + 20, 24, 24),
                margin: const EdgeInsets.only(bottom: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Join Games', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                    SizedBox(height: 4),
                    Text('Find and join available games', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w400)),
                  ],
                ),
              ),
              // Rest of the content with horizontal padding
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFF3F4F6),
                          foregroundColor: Color(0xFF111827),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                          padding: EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                        ),
                        onPressed: () => setState(() => filterModalVisible = true),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: const [
                            Text('Filter', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                            SizedBox(width: 8),
                            Icon(Icons.tune, color: Color(0xFF6B7280), size: 18),
                          ],
                        ),
                      ),
                    ),
                    ...games.map((game) => _gameCard(context, game)),
                  ],
                ),
              ),
            ],
          ),
          if (filterModalVisible) _buildFilterModal(context),
        ],
      ),
    );
  }

  Widget _gameCard(BuildContext context, Map<String, dynamic> game) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(18),
              topRight: Radius.circular(18),
            ),
            child: Image.network(
              game['image'],
              width: double.infinity,
              height: 160,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(game['venue'], style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF111827))),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFEA580C),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, '/join_game_details');
                      },
                      child: Text('Join', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                Text('At ${game['court']} | 17/8/2025 at 08:47 pm', style: TextStyle(color: Color(0xFF6B7280), fontSize: 13)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text('${game['players']}/${game['maxPlayers']} players', style: TextStyle(color: Color(0xFF6B7280), fontSize: 14)),
                    const SizedBox(width: 10),
                    Container(
                      decoration: BoxDecoration(
                        color: Color(0xFFFEF3C7),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      child: Text(game['status'], style: TextStyle(color: Color(0xFFB45309), fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                Text('₹${game['price']}/player', style: TextStyle(color: Color(0xFF047857), fontWeight: FontWeight.bold, fontSize: 16, height: 1.3)),
                Divider(color: Color(0xFFE5E7EB), height: 16),
                Row(
                  children: [
                    Text('Organised by:', style: TextStyle(color: Color(0xFF6B7280), fontSize: 12)),
                    const SizedBox(width: 4),
                    Icon(Icons.person, color: Color(0xFF374151), size: 16),
                    const SizedBox(width: 4),
                    Text(game['organizer'], style: TextStyle(color: Color(0xFF374151), fontSize: 14, fontWeight: FontWeight.w500)),
                    Spacer(),
                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/join_game_details');
                      },
                      child: Text('Details', style: TextStyle(color: Color(0xFF047857), fontWeight: FontWeight.bold, fontSize: 13, decoration: TextDecoration.underline)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterModal(BuildContext context) {
    return Positioned.fill(
      child: GestureDetector(
        onTap: () => setState(() => filterModalVisible = false),
        child: Container(
          color: Colors.black.withOpacity(0.25),
          child: Center(
            child: GestureDetector(
              onTap: () {},
              child: Container(
                width: MediaQuery.of(context).size.width * 0.85,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Filter Games', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF047857))),
                      const SizedBox(height: 16),
                      Text('Sport', style: TextStyle(color: Color(0xFF374151), fontWeight: FontWeight.w500)),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: sports.map((sport) => GestureDetector(
                          onTap: () => setState(() => selectedSport = sport),
                          child: Container(
                            decoration: BoxDecoration(
                              color: selectedSport == sport ? Color(0xFF047857) : Color(0xFFF3F4F6),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            padding: EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                            child: Text(sport, style: TextStyle(color: selectedSport == sport ? Colors.white : Color(0xFF374151), fontWeight: FontWeight.bold)),
                          ),
                        )).toList(),
                      ),
                      const SizedBox(height: 16),
                      Text('Date', style: TextStyle(color: Color(0xFF374151), fontWeight: FontWeight.w500)),
                      const SizedBox(height: 6),
                      GestureDetector(
                        onTap: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: selectedDate,
                            firstDate: DateTime(2020),
                            lastDate: DateTime(2100),
                          );
                          if (picked != null) setState(() => selectedDate = picked);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Color(0xFFF3F4F6),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          padding: EdgeInsets.all(10),
                          child: Text(DateFormat('EEE, MMM d, yyyy').format(selectedDate), style: TextStyle(color: Color(0xFF374151), fontWeight: FontWeight.w500)),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text('Time Range', style: TextStyle(color: Color(0xFF374151), fontWeight: FontWeight.w500)),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () async {
                                final picked = await showTimePicker(
                                  context: context,
                                  initialTime: startTime,
                                );
                                if (picked != null) setState(() => startTime = picked);
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Color(0xFFF3F4F6),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                padding: EdgeInsets.all(10),
                                child: Text(startTime.format(context), style: TextStyle(color: Color(0xFF374151), fontWeight: FontWeight.w500)),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text('to', style: TextStyle(color: Color(0xFF374151), fontWeight: FontWeight.bold)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: GestureDetector(
                              onTap: () async {
                                final picked = await showTimePicker(
                                  context: context,
                                  initialTime: endTime,
                                );
                                if (picked != null) setState(() => endTime = picked);
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Color(0xFFF3F4F6),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                padding: EdgeInsets.all(10),
                                child: Text(endTime.format(context), style: TextStyle(color: Color(0xFF374151), fontWeight: FontWeight.w500)),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () => setState(() => filterModalVisible = false),
                            child: Text('Apply', style: TextStyle(color: Color(0xFF047857), fontWeight: FontWeight.bold, fontSize: 16)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
