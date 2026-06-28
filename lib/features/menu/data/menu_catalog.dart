import 'package:demo_caffe/core/constants/app_images.dart';
import 'package:demo_caffe/features/menu/models/menu_item.dart';

class MenuCatalog {
  const MenuCatalog();

  List<MenuItem> get coffeeItems => _coffeeItems;
  List<MenuItem> get shakeItems => _shakeItems;

  List<MenuItem> getNewCoffeeItems() {
    return _coffeeItems.where((item) => item.isNew).toList();
  }

  List<MenuItem> getSpecialCoffeeItems() {
    return _coffeeItems.where((item) => item.isFeatured).toList();
  }

  static const List<MenuItem> _coffeeItems = [
    MenuItem(
      id: 1,
      name: 'Coffee Funnel',
      price: 29.00,
      image: AppImages.coffeeCup,
      isFeatured: true,
      isNew: true,
    ),
    MenuItem(
      id: 2,
      name: 'Caramel Ribbon',
      price: 25.00,
      image: AppImages.latte,
      isFeatured: true,
      isNew: true,
    ),
    MenuItem(
      id: 3,
      name: 'Cappuccino',
      price: 30.00,
      image: AppImages.cappuccino,
      isFeatured: false,
      isNew: true,
    ),
    MenuItem(
      id: 4,
      name: 'Espresso',
      price: 20.00,
      image: AppImages.espresso,
      isFeatured: false,
      isNew: true,
    ),
    MenuItem(
      id: 5,
      name: 'Mocha',
      price: 35.00,
      image: AppImages.mocha,
      isFeatured: false,
      isNew: true,
    ),
  ];

  static const List<MenuItem> _shakeItems = [
    MenuItem(
      id: 101,
      name: 'Pineapple Ice-cream Shake',
      price: 29.00,
      image: AppImages.shake1,
      isFeatured: true,
      isNew: true,
    ),
    MenuItem(
      id: 102,
      name: 'Chocolate Ice-cream Shake',
      price: 25.00,
      image: AppImages.shake2,
      isFeatured: true,
      isNew: true,
    ),
    MenuItem(
      id: 103,
      name: 'Vanilla Ice-cream Shake',
      price: 30.00,
      image: AppImages.shake3,
      isFeatured: false,
      isNew: true,
    ),
    MenuItem(
      id: 104,
      name: 'Espresso',
      price: 20.00,
      image: AppImages.espresso,
      isFeatured: false,
      isNew: true,
    ),
    MenuItem(
      id: 105,
      name: 'Mocha',
      price: 35.00,
      image: AppImages.mocha,
      isFeatured: false,
      isNew: true,
    ),
  ];
}
