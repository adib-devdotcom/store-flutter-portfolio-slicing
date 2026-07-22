import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product.dart';

class AppController extends GetxController {
  // Page
  var currentPage = 'home'.obs;

  // Loading
  var loading = true.obs;

  // Favorites
  var favorites = <int>[].obs;
  var animClearing = false.obs;
  var removeAnimCount = 0.obs;

  // Categories
  var selectedCategory = 'All'.obs;
  final categories = ['All', 'Sofa', 'Chair', 'Table', 'Lamp'];
  final categoryIcons = ['🏠', '🛋️', '🪑', '🪵', '💡'];

  // Cart
  var cartCount = 0.obs;
  var cartItems = <CartItem>[].obs;

  // Search
  var searchQuery = ''.obs;

  // UI Settings
  var settingsNotifications = true.obs;
  var settingsDarkMode = false.obs;

  // Hero
  var heroIndex = 0.obs;

  // Carousel
  var activeIndex = 2.obs;

  // Data
  final List<Map<String, String>> heroBanners = [
    {
      'label': 'New Collection',
      'title': 'Summer Sale!',
      'subtitle': 'Up to 50% off on sofas',
      'from': '#ef4444',
      'to': '#f97316',
      'emoji': '🛋️',
    },
    {
      'label': 'Best Seller',
      'title': 'Modern Design',
      'subtitle': 'Ergonomic & stylish chairs',
      'from': '#3b82f6',
      'to': '#8b5cf6',
      'emoji': '🪑',
    },
    {
      'label': 'Limited',
      'title': 'Free Shipping',
      'subtitle': 'On orders over \$200',
      'from': '#10b981',
      'to': '#14b8a6',
      'emoji': '🚚',
    },
  ];

  final List<Product> featuredProducts = [
    Product(
      id: 1,
      name: 'Green Chair',
      description: '',
      price: '\$0',
      rating: 0,
      reviews: 0,
      label: 'New Arrival',
      discount: '30%',
      bg: '#d9e8c4',
      image: 'https://picsum.photos/seed/greenchair/400/500',
      colors: [],
      category: 'Chair',
    ),
    Product(
      id: 2,
      name: 'Blue Chair',
      description: '',
      price: '\$0',
      rating: 0,
      reviews: 0,
      label: 'Best Seller',
      discount: '35%',
      bg: '#cfe0ea',
      image: 'https://picsum.photos/seed/bluechair/400/500',
      colors: [],
      category: 'Chair',
    ),
    Product(
      id: 3,
      name: 'Yellow Chair',
      description: '',
      price: '\$0',
      rating: 0,
      reviews: 0,
      label: 'Super Collection',
      discount: '40%',
      bg: '#f0e2c4',
      image: 'https://picsum.photos/seed/yellowchair/400/500',
      colors: [],
      category: 'Chair',
    ),
    Product(
      id: 4,
      name: 'Lounge Chair',
      description: '',
      price: '\$0',
      rating: 0,
      reviews: 0,
      label: 'Lounge Chair',
      discount: '25%',
      bg: '#f3d9d9',
      image: 'https://picsum.photos/seed/loungechair/400/500',
      colors: [],
      category: 'Chair',
    ),
    Product(
      id: 5,
      name: 'Orange Chair',
      description: '',
      price: '\$0',
      rating: 0,
      reviews: 0,
      label: 'Trending Now',
      discount: '20%',
      bg: '#f5dcc0',
      image: 'https://picsum.photos/seed/orangechair/400/500',
      colors: [],
      category: 'Chair',
    ),
  ];

  final List<Product> popularProducts = [
    Product(
      id: 6,
      name: 'Nordic Fabric Sofa',
      description:
          'Modern fabric sofa with plush cushions for stylish everyday comfort.',
      price: '\$249',
      rating: 4.8,
      reviews: 124,
      image: 'https://picsum.photos/seed/sofa1/200/200',
      colors: ['#f3d9d9', '#cfe0ea', '#d9e8c4'],
      category: 'Sofa',
    ),
    Product(
      id: 7,
      name: 'Oak Wood Table',
      description:
          'Solid oak dining table with natural finish, seats 6 comfortably.',
      price: '\$399',
      rating: 2.5,
      reviews: 12,
      image: 'https://picsum.photos/seed/table1/200/200',
      colors: ['#d4a574', '#8B6914', '#333'],
      category: 'Table',
    ),
    Product(
      id: 8,
      name: 'Arc Floor Lamp',
      description: 'Minimalist arc floor lamp with warm LED glow, dimmable.',
      price: '\$129',
      rating: 4.2,
      reviews: 56,
      image: 'https://picsum.photos/seed/lamp1/200/200',
      colors: ['#333', '#fff', '#c0c0c0'],
      category: 'Lamp',
    ),
    Product(
      id: 9,
      name: 'Woven Wool Rug',
      description:
          'Hand-woven wool rug with geometric pattern, soft underfoot.',
      price: '\$179',
      rating: 3.0,
      reviews: 28,
      image: 'https://picsum.photos/seed/rug1/200/200',
      colors: ['#c4a882', '#7a9e9f', '#d4a574'],
      category: 'Table',
    ),
    Product(
      id: 10,
      name: 'Wall Bookshelf',
      description: 'Floating wall-mounted shelf set, sturdy & easy to install.',
      price: '\$89',
      rating: 4.0,
      reviews: 156,
      image: 'https://picsum.photos/seed/shelf1/200/200',
      colors: ['#8B4513', '#333', '#fff'],
      category: 'Table',
    ),
    Product(
      id: 11,
      name: 'Ergo Desk Chair',
      description:
          'Ergonomic mesh chair with lumbar support, perfect for home office.',
      price: '\$299',
      rating: 4.9,
      reviews: 167,
      image: 'https://picsum.photos/seed/chair1/200/200',
      colors: ['#2c3e50', '#e74c3c', '#333'],
      category: 'Chair',
    ),
  ];

  List<Product> get allProducts => [...featuredProducts, ...popularProducts];

  List<Product> get favoriteProducts =>
      allProducts.where((p) => favorites.contains(p.id)).toList();

  List<Product> get filteredProducts {
    var list = popularProducts;

    if (selectedCategory.value != 'All') {
      list = list
          .where((p) => p.category == selectedCategory.value)
          .toList();
    }

    if (searchQuery.value.trim().isNotEmpty) {
      final q = searchQuery.value.toLowerCase();
      list = list
          .where(
            (p) =>
                p.name.toLowerCase().contains(q) ||
                p.description.toLowerCase().contains(q),
          )
          .toList();
    }

    return list;
  }

  @override
  void onInit() {
    super.onInit();
    _loadFavorites();
    Future.delayed(const Duration(milliseconds: 1200), () {
      loading.value = false;
    });
  }

  void _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('furniture_favorites');
    if (saved != null) {
      try {
        final List<dynamic> decoded = jsonDecode(saved);
        favorites.value = decoded.cast<int>();
      } catch (e) {
        // Handle error
      }
    }
  }

  void _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('furniture_favorites', jsonEncode(favorites));
  }

  void toggleFavorite(int id) {
    if (favorites.contains(id)) {
      favorites.remove(id);
    } else {
      favorites.add(id);
    }
    _saveFavorites();
  }

  void startClearAnimation() {
    animClearing.value = true;
    removeAnimCount.value = 0;
  }

  void finishClearAnimation() {
    animClearing.value = false;
    removeAnimCount.value = 0;
    favorites.clear();
    _saveFavorites();
  }

  void clearFavorites() {
    favorites.clear();
    _saveFavorites();
  }

  void addToCart(Product product) {
    cartCount.value++;
    // Add logic for cart items if needed
    Get.snackbar(
      'Success',
      '\${product.name} added to cart!',
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.all(16),
      animationDuration: const Duration(milliseconds: 400),
    );
  }
}
