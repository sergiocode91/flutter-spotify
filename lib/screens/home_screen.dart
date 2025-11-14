import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:flutter_init/widgets/custom_app_bar.dart';
import 'package:flutter_init/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter_init/views/home_view.dart';
import 'package:flutter_init/views/search_view.dart';
import 'package:flutter_init/views/favorite_view.dart';
import 'package:flutter_init/views/profile_view.dart';
import 'package:flutter_init/screens/notification_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomeView(),
    SearchView(),
    FavoriteView(),
    ProfileView(),
  ];

  void _goToTab(int index) => setState(() => _currentIndex = index);

  @override
  Widget build(BuildContext context) {
    String title;
    bool showBack = false;
    IconData? actionIcon;
    VoidCallback? onActionTap;

    switch (_currentIndex) {
      case 0:
        title = 'Home';
        actionIcon = LucideIcons.bell; 
        onActionTap = () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const NotificationScreen(),
            ),
          );
        };
        break;
      case 1:
        title = 'Buscar';
        actionIcon = null;
        onActionTap = () {};
        break;
      case 2:
        title = 'Favoritos';
        actionIcon = null;
        break;
      case 3:
        title = 'Perfil';
        showBack = false;
        actionIcon = null;
        onActionTap = () {};
        break;
      default:
        title = 'App';
    }

    return Scaffold(
      appBar: CustomAppBar(
        title: title,
        showBack: showBack,
        onBackTap: () => _goToTab(0),
        actionIcon: actionIcon,
        onActionTap: onActionTap,
      ),
      backgroundColor: const Color(0xFFF8FAFC),
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
