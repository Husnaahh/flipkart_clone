import 'package:flutter/material.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'My Cart',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          backgroundColor: Colors.blue,
          bottom: const TabBar(
            indicatorColor: Colors.white,
            indicatorWeight: 3,
            tabs: [
              Tab(text: 'Orders'),
              Tab(text: 'Cancelled'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            OrdersTab(),
            CancelledTab(),
          ],
        ),
      ),
    );
  }
}

class OrdersTab extends StatelessWidget {
  const OrdersTab({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> orders = [
      {
        'name': 'iPhone 15 Pro',
        'image': 'assets/images/iPhone 15 Pro.jpg',
        'price': '₹1,49,900',
        'status': 'Delivered',
      },
      {
        'name': 'Dairy Milk Silk Chocolate',
        'image': 'assets/images/Dairymilk.jpg',
        'price': '₹160',
        'status': 'On the Way',
      },
    ];

    return ListView.builder(
      itemCount: orders.length,
      padding: const EdgeInsets.all(12),
      itemBuilder: (context, index) {
        final item = orders[index];
        return Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 3,
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            leading: Image.asset(item['image'], height: 50, width: 50, fit: BoxFit.contain),
            title: Text(
              item['name'],
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(item['price']),
            trailing: Text(
              item['status'],
              style: TextStyle(
                color: item['status'] == 'Delivered' ? Colors.green : Colors.orange,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        );
      },
    );
  }
}

class CancelledTab extends StatelessWidget {
  const CancelledTab({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> cancelledOrders = [
      {
        'name': 'Boat Headphones',
        'image': 'assets/images/earphone.jpg',
        'price': '₹1,299',
        'reason': 'Order Cancelled by You',
      },
    ];

    return cancelledOrders.isEmpty
        ? const Center(
      child: Text(
        'No cancelled orders',
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
    )
        : ListView.builder(
      itemCount: cancelledOrders.length,
      padding: const EdgeInsets.all(12),
      itemBuilder: (context, index) {
        final item = cancelledOrders[index];
        return Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 3,
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            leading: Image.asset(item['image'], height: 50, width: 50, fit: BoxFit.contain),
            title: Text(
              item['name'],
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(item['price']),
            trailing: const Icon(Icons.cancel, color: Colors.red),
          ),
        );
      },
    );
  }
}
