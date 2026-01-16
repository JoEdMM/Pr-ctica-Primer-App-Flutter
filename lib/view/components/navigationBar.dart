import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class NavBar extends StatefulWidget {
  const NavBar({
    super.key,
    
  });

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    
    return NavigationBar(
      selectedIndex: index,
      onDestinationSelected: (int newIndex) {
        setState(() {
          index = newIndex;
        });
      },
      backgroundColor: Colors.teal,
      destinations: [
        NavigationDestination(
          icon: Icon(Icons.home, color: Colors.white),
          label: "Inici1so",
          selectedIcon: Icon(Icons.home),
        ),
        NavigationDestination(
          icon: Icon(Icons.circle, color: Colors.transparent),
          label: '',
          enabled: false,
        ),
        NavigationDestination(
          icon: Icon(Icons.settings, color: Colors.white),
          label: 'Ajustes',
        ),
      ],
    );
  }
}