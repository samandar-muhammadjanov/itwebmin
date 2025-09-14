import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:itwebmin_app/presentation/screens/home_screen.dart';
import 'package:itwebmin_app/presentation/screens/services_screen.dart';
import 'package:itwebmin_app/presentation/screens/portfolio_screen.dart';
import 'package:itwebmin_app/presentation/screens/about_screen.dart';
import 'package:itwebmin_app/presentation/screens/contact_screen.dart';

class AppRouter {
  static final rootNavigatorKey = GlobalKey<NavigatorState>();

  static final router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/',
    routes: [
      // Main Shell Route for Bottom Navigation
      ShellRoute(
        builder: (context, state, child) => MainScaffold(child: child),
        routes: [
          // Home
          GoRoute(
            path: '/',
            pageBuilder: (context, state) =>
                const MaterialPage(child: HomeScreen()),
          ),

          // Services
          GoRoute(
            path: '/services',
            pageBuilder: (context, state) =>
                const MaterialPage(child: ServicesScreen()),
          ),

          // Portfolio
          GoRoute(
            path: '/portfolio',
            pageBuilder: (context, state) =>
                const MaterialPage(child: PortfolioScreen()),
          ),

          // About
          GoRoute(
            path: '/about',
            pageBuilder: (context, state) =>
                const MaterialPage(child: AboutScreen()),
          ),
        ],
      ),

      // Contact (Full Screen)
      GoRoute(
        path: '/contact',
        pageBuilder: (context, state) =>
            const MaterialPage(child: ContactScreen()),
      ),
    ],
  );
}

class MainScaffold extends StatefulWidget {
  final Widget child;

  const MainScaffold({Key? key, required this.child}) : super(key: key);

  @override
  _MainScaffoldState createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _currentIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });

    switch (index) {
      case 0:
        GoRouter.of(context).go('/');
        break;
      case 1:
        GoRouter.of(context).go('/services');
        break;
      case 2:
        GoRouter.of(context).go('/portfolio');
        break;
      case 3:
        GoRouter.of(context).go('/about');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: _buildBottomNavigationBar(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigate to contact screen
          GoRouter.of(context).push('/contact');
        },
        backgroundColor: Theme.of(context).primaryColor,
        child: const Icon(Icons.chat, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.home, 'Bosh sahifa', 0),
          _buildNavItem(Icons.computer, 'Xizmatlar', 1),
          const SizedBox(width: 48), // Space for FAB
          _buildNavItem(Icons.photo_library, 'Portfolio', 2),
          _buildNavItem(Icons.info, 'Biz haqimizda', 3),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = _currentIndex == index;
    final color = isSelected ? Theme.of(context).primaryColor : Colors.grey;

    return SizedBox(
      width: 70, // Fixed width for each navigation item
      child: TextButton(
        onPressed: () => _onItemTapped(index),
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(color: color, fontSize: 10, height: 1.2),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
