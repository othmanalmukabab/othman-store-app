import 'package:flutter/foundation.dart';

import '../models/product.dart';

class ShopProvider extends ChangeNotifier {
  static const List<String> categories = [
    'All',
    'Electronics',
    'Fashion',
    'Perfumes',
    'Home',
    'Sports',
  ];

  String _selectedCategory = 'All';

  final List<Product> _products = [
    Product(
      id: 'p1',
      name: 'iPhone 15 Pro',
      price: 1199.00,
      imageUrl:
          'https://images.unsplash.com/photo-1695048133142-1a20484d2569?auto=format&fit=crop&w=800&q=80',
      category: 'Electronics',
      description:
          'Powerful A17 Pro performance with an advanced camera system, titanium design, and all-day battery life for premium daily use.',
    ),
    Product(
      id: 'p2',
      name: 'Samsung Galaxy S24',
      price: 999.00,
      imageUrl:
          'https://images.unsplash.com/photo-1610945264803-c22b62d2a7b3?auto=format&fit=crop&w=800&q=80',
      category: 'Electronics',
      description:
          'A flagship Android phone with vivid AMOLED display, pro-grade camera, and smooth multitasking for productivity and entertainment.',
    ),
    Product(
      id: 'p3',
      name: 'Sony WH-1000XM5',
      price: 299.00,
      imageUrl:
          'https://images.unsplash.com/photo-1583394838336-acd977736f90?auto=format&fit=crop&w=800&q=80',
      category: 'Electronics',
      description:
          'Industry-leading noise cancellation with crystal-clear audio and comfortable over-ear design for work, travel, and relaxation.',
    ),
    Product(
      id: 'p4',
      name: 'Apple Watch Series 9',
      price: 429.00,
      imageUrl:
          'https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=800&q=80',
      category: 'Electronics',
      description:
          'Track fitness, monitor health metrics, and stay connected with a bright display and seamless smartphone integration.',
    ),
    Product(
      id: 'p5',
      name: 'Leather Tote Bag',
      price: 179.00,
      imageUrl:
          'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?auto=format&fit=crop&w=800&q=80',
      category: 'Fashion',
      description:
          'Minimal, durable leather tote with spacious interior and elegant styling for office days, travel, and everyday carry.',
    ),
    Product(
      id: 'p6',
      name: 'Classic Denim Jacket',
      price: 89.00,
      imageUrl:
          'https://images.unsplash.com/photo-1551537482-f2075a1d41f2?auto=format&fit=crop&w=800&q=80',
      category: 'Fashion',
      description:
          'Timeless denim jacket with modern fit and premium stitching, perfect for layering across all seasons.',
    ),
    Product(
      id: 'p7',
      name: 'Running Sneakers',
      price: 129.00,
      imageUrl:
          'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=800&q=80',
      category: 'Fashion',
      description:
          'Lightweight sneakers built for comfort, traction, and style whether you are walking downtown or running trails.',
    ),
    Product(
      id: 'p8',
      name: 'Polarized Sunglasses',
      price: 69.00,
      imageUrl:
          'https://images.unsplash.com/photo-1511499767150-a48a237f0083?auto=format&fit=crop&w=800&q=80',
      category: 'Fashion',
      description:
          'UV-protective polarized lenses with a modern frame design that combines eye safety with premium street style.',
    ),
    Product(
      id: 'p9',
      name: 'Bleu De Chanel',
      price: 145.00,
      imageUrl:
          'https://images.unsplash.com/photo-1592945403244-b3fbafd7f539?auto=format&fit=crop&w=800&q=80',
      category: 'Perfumes',
      description:
          'A fresh woody aromatic fragrance with citrus and incense notes, designed for confident day-to-night wear.',
    ),
    Product(
      id: 'p10',
      name: 'Dior Sauvage',
      price: 138.00,
      imageUrl:
          'https://images.unsplash.com/photo-1615634260167-c8cdede054de?auto=format&fit=crop&w=800&q=80',
      category: 'Perfumes',
      description:
          'Bold masculine scent blending bergamot, pepper, and ambroxan for a clean yet intense signature profile.',
    ),
    Product(
      id: 'p11',
      name: 'YSL Libre',
      price: 132.00,
      imageUrl:
          'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?auto=format&fit=crop&w=800&q=80',
      category: 'Perfumes',
      description:
          'Elegant floral fragrance with lavender and orange blossom tones, balancing freshness and sensual warmth.',
    ),
    Product(
      id: 'p12',
      name: 'Tom Ford Oud Wood',
      price: 210.00,
      imageUrl:
          'https://images.unsplash.com/photo-1608528577891-eb055944f2e7?auto=format&fit=crop&w=800&q=80',
      category: 'Perfumes',
      description:
          'Luxurious niche composition featuring oud, cardamom, and amber for sophisticated and memorable occasions.',
    ),
    Product(
      id: 'p13',
      name: 'Air Purifier',
      price: 229.00,
      imageUrl:
          'https://images.unsplash.com/photo-1585771724684-38269d6639fd?auto=format&fit=crop&w=800&q=80',
      category: 'Home',
      description:
          'HEPA filtration captures dust and allergens while maintaining quiet operation for bedrooms and living spaces.',
    ),
    Product(
      id: 'p14',
      name: 'Ceramic Dinner Set',
      price: 89.00,
      imageUrl:
          'https://images.unsplash.com/photo-1612196808214-b8e1d6145c7d?auto=format&fit=crop&w=800&q=80',
      category: 'Home',
      description:
          'A stylish 16-piece ceramic dinnerware set with durable finish and modern tones that elevate table presentation.',
    ),
    Product(
      id: 'p15',
      name: 'Luxury Bedding Set',
      price: 119.00,
      imageUrl:
          'https://images.unsplash.com/photo-1631049552240-59c37f38802b?auto=format&fit=crop&w=800&q=80',
      category: 'Home',
      description:
          'Soft breathable fabric with elegant texture designed to improve sleep comfort and create a hotel-like bedroom feel.',
    ),
    Product(
      id: 'p16',
      name: 'Indoor Floor Lamp',
      price: 74.00,
      imageUrl:
          'https://images.unsplash.com/photo-1505691938895-1758d7feb511?auto=format&fit=crop&w=800&q=80',
      category: 'Home',
      description:
          'Contemporary floor lamp with warm ambient lighting to complement reading corners and modern interiors.',
    ),
    Product(
      id: 'p17',
      name: 'Adjustable Dumbbells',
      price: 249.00,
      imageUrl:
          'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?auto=format&fit=crop&w=800&q=80',
      category: 'Sports',
      description:
          'Space-saving adjustable dumbbells with secure locking design for home strength training routines.',
    ),
    Product(
      id: 'p18',
      name: 'Yoga Mat Pro',
      price: 45.00,
      imageUrl:
          'https://images.unsplash.com/photo-1599447332412-6bc6830c815a?auto=format&fit=crop&w=800&q=80',
      category: 'Sports',
      description:
          'Non-slip high-density yoga mat providing excellent cushioning and grip for workouts, stretching, and recovery.',
    ),
    Product(
      id: 'p19',
      name: 'Mountain Bike Helmet',
      price: 58.00,
      imageUrl:
          'https://images.unsplash.com/photo-1505250469679-203ad9ced0cb?auto=format&fit=crop&w=800&q=80',
      category: 'Sports',
      description:
          'Lightweight ventilated helmet with impact-resistant shell for safe and comfortable cycling adventures.',
    ),
    Product(
      id: 'p20',
      name: 'Fitness Tracker Band',
      price: 79.00,
      imageUrl:
          'https://images.unsplash.com/photo-1575311373937-040b8e1fd5b6?auto=format&fit=crop&w=800&q=80',
      category: 'Sports',
      description:
          'Track daily activity, heart rate, and sleep insights with a compact wearable built for active lifestyles.',
    ),
  ];

  final Map<String, int> _cart = {};

  List<Product> get products => List.unmodifiable(_products);
  String get selectedCategory => _selectedCategory;

  List<Product> get filteredProducts {
    if (_selectedCategory == 'All') {
      return List.unmodifiable(_products);
    }
    return _products
        .where((product) => product.category == _selectedCategory)
        .toList();
  }

  List<Product> get favoriteProducts =>
      _products.where((product) => product.isFavorite).toList();

  Map<String, int> get cart => Map.unmodifiable(_cart);

  Product? _findProductById(String id) {
    try {
      return _products.firstWhere((product) => product.id == id);
    } catch (_) {
      return null;
    }
  }

  Product? getProductById(String id) => _findProductById(id);

  void setSelectedCategory(String category) {
    if (!categories.contains(category)) return;
    if (_selectedCategory == category) return;

    _selectedCategory = category;
    notifyListeners();
  }

  void toggleFavorite(String id) {
    final product = _findProductById(id);
    if (product == null) return;

    product.isFavorite = !product.isFavorite;
    notifyListeners();
  }

  void addToCart(String id) {
    if (_findProductById(id) == null) return;

    _cart.update(id, (value) => value + 1, ifAbsent: () => 1);
    notifyListeners();
  }

  void removeFromCart(String id) {
    if (!_cart.containsKey(id)) return;

    _cart.remove(id);
    notifyListeners();
  }

  void updateCartQuantity(String id, bool increment) {
    if (!_cart.containsKey(id)) return;

    final currentQuantity = _cart[id]!;
    if (increment) {
      _cart[id] = currentQuantity + 1;
    } else if (currentQuantity > 1) {
      _cart[id] = currentQuantity - 1;
    } else {
      _cart.remove(id);
    }

    notifyListeners();
  }

  List<CartEntry> get cartEntries {
    return _cart.entries
        .map((entry) {
          final product = _findProductById(entry.key);
          if (product == null) return null;
          return CartEntry(product: product, quantity: entry.value);
        })
        .whereType<CartEntry>()
        .toList();
  }

  double get totalPrice {
    double sum = 0;
    for (final item in cartEntries) {
      sum += item.product.price * item.quantity;
    }
    return sum;
  }
}

class CartEntry {
  CartEntry({required this.product, required this.quantity});

  final Product product;
  final int quantity;
}
