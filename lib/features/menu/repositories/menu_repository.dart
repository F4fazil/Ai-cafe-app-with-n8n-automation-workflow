import 'package:demo_caffe/features/menu/data/menu_catalog.dart';
import 'package:demo_caffe/features/menu/models/menu_item.dart';

class MenuRepository {
  const MenuRepository({MenuCatalog menuCatalog = const MenuCatalog()})
      : _menuCatalog = menuCatalog;

  final MenuCatalog _menuCatalog;

  List<MenuItem> getCoffeeItems() => _menuCatalog.coffeeItems;

  List<MenuItem> getShakeItems() => _menuCatalog.shakeItems;

  List<MenuItem> getNewCoffeeItems() => _menuCatalog.getNewCoffeeItems();

  List<MenuItem> getFeaturedCoffeeItems() =>
      _menuCatalog.getSpecialCoffeeItems();

  List<MenuItem> searchItems(String query) {
    final lowerQuery = query.toLowerCase();
    return [
      ..._menuCatalog.coffeeItems,
      ..._menuCatalog.shakeItems,
    ].where((item) => item.name.toLowerCase().contains(lowerQuery)).toList();
  }

  List<MenuItem> searchCoffeeItems(String query) {
    final lowerQuery = query.toLowerCase();
    return _menuCatalog.coffeeItems
        .where((item) => item.name.toLowerCase().contains(lowerQuery))
        .toList();
  }

  List<MenuItem> searchShakeItems(String query) {
    final lowerQuery = query.toLowerCase();
    return _menuCatalog.shakeItems
        .where((item) => item.name.toLowerCase().contains(lowerQuery))
        .toList();
  }
}
