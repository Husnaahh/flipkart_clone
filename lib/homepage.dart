import 'package:flutter/material.dart';
import 'home/widgets/all_categories.dart';
import 'home/widgets/home_cards.dart';
import 'home/widgets/home_carousel.dart';
import 'home/notification_page.dart';
import 'home/account_page.dart';
import 'home/cart_page.dart';

class FlipkartHomePage extends StatefulWidget {
  const FlipkartHomePage({super.key});
  @override
  State<FlipkartHomePage> createState() => _FlipkartHomePageState();
}
class _FlipkartHomePageState extends State<FlipkartHomePage> {
  bool isGrocerySelected = false;
  int _currentIndex = 0;
  final List<Widget> _pages = const [
    HomeMainSection(),
    AllCategoriesPage(),
    NotificationPage(),
    AccountPage(),
    CartPage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.blue[800],
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category_outlined),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_outlined),
            label: 'Notification',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Account',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'Cart',
          ),
        ],
      ),
    );
  }
}
class HomeMainSection extends StatefulWidget {
  const HomeMainSection({super.key});

  @override
  State<HomeMainSection> createState() => _HomeMainSectionState();
}
class _HomeMainSectionState extends State<HomeMainSection> {
  bool isGrocerySelected = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Row(
          children: [
            Container(
              height: 40,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isGrocerySelected = false;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: !isGrocerySelected ? Colors.blue: Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Image.asset(
                            'assets/images/flipkart.png',
                            height: 20,
                            errorBuilder: (context, error, stackTrace) {
                              return Icon(
                                Icons.shopping_bag,
                                size: 20,
                                color: !isGrocerySelected ? Colors.white : Colors.grey[700],
                              );
                            },
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Flipkart',
                            style: TextStyle(
                              color: !isGrocerySelected ? Colors.white : Colors.grey[700],
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isGrocerySelected = true;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: isGrocerySelected ? Colors.green[600] : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.shopping_basket,
                            size: 20,
                            color: isGrocerySelected ? Colors.white : Colors.grey[700],
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Grocery',
                            style: TextStyle(
                              color: isGrocerySelected ? Colors.white : Colors.grey[700],
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_none, color: Colors.blue[900]),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.shopping_cart_outlined, color: Colors.blue[900]),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search for products, brands and more',
                  prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                  filled: true,
                  fillColor: Colors.grey[200],
                  contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const HomeCarousel(),
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                children: isGrocerySelected
                    ? _buildGroceryCategories()
                    : _buildFlipkartCategories(),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                isGrocerySelected ? '🛒 Grocery Section' : '🛍️ Flipkart Section',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            HomeCards(isGrocerySelected: isGrocerySelected),
          ],
        ),
      ),
    );
  }
  List<Widget> _buildFlipkartCategories() {
    return [
      _buildCategory(Icons.recommend, 'For You', Colors.orange),
      _buildCategory(Icons.checkroom, 'Fashion', Colors.purple),
      _buildCategory(Icons.smartphone, 'Mobile', Colors.blue),
      _buildCategory(Icons.laptop, 'Electronics', Colors.green),
      _buildCategory(Icons.book, 'Books', Colors.deepPurpleAccent),
      _buildCategory(Icons.toys, 'Toys', Colors.cyan),
      _buildCategory(Icons.headphones, 'Earphones', Colors.blueGrey),
      _buildCategory(Icons.construction, 'Tools', Colors.deepOrangeAccent),
      _buildCategory(Icons.music_note, 'Music', Colors.black45),
      _buildCategory(Icons.create, 'Stationery', Colors.amber),
      _buildCategory(Icons.diamond, 'Jewelry', Colors.amberAccent),
      _buildCategory(Icons.watch, 'Watches', Colors.brown),
      _buildCategory(Icons.work, 'Office', Colors.black),
    ];
  }
  List<Widget> _buildGroceryCategories() {
    return [
      _buildCategory(Icons.local_grocery_store, 'Vegetables', Colors.green),
      _buildCategory(Icons.egg, 'Dairy', Colors.orange),
      _buildCategory(Icons.restaurant, 'Snacks', Colors.red),
      _buildCategory(Icons.coffee, 'Beverages', Colors.brown),
      _buildCategory(Icons.eco, 'Organic', Colors.lightGreen),
      _buildCategory(Icons.cleaning_services, 'Cleaning', Colors.blue),
      _buildCategory(Icons.health_and_safety, 'Health', Colors.purple),
      _buildCategory(Icons.pets, 'Pet Care', Colors.pink),
      _buildCategory(Icons.access_alarm, 'Alarm', Colors.deepOrange),
      _buildCategory(Icons.breakfast_dining, 'Breakfast', Colors.cyan),
      _buildCategory(Icons.apple, 'Fruits', Colors.red),
      _buildCategory(Icons.coffee, 'Instant Mixes', Colors.brown),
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
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
