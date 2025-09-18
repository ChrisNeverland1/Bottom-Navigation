import 'package:flutter/material.dart';
import 'package:my_app/pages/projects_page.dart';
import 'pages/about_page.dart';
import 'pages/contact_page.dart';
import 'pages/gallery_page.dart';
import 'pages/home_page.dart';
import 'pages/projects_page.dart';



class MainNavigationPage extends StatefulWidget {
  @override
  _MainNavigationPageState createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State {
  int _selectedIndex = 2;
  PageController _pageController = PageController(initialPage: 2);

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: PageView(
        controller: _pageController,
        children: [
          AboutPage(),//0
          ProjectsPage(),//1
          HomePage(),//2
          GalleryPage(),//3
          ContactPage(),//4
        ],
        onPageChanged: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onTabTapped,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.white,
        elevation: 8.0,
        backgroundColor: Colors.black87,



        items: [
          BottomNavigationBarItem(icon: Icon(Icons.person_outlined), label: 'About Me'),
          BottomNavigationBarItem(icon: Icon(Icons.work_outlined), label: 'Projects'),
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.photo_library_outlined), label: 'Gallery'),
          BottomNavigationBarItem(icon: Icon(Icons.contact_phone_outlined), label: 'Contact'),
        ],
      ),
    );
  }
  void _onTabTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }


  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

}