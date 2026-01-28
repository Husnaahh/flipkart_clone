import 'package:flutter/material.dart';

List<Widget> buildFlipkartCategories() {
  return [
    _buildCategory(Icons.recommend, 'For You', Colors.orange),
    _buildCategory(Icons.checkroom, 'Fashion', Colors.purple),
    _buildCategory(Icons.smartphone, 'Mobile', Colors.blue),
    _buildCategory(Icons.laptop, 'Electronics', Colors.green),
    _buildCategory(Icons.kitchen, 'Appliances', Colors.red),
    _buildCategory(Icons.book, 'Books', Colors.deepPurpleAccent),
    _buildCategory(Icons.face, 'Beauty', Colors.pink),
    _buildCategory(Icons.home, 'Home', Colors.brown),
    _buildCategory(Icons.toys, 'Toys', Colors.cyan),
    _buildCategory(Icons.headphones, 'Earphones', Colors.blueGrey),
    _buildCategory(Icons.directions_car, 'Automotive', Colors.grey),
    _buildCategory(Icons.grass, 'Garden', Colors.greenAccent),
    _buildCategory(Icons.construction, 'Tools', Colors.deepOrangeAccent),
    _buildCategory(Icons.child_friendly, 'Baby Products', Colors.cyanAccent),
    _buildCategory(Icons.music_note, 'Music', Colors.black45),
    _buildCategory(Icons.sports_esports, 'Gaming', Colors.indigoAccent),
    _buildCategory(Icons.create, 'Stationery', Colors.amber),
    _buildCategory(Icons.diamond, 'Jewelry', Colors.amberAccent),
    _buildCategory(Icons.watch, 'Watches', Colors.brown),
    _buildCategory(Icons.luggage, 'Luggage', Colors.pinkAccent),
    _buildCategory(Icons.work, 'Office Supplies', Colors.black),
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
