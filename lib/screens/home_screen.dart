import 'package:flutter/material.dart';
import 'details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0; // لتتبع التبويب الحالي

  // قائمة الشاشات
  final List<Widget> _screens = [
    const ProductsScreen(),
    const Center(child: Text("Cart Screen", style: TextStyle(fontSize: 20))),
    const Center(child: Text("Profile Screen", style: TextStyle(fontSize: 20))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Shop App"), centerTitle: true),

      // هنا إضافة الـ Drawer
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // رأس الـ Drawer (معلومات المستخدم)
            UserAccountsDrawerHeader(
              accountName: const Text("Qassem Ali"),
              accountEmail: const Text("qassem@example.com"),
              currentAccountPicture: const CircleAvatar(
                backgroundImage: AssetImage("assets/user.jpg"),
              ),
              decoration: const BoxDecoration(color: Colors.teal),
            ),
            // العناصر
            ListTile(
              leading: const Icon(Icons.shopping_bag),
              title: const Text("My Orders"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Settings"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.exit_to_app),
              title: const Text("Logout"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),

      body: _screens[_currentIndex], // عرض الشاشة الحالية

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: 'Products',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

/// شاشة المنتجات
class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: products.length,
      itemBuilder: (context, index) {
        return buildProductCard(context, products[index]);
      },
    );
  }
}

/// كلاس المنتج
class Product {
  final String name;
  final String imageurl;
  final double price;

  Product({required this.name, required this.imageurl, required this.price});
}

/// بيانات المنتجات
final List<Product> products = [
  Product(name: 'Kids Clothes', imageurl: 'assets/(1).jpg', price: 233.8),
  Product(name: 'Kids Clothes', imageurl: 'assets/(2).jpg', price: 444.8),
  Product(name: 'Kids Clothes', imageurl: 'assets/(3).jpg', price: 555.8),
  Product(name: 'Kids Clothes', imageurl: 'assets/(10).jpg', price: 676.8),
  Product(name: 'Kids Clothes', imageurl: 'assets/(4).jpg', price: 543.8),
  Product(name: 'Kids Clothes', imageurl: 'assets/(5).jpg', price: 345.8),
  Product(name: 'Kids Clothes', imageurl: 'assets/(6).jpg', price: 234.8),
  Product(name: 'Kids Clothes', imageurl: 'assets/(11).jpg', price: 456.8),
  Product(name: 'Kids Clothes', imageurl: 'assets/(7).jpg', price: 234.8),
];

/// كارت المنتج
Widget buildProductCard(BuildContext context, Product product) {
  return Card(
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    elevation: 5,
    shadowColor: Colors.black.withOpacity(0.15),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
    child: InkWell(
      borderRadius: BorderRadius.circular(15),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailsScreen(product: product),
          ),
        );
      },
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          radius: 35,
          backgroundColor: Colors.grey.shade200,
          backgroundImage: AssetImage(product.imageurl),
        ),
        title: Text(
          product.name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6.0),
          child: Text(
            "${product.price.toStringAsFixed(2)} \$",
            style: const TextStyle(
              color: Colors.teal,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
        trailing: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: const LinearGradient(
              colors: [Colors.orangeAccent, Colors.yellow],
            ),
          ),
          child: TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: const Text(
              'Add to Cart',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    ),
  );
}
