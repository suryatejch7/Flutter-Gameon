import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class QuickBookScreen extends StatefulWidget {
	const QuickBookScreen({super.key});

	@override
	State<QuickBookScreen> createState() => _QuickBookScreenState();
}

class _QuickBookScreenState extends State<QuickBookScreen> {
	final List<String> venues = ['Mahindra Court', 'Venue B', 'Venue C'];
	final List<String> courts = ['Court 1', 'Court 2', 'Court 3'];
	final List<String> times = ['7:00 AM', '8:00 AM', '9:00 AM', '10:00 AM'];
	final List<String> durations = ['30 min', '1 hr', '1.5 hr'];
	final List<String> skillLevels = ['Beginner', 'Intermediate', 'Advanced'];
	final List<String> playersRequired = ['2', '4', '6', '8'];

	String? venue;
	String? court;
	DateTime date = DateTime.now();
	String? time;
	String? duration;
	String? bookingType;
	String? skillLevel;
	String? players;

	bool get isFormValid =>
			venue != null &&
			court != null &&
			time != null &&
			duration != null &&
			bookingType != null &&
			(bookingType == 'Private Game' || (skillLevel != null && players != null));

	@override
	Widget build(BuildContext context) {
		final topPadding = MediaQuery.of(context).padding.top;
		return Scaffold(
			backgroundColor: Colors.white,
			body: Stack(
				children: [
					ListView(
						padding: const EdgeInsets.only(bottom: 120),
						children: [
							Container(
								color: const Color(0xFF047857),
								padding: EdgeInsets.fromLTRB(20, topPadding + 20, 20, 30),
								child: Row(
									children: [
										IconButton(
											icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
											onPressed: () => Navigator.of(context).pop(),
										),
										const SizedBox(width: 12),
										Column(
											crossAxisAlignment: CrossAxisAlignment.start,
											children: const [
												Text('Book a Court', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
												Text('Schedule your next game', style: TextStyle(color: Colors.white, fontSize: 14)),
											],
										),
									],
								),
							),
							Padding(
								padding: const EdgeInsets.all(20),
								child: Column(
									children: [
										// Venue Selection
										_card(
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													const Text('Select Venue', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
													DropdownButton<String>(
														value: venue,
														isExpanded: true,
														hint: const Text('Choose a venue...'),
														items: venues.map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
														onChanged: (v) => setState(() => venue = v),
													),
												],
											),
										),
										// Court Selection
										if (venue != null)
											_card(
												child: Column(
													crossAxisAlignment: CrossAxisAlignment.start,
													children: [
														const Text('Select Court', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
														DropdownButton<String>(
															value: court,
															isExpanded: true,
															hint: const Text('Choose a court...'),
															items: courts.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
															onChanged: (c) => setState(() => court = c),
														),
													],
												),
											),
										// Date & Time
										if (court != null)
											_card(
												child: Column(
													crossAxisAlignment: CrossAxisAlignment.start,
													children: [
														const Text('Date & Time', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
														const SizedBox(height: 8),
														GestureDetector(
															onTap: () async {
																final picked = await showDatePicker(
																	context: context,
																	initialDate: date,
																	firstDate: DateTime(2020),
																	lastDate: DateTime(2100),
																);
																if (picked != null) setState(() => date = picked);
															},
															child: Container(
																decoration: BoxDecoration(
																	color: Colors.white,
																	borderRadius: BorderRadius.circular(8),
																	border: Border.all(color: const Color(0xFFD1D5DB)),
																),
																padding: const EdgeInsets.all(12),
																child: Text(DateFormat('EEE, MMM d, yyyy').format(date), style: const TextStyle(color: Color(0xFF111111))),
															),
														),
														const SizedBox(height: 10),
														Row(
															children: [
																Expanded(
																	child: DropdownButton<String>(
																		value: time,
																		isExpanded: true,
																		hint: const Text('Select Time'),
																		items: times.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
																		onChanged: (t) => setState(() => time = t),
																	),
																),
																const SizedBox(width: 10),
																Expanded(
																	child: DropdownButton<String>(
																		value: duration,
																		isExpanded: true,
																		hint: const Text('Select Duration'),
																		items: durations.map((d) => DropdownMenuItem(value: d, child: Text(d))).toList(),
																		onChanged: (d) => setState(() => duration = d),
																	),
																),
															],
														),
													],
												),
											),
										// Booking Details
										if (court != null)
											_card(
												child: Column(
													crossAxisAlignment: CrossAxisAlignment.start,
													children: [
														const Text('Booking Type', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
														const SizedBox(height: 10),
														Row(
															children: [
																_chip('Open Game', bookingType == 'Open Game', () => setState(() => bookingType = 'Open Game')),
																const SizedBox(width: 10),
																_chip('Private Game', bookingType == 'Private Game', () => setState(() => bookingType = 'Private Game')),
															],
														),
														if (bookingType == 'Open Game')
															Row(
																children: [
																	Expanded(
																		child: DropdownButton<String>(
																			value: skillLevel,
																			isExpanded: true,
																			hint: const Text('Choose skill level'),
																			items: skillLevels.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
																			onChanged: (s) => setState(() => skillLevel = s),
																		),
																	),
																	const SizedBox(width: 10),
																	Expanded(
																		child: DropdownButton<String>(
																			value: players,
																			isExpanded: true,
																			hint: const Text('Select a number'),
																			items: playersRequired.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
																			onChanged: (p) => setState(() => players = p),
																		),
																	),
																],
															),
													],
												),
											),
										// Booking Summary
										if (isFormValid)
											_card(
												color: Colors.white,
												border: Border.all(color: const Color(0xFFD1FAE5)),
												child: Column(
													crossAxisAlignment: CrossAxisAlignment.start,
													children: [
														const Text('Booking Summary', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF047857))),
														const SizedBox(height: 8),
														Text('Venue: $venue'),
														Text('Court: $court'),
														Text('Date: ${DateFormat('EEE, MMM d, yyyy').format(date)}'),
														Text('Time: $time'),
														Text('Duration: $duration'),
														Text('Booking Type: $bookingType'),
														if (bookingType == 'Open Game') ...[
															Text('Skill Level: $skillLevel'),
															Text('Players Required: $players'),
														],
													],
												),
											),
									],
								),
							),
						],
					),
					// Footer
					Positioned(
						left: 0,
						right: 0,
						bottom: 0,
						child: Container(
							color: Colors.white,
							padding: const EdgeInsets.all(20),
							child: ElevatedButton(
								style: ElevatedButton.styleFrom(
									backgroundColor: isFormValid ? const Color(0xFF007926) : const Color(0xFFD1FAE5),
									shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
									padding: const EdgeInsets.symmetric(vertical: 16),
								),
								onPressed: isFormValid ? () {} : null,
								child: const Text('Confirm Booking', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
							),
						),
					),
				],
			),
		);
	}

	Widget _card({required Widget child, Color? color, BoxBorder? border}) {
		return Container(
			decoration: BoxDecoration(
				color: color ?? const Color(0xFFF3F4F6),
				borderRadius: BorderRadius.circular(16),
				border: border,
				boxShadow: [
					BoxShadow(
						color: Colors.black.withOpacity(0.04),
						blurRadius: 4,
						offset: const Offset(0, 1),
					),
				],
			),
			padding: const EdgeInsets.all(16),
			margin: const EdgeInsets.only(bottom: 18),
			child: child,
		);
	}

	Widget _chip(String label, bool selected, VoidCallback onTap) {
		return GestureDetector(
			onTap: onTap,
			child: Container(
				decoration: BoxDecoration(
					color: selected ? const Color(0xFFD1FAE5) : Colors.white,
					borderRadius: BorderRadius.circular(20),
					border: Border.all(color: selected ? const Color(0xFF047857) : const Color(0xFFD1D5DB)),
				),
				padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 18),
				child: Text(label, style: TextStyle(color: selected ? const Color(0xFF047857) : const Color(0xFF111111))),
			),
		);
	}
}
