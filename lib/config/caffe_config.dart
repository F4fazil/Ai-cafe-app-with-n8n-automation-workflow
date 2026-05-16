import 'package:demo_caffe/config/app_images.dart';
import 'package:flutter/material.dart';

class CaffeConfig {
  // Cafe Information - CHANGE THESE FOR EACH CLIENT
  static const String cafeName = "Demo Cafe";
  static const String tagline = "Amazing Taste of coffee";

  // Theme Color
  static const Color primaryColor = Color.fromARGB(255, 3, 194, 130);

  // Menu Items
  static const List<MenuItem> menuItems = [
    MenuItem(
      id: 1,
      name: "Coffee Funnel",
      price: 29.00,
      image: AppImages.coffeeCup,
      isFeatured: true,
      isNew: true,
    ),
    MenuItem(
      id: 2,
      name: "Caramel Ribbon",
      price: 25.00,
      image: AppImages.latte,
      isFeatured: true,
      isNew: true,
    ),
    MenuItem(
      id: 3,
      name: "Cappuccino",
      price: 30.00,
      image: AppImages.cappuccino,
      isFeatured: false,
      isNew: true,
    ),
    MenuItem(
      id: 4,
      name: "Espresso",
      price: 20.00,
      image: AppImages.espresso,
      isFeatured: false,
      isNew: true,
    ),
    MenuItem(
      id: 5,
      name: "Mocha",
      price: 35.00,
      image: AppImages.mocha,
      isFeatured: false,
      isNew: true,
    ),
  ];

  static const List<MenuItem> shakeItems = [
    MenuItem(
      id: 1,
      name: "Pineapple  Ice-cream Shake",
      price: 29.00,
      image: AppImages.shake1,
      isFeatured: true,
      isNew: true,
    ),
    MenuItem(
      id: 2,
      name: " Chocolate  Ice-cream Shake",
      price: 25.00,
      image: AppImages.shake2,
      isFeatured: true,
      isNew: true,
    ),
    MenuItem(
      id: 3,
      name: "Vanilla  Ice-cream Shake",
      price: 30.00,
      image: AppImages.shake3,
      isFeatured: false,
      isNew: true,
    ),
    MenuItem(
      id: 4,
      name: "Espresso",
      price: 20.00,
      image: AppImages.espresso,
      isFeatured: false,
      isNew: true,
    ),
    MenuItem(
      id: 5,
      name: "Mocha",
      price: 35.00,
      image: AppImages.mocha,
      isFeatured: false,
      isNew: true,
    ),
  ];

  static List<MenuItem> getNewItems() {
    return menuItems.where((item) => item.isNew).toList();
  }

  static List<MenuItem> getSpecialItems() {
    return menuItems.where((item) => item.isFeatured).toList();
  }
}

class MenuItem {
  final int id;
  final String name;
  final double price;
  final String image;
  final bool isFeatured;
  final bool isNew;

  const MenuItem({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.isFeatured,
    required this.isNew,
  });
}
