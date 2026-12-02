import 'package:material_ui/material_ui.dart';
import '../theme.dart';
import 'dailies_screen.dart';
import 'goal_screen.dart';
import 'home_screen.dart';
import 'wishes_screen.dart';

/// Holds the bottom navigation bar and the four main pages.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        // IndexedStack keeps each page's state when switching tabs.
        child: IndexedStack(
          index: _index,
          children: const [
            HomeScreen(),
            WishesScreen(),
            GoalScreen(),
            DailiesScreen(),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: AppColors.card,
        indicatorColor: AppColors.primary,
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(
              icon: Icon(Icons.auto_awesome), label: 'Wishes'),
          NavigationDestination(icon: Icon(Icons.flag), label: 'Goal'),
          NavigationDestination(
              icon: Icon(Icons.check_circle), label: 'Dailies'),
        ],
      ),
    );
  }
}
