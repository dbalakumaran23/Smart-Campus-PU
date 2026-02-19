import 'package:flutter/material.dart';

class FoodOrderingPage extends StatelessWidget {
  const FoodOrderingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Food Court'),
          bottom: const TabBar(tabs: [Tab(text: 'Vendors'), Tab(text: 'My Orders')]),
        ),
        body: TabBarView(
          children: [
            _buildVendorList(context), // Pass context to navigate
            _buildOrderHistory(),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          child: const Icon(Icons.shopping_cart),
        ),
      ),
    );
  }

  Widget _buildVendorList(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildVendorCard(context, 'Campus Cafe', 'Coffee, Snacks', '4.5', 'Open'),
        _buildVendorCard(context, 'Spicy Bites', 'Indian, Chinese', '4.2', 'Open'),
        _buildVendorCard(context, 'Juice Junction', 'Fresh Juices', '4.8', 'Closed'),
      ],
    );
  }

  Widget _buildVendorCard(BuildContext context, String name, String cuisines, String rating, String status) {
    final isOpen = status == 'Open';
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: isOpen ? () => _showMenuBottomSheet(context, name) : null,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Container(height: 120, color: Colors.grey[300], child: const Center(child: Icon(Icons.restaurant, size: 50, color: Colors.grey))),
             Padding(
               padding: const EdgeInsets.all(12.0),
               child: Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   Column(
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                       Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                       Text(cuisines, style: const TextStyle(color: Colors.grey)),
                     ],
                   ),
                   Column(
                     crossAxisAlignment: CrossAxisAlignment.end,
                     children: [
                       Container(
                         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                         decoration: BoxDecoration(color: isOpen ? Colors.green : Colors.red, borderRadius: BorderRadius.circular(4)),
                         child: Text(status, style: const TextStyle(color: Colors.white, fontSize: 12)),
                       ),
                       const SizedBox(height: 4),
                       Row(children: [const Icon(Icons.star, size: 16, color: Colors.amber), Text(rating)]),
                     ],
                   )
                 ],
               ),
             )
          ],
        ),
      ),
    );
  }

  Widget _buildOrderHistory() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildOrderItem('#ORD-102', 'Campus Cafe', 'Preparing', Colors.orange),
        _buildOrderItem('#ORD-101', 'Spicy Bites', 'Delivered', Colors.green),
      ],
    );
  }

  Widget _buildOrderItem(String id, String vendor, String status, Color color) {
    return Card(
      child: ListTile(
        title: Text('$vendor ($id)'),
        subtitle: Text('2 Items • ₹150'),
        trailing: Chip(label: Text(status, style: const TextStyle(color: Colors.white)), backgroundColor: color),
      ),
    );
  }

  void _showMenuBottomSheet(BuildContext context, String vendorName) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        expand: false,
        builder: (context, scrollController) => ListView(
          controller: scrollController,
          padding: const EdgeInsets.all(16),
          children: [
            Text('$vendorName Menu', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Divider(),
            _buildMenuItem('Veg Burger', '₹80'),
            _buildMenuItem('Chicken Sandwich', '₹120'),
            _buildMenuItem('Cold Coffee', '₹60'),
            _buildMenuItem('French Fries', '₹50'),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Close Menu')),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(String name, String price) {
    return ListTile(
      title: Text(name),
      subtitle: Text(price),
      trailing: ElevatedButton(onPressed: () {}, child: const Text('Add')),
    );
  }
}
