import 'package:flutter/material.dart';
import '../../../../core/theme/clay_theme.dart';

class VendorDashboardPage extends StatelessWidget {
  const VendorDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppClayTheme.baseColor,
        appBar: AppBar(
          title: const Text('Vendor Dashboard'),
          backgroundColor: AppClayTheme.baseColor,
          bottom: const TabBar(
            labelColor: AppClayTheme.primaryColor,
            unselectedLabelColor: Colors.grey,
            indicatorColor: AppClayTheme.primaryColor,
            tabs: [Tab(text: 'Orders'), Tab(text: 'Menu')]
          ),
        ),
        body: TabBarView(
          children: [
            _buildOrdersTab(),
            _buildMenuTab(),
          ],
        ),
      ),
    );
  }

  Widget _buildOrdersTab() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildOrderCard('#108', 'Veg Burger x2, Coke x1', 'Preparing', Colors.orange),
        _buildOrderCard('#109', 'Chicken Wrap x1', 'New', Colors.blue),
        _buildOrderCard('#110', 'French Fries x3', 'Ready', Colors.green),
      ],
    );
  }

  Widget _buildOrderCard(String id, String items, String status, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: ClayCard(
        borderRadius: 20,
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          title: Text('Order $id', style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Text(items),
          ),
          trailing: ClayContainer(
            borderRadius: 20,
            depth: 10,
            color: color,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Text(status, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
          onTap: () {
            // Open detail to accept/reject
          },
        ),
      ),
    );
  }

  Widget _buildMenuTab() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildMenuItem('Veg Burger', '₹80', true),
        const SizedBox(height: 20),
        _buildMenuItem('Chicken Sandwich', '₹120', true),
        const SizedBox(height: 20),
        _buildMenuItem('Fresh Juice - Mango', '₹60', false),
      ],
    );
  }
  
  Widget _buildMenuItem(String name, String price, bool isAvailable) {
    return ClayCard(
      borderRadius: 20,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(price),
        trailing: ClayContainer(
          height: 30,
          width: 50,
          borderRadius: 15,
          depth: isAvailable ? -10 : 10, // Emboss if active (toggle style)
          color: AppClayTheme.baseColor,
          child: Switch(
            value: isAvailable, 
            onChanged: (v) {},
            activeColor: AppClayTheme.primaryColor,
            trackColor: MaterialStateProperty.all(Colors.transparent),
            thumbColor: MaterialStateProperty.all(isAvailable ? AppClayTheme.primaryColor : Colors.grey),
          ),
        ),
      ),
    );
  }
}
