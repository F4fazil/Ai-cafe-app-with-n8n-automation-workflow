import 'package:flutter/material.dart';
import 'package:demo_caffe/core/constants/app_images.dart';
import 'package:demo_caffe/features/menu/models/menu_item.dart';
import 'package:demo_caffe/features/menu/repositories/menu_repository.dart';

class HomeViewModel extends ChangeNotifier {
  HomeViewModel({MenuRepository menuRepository = const MenuRepository()})
      : _menuRepository = menuRepository;

  final MenuRepository _menuRepository;
  final Map<int, bool> _favorites = {};
  String _searchQuery = '';

  String get searchQuery => _searchQuery;

  List<String> get pageImages => const [
        AppImages.coffeeCup,
        AppImages.latte,
        AppImages.cappuccino,
        AppImages.espresso,
        AppImages.mocha,
      ];

  List<MenuItem> get filteredCoffeeItems {
    if (_searchQuery.isEmpty) return _menuRepository.getNewCoffeeItems();
    return _menuRepository.searchCoffeeItems(_searchQuery);
  }

  List<MenuItem> get filteredShakeItems {
    if (_searchQuery.isEmpty) return _menuRepository.getShakeItems();
    return _menuRepository.searchShakeItems(_searchQuery);
  }

  bool get hasSearchResults =>
      filteredCoffeeItems.isNotEmpty || filteredShakeItems.isNotEmpty;

  void setSearchQuery(String value) {
    _searchQuery = value.trim();
    notifyListeners();
  }

  void clearSearch() {
    if (_searchQuery.isEmpty) return;
    _searchQuery = '';
    notifyListeners();
  }

  bool isFavorite(MenuItem item) => _favorites[item.id] ?? false;

  void toggleFavorite(MenuItem item) {
    _favorites[item.id] = !isFavorite(item);
    notifyListeners();
  }
}
