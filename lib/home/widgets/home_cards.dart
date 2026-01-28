import 'package:flutter/material.dart';

class HomeCards extends StatelessWidget {
  final bool isGrocerySelected;
  const HomeCards({super.key, required this.isGrocerySelected});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.9,
        children:
        isGrocerySelected ? _buildGroceryCards() : _buildFlipkartCards(),
      ),
    );
  }
  List<Widget> _buildFlipkartCards() {
    return [
      _buildImageCard('assets/images/iphone.jpg', 'APPLE iPhone 14 ||₹1,49000/-'),
      _buildImageCard('assets/images/book shelf.jpg', 'Best Book Shelf || ₹1200/-'),
      _buildImageCard('assets/images/earphone.jpg', 'boAt Headphones || ₹3000/- '),
      _buildImageCard('assets/images/saree.jpg', ' Silk Saree (Multicolor) || ₹3999/-'),
      _buildImageCard('assets/images/watch.jpg', 'Smart Watch || ₹3000/-'),
      _buildImageCard('assets/images/jwels.jpg', 'Beautifully Jwels For Girls || ₹670/-'),
      _buildImageCard('assets/images/ylwtop.jpg', 'Trendy Yellow Top || ₹799/-'),
      _buildImageCard('assets/images/vivo.jpg', 'VIvo Mobile Phone || ₹90,900/-'),
      _buildImageCard('assets/images/shoes.jpg', 'Stylish Shoes for Men ₹1288/-'),
      _buildImageCard('assets/images/crop.jpg', 'Black Crop Tops for Women || ₹1999/-'),
    ];
  }
  List<Widget> _buildGroceryCards() {
    return [
      _buildImageCard('assets/images/vegetables.jpg', 'Fresh Neat and Clean Vegetables || ₹599/- only'),
      _buildImageCard('assets/images/fruits.jpg', 'Fresh And Clean Strawberry || ₹399/-'),
      _buildImageCard('assets/images/mixed nuts.jpg', ' Mix Dry Fruits and Nuts Almonds, Pistachios, Cashew & Nuts || ₹999/- only'),
      _buildImageCard('assets/images/chocolate.jpg', '  Chocolate Box || ₹599/-'),
      _buildImageCard('assets/images/plastic container.jpg', ' Plastic Container || ₹399/-'),
      _buildImageCard('assets/images/kitchen rack.jpg', ' Steel Kitchen Storage || ₹487/-'),
    ];
  }
  Widget _buildImageCard(String imagePath, String title) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius:
            const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              imagePath,
              fit: BoxFit.contain,
              height: 110,
              width: double.infinity,
              errorBuilder: (context, error, stackTrace) => const Icon(
                Icons.broken_image,
                size: 50,
                color: Colors.grey,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
