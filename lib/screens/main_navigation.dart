import 'package:flutter/material.dart';
import '../data/initial_products.dart';
import '../models/umkm_product.dart';
import 'home_screen.dart';
import 'form_product_screen.dart';
import 'profile_screen.dart';

class MainNavigation extends StatefulWidget {
  final String userEmail;

  const MainNavigation({super.key, required this.userEmail});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  late String _studentName;
  late String _studentNim;
  late String _userEmail;
  final List<UmkmProduct> _products = List.from(initialUmkmProducts);

  @override
  void initState() {
    super.initState();
    _studentName = 'Mursila Siregar';
    _studentNim = '2405018';
    _userEmail = widget.userEmail;
  }

  void _addProduct(UmkmProduct product) {
    setState(() {
      _products.insert(0, product);
      _currentIndex = 0;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Produk "${product.name}" ditambahkan')),
    );
  }

  void _updateProduct(UmkmProduct updated) {
    setState(() {
      final index = _products.indexWhere((item) => item.id == updated.id);
      if (index != -1) {
        _products[index] = updated;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Produk "${updated.name}" diperbarui')),
    );
  }

  void _deleteProduct(String id) {
    setState(() {
      _products.removeWhere((item) => item.id == id);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Produk dihapus dari katalog')),
    );
  }

  void _updateProfile(String name, String nim, String email) {
    setState(() {
      _studentName = name;
      _studentNim = nim;
      _userEmail = email;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profil berhasil diperbarui')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        products: _products,
        onUpdateProduct: _updateProduct,
        onDeleteProduct: _deleteProduct,
      ),
      FormProductScreen(
        onSave: _addProduct,
        onCancel: () => setState(() => _currentIndex = 0),
      ),
      ProfileScreen(
        name: _studentName,
        nim: _studentNim,
        email: _userEmail,
        totalProducts: _products.length,
        onSaveProfile: _updateProfile,
      ),
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline),
            selectedIcon: Icon(Icons.add_circle),
            label: 'Tambah',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}