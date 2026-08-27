import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../theme/app_colors.dart';
import '../../core/widgets/responsive_builder.dart';
import '../../features/auth/domain/user_model.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/profile/presentation/screens/user_profile_screen.dart';
import '../../features/routines/presentation/screens/routines_list_screen.dart';
import '../../features/routines/presentation/screens/classes_list_screen.dart';
import '../../features/progress/presentation/screens/progress_charts_screen.dart';
import '../../features/trainer/presentation/screens/student_list_screen.dart';
import '../../features/notifications/presentation/screens/motivation_messages_screen.dart';

class MainShellScreen extends ConsumerStatefulWidget {
  const MainShellScreen({super.key});

  @override
  ConsumerState<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends ConsumerState<MainShellScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);

    if (authState.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: AppColors.primary)),
      );
    }

    if (!authState.isAuthenticated) {
      return const LoginScreen();
    }

    final isTrainer = authState.isTrainer;

    // Student Navigation items vs Trainer Navigation items
    final studentPages = const [
      RoutinesListScreen(),
      ProgressChartsScreen(),
      ClassesListScreen(),
      MotivationMessagesScreen(),
      UserProfileScreen(),
    ];

    final trainerPages = const [
      StudentListScreen(),
      RoutinesListScreen(),
      ProgressChartsScreen(),
      MotivationMessagesScreen(),
      UserProfileScreen(),
    ];

    final pages = isTrainer ? trainerPages : studentPages;

    final studentNavItems = const [
      NavigationDestination(icon: Icon(Icons.fitness_center_outlined), selectedIcon: Icon(Icons.fitness_center, color: AppColors.primary), label: 'Rutinas'),
      NavigationDestination(icon: Icon(Icons.show_chart_outlined), selectedIcon: Icon(Icons.show_chart, color: AppColors.primary), label: 'Progreso'),
      NavigationDestination(icon: Icon(Icons.directions_bike_outlined), selectedIcon: Icon(Icons.directions_bike, color: AppColors.primary), label: 'Clases'),
      NavigationDestination(icon: Icon(Icons.local_fire_department_outlined), selectedIcon: Icon(Icons.local_fire_department, color: AppColors.accent), label: 'Motivación'),
      NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person, color: AppColors.primary), label: 'Perfil'),
    ];

    final trainerNavItems = const [
      NavigationDestination(icon: Icon(Icons.people_outline), selectedIcon: Icon(Icons.people, color: AppColors.accent), label: 'Alumnos'),
      NavigationDestination(icon: Icon(Icons.fitness_center_outlined), selectedIcon: Icon(Icons.fitness_center, color: AppColors.accent), label: 'Rutinas'),
      NavigationDestination(icon: Icon(Icons.show_chart_outlined), selectedIcon: Icon(Icons.show_chart, color: AppColors.accent), label: 'Monitoreo'),
      NavigationDestination(icon: Icon(Icons.send_outlined), selectedIcon: Icon(Icons.send, color: AppColors.accent), label: 'Mensajes'),
      NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person, color: AppColors.accent), label: 'Perfil'),
    ];

    final navItems = isTrainer ? trainerNavItems : studentNavItems;

    return ResponsiveBuilder(
      mobile: Scaffold(
        body: IndexedStack(
          index: _currentIndex < pages.length ? _currentIndex : 0,
          children: pages,
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _currentIndex < navItems.length ? _currentIndex : 0,
          onDestinationSelected: (idx) => setState(() => _currentIndex = idx),
          backgroundColor: AppColors.surface,
          indicatorColor: (isTrainer ? AppColors.accent : AppColors.primary).withOpacity(0.2),
          destinations: navItems,
        ),
      ),
      desktop: Scaffold(
        body: Row(
          children: [
            // Side Navigation Rail for Desktop / Tablet
            NavigationRail(
              selectedIndex: _currentIndex < navItems.length ? _currentIndex : 0,
              onDestinationSelected: (idx) => setState(() => _currentIndex = idx),
              labelType: NavigationRailLabelType.all,
              backgroundColor: AppColors.surface,
              indicatorColor: (isTrainer ? AppColors.accent : AppColors.primary).withOpacity(0.2),
              leading: Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.fitness_center, color: isTrainer ? AppColors.accent : AppColors.primary, size: 28),
                    const SizedBox(width: 8),
                    Text(
                      'NEOFIT',
                      style: AppTypography.titleLarge.copyWith(
                        color: isTrainer ? AppColors.accent : AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              destinations: navItems
                  .map(
                    (item) => NavigationRailDestination(
                      icon: item.icon,
                      selectedIcon: item.selectedIcon,
                      label: Text(item.label),
                    ),
                  )
                  .toList(),
            ),
            const VerticalDivider(thickness: 1, width: 1, color: AppColors.glassBorder),
            Expanded(
              child: IndexedStack(
                index: _currentIndex < pages.length ? _currentIndex : 0,
                children: pages,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
