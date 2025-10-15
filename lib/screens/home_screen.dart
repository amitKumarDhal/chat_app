import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AuthService authService = AuthService();
  int _selectedIndex = 0;
  int _chipIndex = 0;

  final Color kPrimaryGreen = const Color(0xFF00A884);
  final Color darkBg = const Color(0xFF121B22);
  final Color cardBg = const Color(0xFF1F2C34);

  final List<String> bottomTabs = ['Chats', 'Updates', 'Communities', 'Calls'];
  final List<String> filterChips = [
    "All",
    "Unread",
    "Favorites",
    "Groups",
    "Friends",
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  void _logout(BuildContext context) async {
    await authService.logout();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => LoginScreen()),
    );
  }

  void _chipTapped(int index) {
    setState(() => _chipIndex = index);
    // You can also filter your chat list according to chip here
  }

  void _chatTapped(int index) {
    // Example action for tapping a chat
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Tapped Contact ${index + 1}')));
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        // Chats
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: TextField(
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Ask Meta AI or Search',
                  hintStyle: const TextStyle(color: Colors.white60),
                  prefixIcon: const Icon(Icons.search, color: Colors.white70),
                  filled: true,
                  fillColor: cardBg,
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: Row(
                children: List.generate(
                  filterChips.length,
                  (i) => GestureDetector(
                    onTap: () => _chipTapped(i),
                    child: _buildChip(filterChips[i], i == _chipIndex),
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: 8,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => _chatTapped(index),
                    child: ListTile(
                      leading: CircleAvatar(
                        radius: 25,
                        backgroundColor: Colors.grey[700],
                        backgroundImage: AssetImage(
                          'assets/images/user${(index % 3) + 1}.png',
                        ),
                      ),
                      title: Text(
                        'Contact ${index + 1}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: const Text(
                        'Hey there! I am using WhatsApp',
                        style: TextStyle(color: Colors.white60),
                      ),
                      trailing: Text(
                        'Yesterday',
                        style: const TextStyle(
                          color: Colors.white38,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      case 1:
        // Updates Tab
        return Center(
          child: Text(
            'Updates Tab',
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        );
      case 2:
        // Communities Tab
        return Center(
          child: Text(
            'Communities Tab',
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        );
      case 3:
        // Calls Tab
        return Center(
          child: Text(
            'Calls Tab',
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        );
      default:
        return Container();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkBg,
      appBar: AppBar(
        backgroundColor: darkBg,
        elevation: 0,
        title: const Text(
          'WhatsApp',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code_scanner, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.camera_alt_outlined, color: Colors.white),
            onPressed: () {},
          ),
          PopupMenuButton<String>(
            iconColor: Colors.white,
            onSelected: (value) {
              if (value == 'Logout') _logout(context);
            },
            itemBuilder: (BuildContext context) {
              return [
                const PopupMenuItem(
                  value: 'New group',
                  child: Text('New group'),
                ),
                const PopupMenuItem(value: 'Settings', child: Text('Settings')),
                const PopupMenuItem(value: 'Logout', child: Text('Logout')),
              ];
            },
          ),
        ],
      ),
      body: _buildBody(),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: cardBg,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: kPrimaryGreen,
        unselectedItemColor: Colors.white70,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chats'),
          BottomNavigationBarItem(
            icon: Icon(Icons.circle_outlined),
            label: 'Updates',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.groups_outlined),
            label: 'Communities',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.call), label: 'Calls'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: kPrimaryGreen,
        onPressed: () {},
        child: const Icon(Icons.message, color: Colors.white),
      ),
    );
  }

  Widget _buildChip(String label, bool selected) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? kPrimaryGreen.withOpacity(0.2) : cardBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? kPrimaryGreen : Colors.white30),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? kPrimaryGreen : Colors.white70,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
