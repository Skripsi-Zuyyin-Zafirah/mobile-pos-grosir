import 'package:flutter/material.dart';
import '../../features/catalog/screens/catalog_screen.dart';
import '../../features/orders/screens/digital_order_screen.dart';
import '../../features/dashboard/screens/queue_dashboard_screen.dart';
import '../../features/inventory/screens/product_management_screen.dart';
import '../../features/reports/screens/reports_screen.dart';
import '../theme/app_colors.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 2; // Default to Queue Dashboard

  final List<Widget> _pages = [
    const CatalogScreen(),
    const DigitalOrderScreen(),
    const QueueDashboardScreen(),
    const ProductManagementScreen(),
    const ReportsScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: AppColors.onSurface.withOpacity(0.06),
              blurRadius: 24,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          child: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            type: BottomNavigationBarType.fixed,
            backgroundColor: AppColors.surfaceContainerLowest,
            selectedItemColor: AppColors.primary,
            unselectedItemColor: AppColors.outline,
            selectedLabelStyle: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
            unselectedLabelStyle: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.5,
            ),
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.grid_view),
                label: 'KATALOG',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_bag_outlined),
                label: 'PESANAN',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.table_rows_outlined),
                activeIcon: Icon(Icons.table_rows),
                label: 'ANTREAN',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.inventory_2_outlined),
                label: 'INVENTARIS',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.analytics_outlined),
                label: 'LAPORAN',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
