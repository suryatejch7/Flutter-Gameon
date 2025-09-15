import 'package:flutter/material.dart';
import 'dart:ui';
import '../../widgets/venue_card.dart';

class VenueListScreen extends StatefulWidget {
  const VenueListScreen({super.key});

  @override
  State<VenueListScreen> createState() => _VenueListScreenState();
}

class _VenueListScreenState extends State<VenueListScreen> {
  bool _showFilterModal = false;
  String filterRadius = '5 km';
  String filterType = 'Book'; // or 'Join'

  Widget _buildFilterModal(BuildContext context) {
    return Positioned.fill(
      child: GestureDetector(
        onTap: () => setState(() => _showFilterModal = false),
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
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Filters', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 18),
                    const Text('Radius'),
                    DropdownButton<String>(
                      value: filterRadius,
                      isExpanded: true,
                      items: ['2 km', '5 km', '10 km', '20 km', 'Any']
                          .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                          .toList(),
                      onChanged: (val) => setState(() => filterRadius = val ?? '5 km'),
                    ),
                    const SizedBox(height: 12),
                    const Text('Type'),
                    Row(
                      children: [
                        ChoiceChip(
                          label: const Text('Book'),
                          selected: filterType == 'Book',
                          onSelected: (v) => setState(() => filterType = 'Book'),
                        ),
                        const SizedBox(width: 8),
                        ChoiceChip(
                          label: const Text('Join'),
                          selected: filterType == 'Join',
                          onSelected: (v) => setState(() => filterType = 'Join'),
                        ),
                      ],
                    ),
                    // Add more filters here as needed
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF047857),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: () => setState(() => _showFilterModal = false),
                        child: const Text('Apply Filters', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
  String search = '';
  String radius = '5 km';
  bool loading = true;
  List<Map<String, dynamic>> venues = [];

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 700), () {
      setState(() {
        venues = [
          {
            'id': '1',
            'name': 'Mahindra Court',
            'rating': 4.2,
            'reviews': 7,
            'location': 'Located at Mahindra University, Bahadurpally',
            'price': 170,
            'image': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=400&q=80',
          },
          {
            'id': '2',
            'name': 'Gachibowli Stadium',
            'rating': 4.5,
            'reviews': 15,
            'location': 'Gachibowli, Hyderabad',
            'price': 250,
            'image': 'https://images.unsplash.com/photo-1464983953574-0892a716854b?auto=format&fit=crop&w=400&q=80',
          },
          {
            'id': '3',
            'name': 'LB Indoor Arena',
            'rating': 4.0,
            'reviews': 10,
            'location': 'LB Nagar, Hyderabad',
            'price': 200,
            'image': 'https://images.unsplash.com/photo-1517649763962-0c623066013b?auto=format&fit=crop&w=400&q=80',
          },
          {
            'id': '4',
            'name': 'Secunderabad Sports Complex',
            'rating': 4.3,
            'reviews': 12,
            'location': 'Secunderabad, Hyderabad',
            'price': 220,
            'image': 'https://images.unsplash.com/photo-1505843271134-2549c8b3914d?auto=format&fit=crop&w=400&q=80',
          },
        ];
        loading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredVenues = venues.where((v) => v['name'].toLowerCase().contains(search.toLowerCase())).toList();
    if (loading) {
      return Scaffold(
        backgroundColor: Color(0xFFF9FAFB),
        body: Center(
          child: CircularProgressIndicator(color: Color(0xFF047857)),
        ),
      );
    }
    return Scaffold(
      backgroundColor: Color(0xFFF9FAFB),
      body: Stack(
        children: [
          Column(
            children: [
              Container(
                color: Color(0xFF047857),
                padding: EdgeInsets.fromLTRB(24, MediaQuery.of(context).padding.top + 20, 24, 24),
                margin: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Venues', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold,)),
                  ],
                ),
              ),
              Expanded(
                child: filteredVenues.isEmpty
                    ? Center(
                        child: Text('No venues found.', style: TextStyle(color: Color(0xFF6B7280), fontSize: 16)),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(24),
                        itemCount: filteredVenues.length,
                        itemBuilder: (context, idx) {
                          final item = filteredVenues[idx];
                          return VenueCard(
                            venue: item,
                            onBookNow: () {
                              Navigator.pushNamed(context, '/venue_details');
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
          // Floating search bar and filters at bottom with acrylic area
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                child: Container(
                  color: Colors.white.withOpacity(0.7),
                  padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16, top: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: const Color(0xFFE5E7EB), // subtle light grey
                              width: 0.7, // very slim
                            ),
                          ),
                          child: TextField(
                            style: const TextStyle(fontSize: 16),
                            decoration: InputDecoration(
                              hintText: 'Search for venues...',
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                            ),
                            onChanged: (val) => setState(() => search = val),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.8),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: const Color(0xFFE5E7EB), // subtle light grey
                            width: 0.7, // very slim
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.07),
                              blurRadius: 6,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.tune, color: Color(0xFF047857)),
                          onPressed: () => setState(() => _showFilterModal = true),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (_showFilterModal) _buildFilterModal(context),
        ],
      ),
    );
  // (Removed duplicate/dead code)
  }
}
