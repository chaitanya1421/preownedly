// import 'package:flutter/material.dart';
// import 'home_screen.dart';

// class MainScreen extends StatefulWidget {
//   const MainScreen({super.key});

//   @override
//   State<MainScreen> createState() => _MainScreenState();
// }

// class _MainScreenState extends State<MainScreen> {
//   int _selectedIndex = 0;

//   final List<Widget> _pages = const [
//     HomeScreen(),
//     Center(child: Text('Buy Screen')),
//     Center(child: Text('Sell Screen')),
//     Center(child: Text('Chat Screen')),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _pages[_selectedIndex],
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _selectedIndex,
//         onTap: (i) => setState(() => _selectedIndex = i),
//         type: BottomNavigationBarType.fixed,
//         selectedItemColor: Colors.redAccent,
//         unselectedItemColor: Colors.grey,
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.directions_car),
//             label: 'Buy',
//           ),
//           BottomNavigationBarItem(icon: Icon(Icons.sell), label: 'Sell'),
//           BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'home_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    Center(child: Text('Buy Screen')),
    Center(child: Text('Sell Screen')),
    Center(child: Text('Chat Screen')),
  ];

  final List<Map<String, dynamic>> _navItems = [
    {'icon': LucideIcons.home, 'label': 'Home'},
    {'icon': LucideIcons.shoppingBag, 'label': 'Buy'},
    {'icon': LucideIcons.plusCircle, 'label': 'Sell'},
    {'icon': LucideIcons.messageCircle, 'label': 'Chat'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // So the bar floats with shadow
      body: _pages[_selectedIndex],
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(40),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(_navItems.length, (index) {
              final item = _navItems[index];
              final bool isSelected = _selectedIndex == index;

              return GestureDetector(
                onTap: () => setState(() => _selectedIndex = index),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      item['icon'],
                      color: isSelected
                          ? Colors.redAccent
                          : Colors.grey.shade600,
                      size: 26,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item['label'],
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.w400,
                        color: isSelected
                            ? Colors.redAccent
                            : Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
