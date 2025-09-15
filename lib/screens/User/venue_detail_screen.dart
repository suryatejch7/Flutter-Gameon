import 'package:flutter/material.dart';
import 'package:flutter_app/widgets/amenity_chip.dart';

class VenueDetailScreen extends StatefulWidget {
  const VenueDetailScreen({super.key});

  @override
  State<VenueDetailScreen> createState() => _VenueDetailScreenState();
}

class _VenueDetailScreenState extends State<VenueDetailScreen> {
  final List<String> images = [
    'https://via.placeholder.com/400x200',
    'https://via.placeholder.com/400x200/008000',
    'https://via.placeholder.com/400x200/cccccc',
  ];
  int activeIndex = 0;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final topPadding = MediaQuery.of(context).padding.top;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Column(
            children: [
              // Header
              Container(
                color: Color(0xFF047857),
                padding: EdgeInsets.fromLTRB(20, topPadding + 16, 20, 16),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    SizedBox(width: 12),
                    Text('Venue Details', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  children: [
                    // Image Carousel
                    SizedBox(
                      height: 224,
                      child: PageView.builder(
                        itemCount: images.length,
                        onPageChanged: (i) => setState(() => activeIndex = i),
                        itemBuilder: (context, i) => Image.network(
                          images[i],
                          width: width,
                          height: 224,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    // Dots Indicator
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(images.length, (i) => Container(
                        height: 8,
                        width: 8,
                        margin: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                        decoration: BoxDecoration(
                          color: i == activeIndex ? Color(0xFFEA580C) : Color(0xFFD1D5DB),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      )),
                    ),
                    // Venue Info
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Mahindra Court', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                          Row(
                            children: [
                              Icon(Icons.location_on_outlined, size: 18, color: Colors.grey),
                              SizedBox(width: 4),
                              Text('Hyderabad, India', style: TextStyle(color: Color(0xFF4B5563))),
                            ],
                          ),
                          Row(
                            children: [
                              ...List.generate(4, (i) => Icon(Icons.star, size: 18, color: Color(0xFFEA580C))),
                              Icon(Icons.star_border, size: 18, color: Color(0xFFEA580C)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // Amenities
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Amenities', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18)),
                          SizedBox(height: 8),
                          Wrap(
                            spacing: 0,
                            runSpacing: 0,
                            children: [
                              AmenityChip(icon: Icons.directions_car_outlined, label: 'Parking'),
                              AmenityChip(icon: Icons.wb_sunny_outlined, label: 'Lighting'),
                              AmenityChip(icon: Icons.water_drop_outlined, label: 'Washrooms'),
                              AmenityChip(icon: Icons.local_cafe_outlined, label: 'Refreshments'),
                              AmenityChip(icon: Icons.people_outline, label: 'Seating'),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // About
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 80),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('About', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18)),
                          SizedBox(height: 8),
                          Text('Mahindra Court is a premium venue with world-class facilities, suitable for matches, tournaments, and casual games. Book your slot easily and enjoy top-notch amenities.', style: TextStyle(color: Color(0xFF4B5563))),
                          SizedBox(height: 16),
                          Text('Price: ₹500/hour', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18)),
                          SizedBox(height: 4),
                          Text('Limited Slots Available', style: TextStyle(color: Color(0xFFEA580C), fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          // Book Button
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Color(0xFFE5E7EB), width: 1)),
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF047857),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () {},
                child: Text('Book Now', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
        ],
      ),
    );
  }

}
