import 'package:flutter/material.dart';

class SocialScreen extends StatefulWidget {
  const SocialScreen({super.key});

  @override
  State<SocialScreen> createState() => _SocialScreenState();
}

class _SocialScreenState extends State<SocialScreen> {
  List<String> tabList = [];
  String activeTab = 'Players';
  List<Map<String, String>> players = [];
  List<Map<String, String>> games = [];
  List<Map<String, String>> friends = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 700), () {
      setState(() {
        tabList = ['Players', 'Games', 'Friends'];
        players = [];
        games = [];
        friends = [];
        loading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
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
      body: Column(
        children: [
          Container(
            color: Color(0xFF047857),
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(24, MediaQuery.of(context).padding.top + 20, 24, 24),
            margin: const EdgeInsets.only(bottom: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Social Hub', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold,)),
                SizedBox(height: 8),
                Text('Connect with players and join games', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w400)),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Color(0xFFF3F4F6),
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
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Row(
                      children: tabList.map((tab) {
                        return Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => activeTab = tab),
                            child: Container(
                              height: 40,
                              alignment: Alignment.center,
                              child: Text(
                                tab,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: activeTab == tab ? Color(0xFF111827) : Color(0xFF6B7280),
                                  fontWeight: activeTab == tab ? FontWeight.bold : FontWeight.w500,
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
          if (activeTab == 'Players') ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Players Online', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF111827))),
                  Text('${players.length} players', style: TextStyle(fontSize: 16, color: Color(0xFF6B7280))),
                ],
              ),
            ),
            players.isEmpty
                ? _placeholderCard('No players online')
                : Column(children: players.map((player) => _placeholderCard(player['name']!)).toList()),
          ],
          if (activeTab == 'Games') ...[
            games.isEmpty
                ? _placeholderCard('No games available')
                : Column(children: games.map((game) => _placeholderCard(game['title']!)).toList()),
          ],
          if (activeTab == 'Friends') ...[
            friends.isEmpty
                ? _placeholderCard('No friends online')
                : Column(children: friends.map((friend) => _placeholderCard(friend['name']!)).toList()),
          ],
        ],
      ),
    );
  }

  Widget _placeholderCard(String text) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(color: Color(0xFF6B7280), fontSize: 16),
        textAlign: TextAlign.center,
      ),
    );
  }
}
