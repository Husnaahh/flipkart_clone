import 'package:flutter/material.dart';

List<Widget> buildGroceryCategories() {
  return [
    _buildCategory(Icons.local_grocery_store, 'Vegetables', Colors.green),
    _buildCategory(Icons.egg, 'Dairy', Colors.orange),
    _buildCategory(Icons.restaurant, 'Snacks', Colors.red),
    _buildCategory(Icons.coffee, 'Beverages', Colors.brown),
    _buildCategory(Icons.bakery_dining, 'Bakery', Colors.amber),
    _buildCategory(Icons.eco, 'Organic', Colors.lightGreen),
    _buildCategory(Icons.cleaning_services, 'Cleaning', Colors.blue),
    _buildCategory(Icons.health_and_safety, 'Health', Colors.purple),
    _buildCategory(Icons.pets, 'Pet Care', Colors.pink),
    _buildCategory(Icons.access_alarm, 'Alarm', Colors.deepOrange),
    _buildCategory(Icons.breakfast_dining, 'Breakfast', Colors.cyan),
    _buildCategory(Icons.apple, 'Fruits', Colors.red),
    _buildCategory(Icons.spa, 'Beauty', Colors.pink),
    _buildCategory(Icons.water_drop, 'Water & Juices', Colors.lightBlueAccent),
    _buildCategory(Icons.coffee, 'Instant Mixes', Colors.brown),
    _buildCategory(Icons.sanitizer, 'Hygiene', Colors.blueGrey),
    _buildCategory(Icons.cookie, 'Biscuits', Colors.brown),
    _buildCategory(Icons.rice_bowl, 'Pulses', Colors.grey),
    _buildCategory(Icons.local_pizza, 'Frozen Food', Colors.amberAccent),
  ];
}

Widget _buildCategory(IconData icon, String label, Color color) {
  return Container(
    width: 80,
    margin: const EdgeInsets.symmetric(horizontal: 4),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 30),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    ),
  );
}
