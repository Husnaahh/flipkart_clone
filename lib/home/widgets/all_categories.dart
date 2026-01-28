import 'package:flutter/material.dart';

class AllCategoriesPage extends StatelessWidget {
  const AllCategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {'icon': Icons.recommend, 'name': 'For You', 'color': Colors.orange},
      {'icon': Icons.checkroom, 'name': 'Fashion', 'color': Colors.purple},
      {'icon': Icons.smartphone, 'name': 'Mobile', 'color': Colors.blue},
      {'icon': Icons.laptop, 'name': 'Electronics', 'color': Colors.green},
      {'icon': Icons.book, 'name': 'Books', 'color': Colors.deepPurpleAccent},
      {'icon': Icons.toys, 'name': 'Toys', 'color': Colors.cyan},
      {'icon': Icons.headphones, 'name': 'Earphones', 'color': Colors.blueGrey},
      {'icon': Icons.construction, 'name': 'Tools', 'color': Colors.deepOrangeAccent},
      {'icon': Icons.music_note, 'name': 'Music', 'color': Colors.redAccent},
      {'icon': Icons.create, 'name': 'Stationery', 'color': Colors.amber},
      {'icon': Icons.diamond, 'name': 'Jewelry', 'color': Colors.amberAccent},
      {'icon': Icons.watch, 'name': 'Watches', 'color': Colors.brown},
      {'icon': Icons.work, 'name': 'Office Supplies', 'color': Colors.black54},
      {'icon': Icons.local_grocery_store, 'name': 'Vegetables', 'color': Colors.green},
      {'icon': Icons.egg, 'name': 'Dairy', 'color': Colors.orangeAccent},
      {'icon': Icons.restaurant, 'name': 'Snacks', 'color': Colors.red},
      {'icon': Icons.coffee, 'name': 'Beverages', 'color': Colors.brown},
      {'icon': Icons.eco, 'name': 'Organic', 'color': Colors.lightGreen},
      {'icon': Icons.cleaning_services, 'name': 'Cleaning', 'color': Colors.blue},
      {'icon': Icons.health_and_safety, 'name': 'Health', 'color': Colors.purple},
      {'icon': Icons.pets, 'name': 'Pet Care', 'color': Colors.pinkAccent},
    ];

    return Scaffold(
      appBar: AppBar(
        title:  Text('All Categories'),
        backgroundColor: Colors.blue,
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(12),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 1,
          mainAxisSpacing: 0,
          childAspectRatio: 0.9,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final color = category['color'] as Color;

          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 70,
                width: 70,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  category['icon'] as IconData,
                  color: color,
                  size: 32,
                ),
              ),
               SizedBox(height: 8),
              Text(
                category['name'] as String,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
