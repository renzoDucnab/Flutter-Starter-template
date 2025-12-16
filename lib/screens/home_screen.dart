import 'package:flutter/material.dart';
// import 'package:my_app/utils/responsive_helper.dart';
import 'package:my_app/widgets/bottom_navbar.dart';
import 'package:my_app/widgets/more_icon_menu.dart';

import 'package:my_app/screens/login_screen.dart';
import 'package:my_app/screens/service_screen.dart';
import 'package:my_app/screens/setting_screen.dart';
import 'package:my_app/screens/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  String getTitle(int index) {
    switch (index) {
      case 0:
        return "Home";
      case 1:
        return "Service";
      case 2:
        return "Settings";
      case 3:
        return "Profile";
      default:
        return "Home";
    }
  }

  Widget getBodyContainer(int index) {
    switch (index) {
      case 0:
        return const HomeScreenContent(); // Your Home screen content here
      case 1:
        return const ServiceScreen(); // Your Service screen content here
      case 2:
        return const SettingScreen(); // Your Settings screen content here
      case 3:
        return const ProfileScreen(); // Your Profile screen content here
      default:
        return const HomeScreenContent(); // Default screen content (Home)
    }
  }

  @override
  Widget build(BuildContext context) {
    //final bool isLargeScreen = ResponsiveHelper.isLargeScreen(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: _selectedIndex == 3 ? Color(0xff0043ba) : Colors.black,
        elevation: 0,
        automaticallyImplyLeading: false, // No menu icon
        title: Padding(
          padding: EdgeInsets.symmetric(horizontal: 3.0),
          child: Text(
            getTitle(_selectedIndex),
            style: TextStyle(
              color: const Color.fromARGB(255, 255, 255, 255),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 3.0),
            child: MoreIcon(
              onSelected: (Menu selected) {
                switch (selected) {
                  case Menu.account:
                    // Handle account option
                    break;
                  case Menu.settings:
                    // Handle settings option
                    break;
                  case Menu.signOut:
                    // Navigate to login screen on sign out
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                    break;
                }
              },
            ),
          ),
        ],
      ),
      body: getBodyContainer(_selectedIndex),
      bottomNavigationBar: BottomNavBar(
        selectedIndex: _selectedIndex,
        onItemSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}

class HomeScreenContent extends StatelessWidget {
  const HomeScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text("Home Screen Content"));
  }
}
