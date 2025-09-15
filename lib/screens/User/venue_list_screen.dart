import 'package:flutter/material.dart';
import 'dart:ui';
import '../../widgets/venue_card.dart';

class VenueListScreen extends StatefulWidget {
  const VenueListScreen({super.key});

  @override
  State<VenueListScreen> createState() => _VenueListScreenState();
}

class _VenueListScreenState extends State<VenueListScreen> {
  // Filter state
  String filterRadius = '3 km';
  String filterType = 'Book';
  DateTime? singleDate;
  DateTimeRange? dateRange;
  bool isRange = false;
  List<String> selectedSports = [];
  final List<String> sportsList = [
    'Football', 'Cricket', 'Badminton', 'Tennis', 'Basketball', 'Volleyball', 'Table Tennis', 'Hockey', 'Other'
  ];
  final List<String> radiusOptions = ['3 km', '5 km', '10 km', '20 km', 'Within City'];

  String search = '';
  String radius = '5 km';
  bool loading = true;
  List<Map<String, dynamic>> venues = [];

  void _openFilterModal() async {
    final result = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return AnimatedPadding(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: VenueFilterModal(
            initialRadius: filterRadius,
            initialType: filterType,
            initialSingleDate: singleDate,
            initialDateRange: dateRange,
            initialIsRange: isRange,
            initialSports: List<String>.from(selectedSports),
            sportsList: sportsList,
            radiusOptions: radiusOptions,
          ),
        );
      },
    );
    if (result != null) {
      setState(() {
        filterRadius = result['radius'] ?? '3 km';
        filterType = result['type'] ?? 'Book';
        singleDate = result['singleDate'];
        dateRange = result['dateRange'];
        isRange = result['isRange'] ?? false;
        selectedSports = List<String>.from(result['sports'] ?? []);
      });
    }
  }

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
                  color: Colors.white.withAlpha((0.7 * 255).toInt()),
                  padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16, top: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withAlpha((0.8 * 255).toInt()),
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
                          color: Colors.white.withAlpha((0.8 * 255).toInt()),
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
                          onPressed: _openFilterModal,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          // Modal is now handled by showModalBottomSheet
        ],
      ),
    );
  }
}

class VenueFilterModal extends StatefulWidget {
  final String initialRadius;
  final String initialType;
  final DateTime? initialSingleDate;
  final DateTimeRange? initialDateRange;
  final bool initialIsRange;
  final List<String> initialSports;
  final List<String> sportsList;
  final List<String> radiusOptions;
  const VenueFilterModal({
    super.key,
    required this.initialRadius,
    required this.initialType,
    required this.initialSingleDate,
    required this.initialDateRange,
    required this.initialIsRange,
    required this.initialSports,
    required this.sportsList,
    required this.radiusOptions,
  });

  @override
  State<VenueFilterModal> createState() => _VenueFilterModalState();
}

class _VenueFilterModalState extends State<VenueFilterModal> {
  late String filterRadius;
  late String filterType;
  DateTime? singleDate;
  DateTimeRange? dateRange;
  late bool isRange;
  late List<String> selectedSports;

  @override
  void initState() {
    super.initState();
    filterRadius = widget.initialRadius;
    filterType = widget.initialType;
    singleDate = widget.initialSingleDate;
    dateRange = widget.initialDateRange;
    isRange = widget.initialIsRange;
    selectedSports = List<String>.from(widget.initialSports);
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final lastDate = today.add(const Duration(days: 15));
    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
          child: ListView(
            controller: scrollController,
            children: [
              const Center(child: Text('Filters', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
              const SizedBox(height: 18),
              const Text('Radius'),
              DropdownButton<String>(
                value: filterRadius,
                isExpanded: true,
                items: widget.radiusOptions.map((r) => DropdownMenuItem(value: r, child: Text(r))).toList(),
                onChanged: (val) => setState(() => filterRadius = val ?? '3 km'),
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
              const SizedBox(height: 12),
              const Text('Date'),
              Row(
                children: [
                  ChoiceChip(
                    label: const Text('Within Range'),
                    selected: isRange,
                    onSelected: (v) => setState(() { isRange = true; singleDate = null; }),
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: const Text('Select Day'),
                    selected: !isRange,
                    onSelected: (v) => setState(() { isRange = false; dateRange = null; }),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (isRange)
                ListTile(
                  title: Text(dateRange == null
                      ? 'Select start and end date'
                      : '${dateRange!.start.toLocal().toString().split(' ')[0]} - ${dateRange!.end.toLocal().toString().split(' ')[0]}'),
                  trailing: const Icon(Icons.calendar_today),
                  onTap: () async {
                    final picked = await showDateRangePicker(
                      context: context,
                      firstDate: today,
                      lastDate: lastDate,
                      initialDateRange: dateRange,
                    );
                    if (picked != null) {
                      setState(() => dateRange = picked);
                    }
                  },
                )
              else
                ListTile(
                  title: Text(singleDate == null
                      ? 'Select a day'
                      : singleDate!.toLocal().toString().split(' ')[0]),
                  trailing: const Icon(Icons.calendar_today),
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: singleDate ?? today,
                      firstDate: today,
                      lastDate: lastDate,
                    );
                    if (picked != null) {
                      setState(() => singleDate = picked);
                    }
                  },
                ),
              const SizedBox(height: 12),
              const Text('Sports'),
              Wrap(
                spacing: 8,
                children: widget.sportsList.map((sport) => FilterChip(
                  label: Text(sport),
                  selected: selectedSports.contains(sport),
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        selectedSports.add(sport);
                      } else {
                        selectedSports.remove(sport);
                      }
                    });
                  },
                )).toList(),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF047857),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop({
                          'radius': filterRadius,
                          'type': filterType,
                          'singleDate': singleDate,
                          'dateRange': dateRange,
                          'isRange': isRange,
                          'sports': selectedSports,
                        });
                      },
                      child: const Text('Confirm Choice', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        side: const BorderSide(color: Color(0xFF047857)),
                      ),
                      onPressed: () {
                        setState(() {
                          filterRadius = '3 km';
                          filterType = 'Book';
                          singleDate = null;
                          dateRange = null;
                          isRange = false;
                          selectedSports.clear();
                        });
                      },
                      child: const Text('Clear Filters', style: TextStyle(color: Color(0xFF047857), fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
// All logic is now inside _VenueListScreenState. No code should be outside the class here.
}