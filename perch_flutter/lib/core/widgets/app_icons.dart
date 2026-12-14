import 'package:material_ui/material_ui.dart';

/// Maps server-stored icon ids (Category.iconId, Account.iconId, Project
/// iconId) to Material icons. Ids are plain strings so the server never
/// depends on Flutter.
abstract final class AppIcons {
  static const Map<String, IconData> _byId = {
    // Categories
    'groceries': Icons.shopping_cart_outlined,
    'restaurant': Icons.restaurant_outlined,
    'transport': Icons.directions_bus_outlined,
    'home': Icons.home_outlined,
    'utilities': Icons.bolt_outlined,
    'health': Icons.favorite_outline,
    'entertainment': Icons.movie_outlined,
    'shopping': Icons.shopping_bag_outlined,
    'education': Icons.school_outlined,
    'gifts': Icons.card_giftcard_outlined,
    'salary': Icons.payments_outlined,
    'freelance': Icons.work_outline,
    'other': Icons.category_outlined,
    'coffee': Icons.local_cafe_outlined,
    'fuel': Icons.local_gas_station_outlined,
    'phone': Icons.smartphone_outlined,
    'internet': Icons.wifi,
    'pets': Icons.pets_outlined,
    'kids': Icons.child_care_outlined,
    'fitness': Icons.fitness_center_outlined,
    'clothing': Icons.checkroom_outlined,
    'subscriptions': Icons.subscriptions_outlined,
    'insurance': Icons.health_and_safety_outlined,
    'debt': Icons.receipt_long_outlined,
    'donations': Icons.volunteer_activism_outlined,
    'maintenance': Icons.build_outlined,
    'business': Icons.storefront_outlined,
    'remittance': Icons.currency_exchange_outlined,
    'interest': Icons.trending_up,
    // Accounts
    'bank': Icons.account_balance_outlined,
    'savings': Icons.savings_outlined,
    'cash': Icons.wallet_outlined,
    'card': Icons.credit_card_outlined,
    // Projects
    'flag': Icons.flag_outlined,
    'travel': Icons.flight_outlined,
    'laptop': Icons.laptop_outlined,
    'car': Icons.directions_car_outlined,
    'house': Icons.cottage_outlined,
    'celebration': Icons.celebration_outlined,
  };

  static IconData of(String iconId) => _byId[iconId] ?? Icons.category_outlined;

  static const accountIconIds = ['bank', 'savings', 'cash', 'card'];
  static const projectIconIds = [
    'flag',
    'travel',
    'laptop',
    'car',
    'house',
    'celebration',
  ];
  static const categoryIconIds = [
    'groceries',
    'restaurant',
    'transport',
    'home',
    'utilities',
    'health',
    'entertainment',
    'shopping',
    'education',
    'gifts',
    'salary',
    'freelance',
    'coffee',
    'fuel',
    'phone',
    'internet',
    'pets',
    'kids',
    'fitness',
    'clothing',
    'subscriptions',
    'insurance',
    'debt',
    'donations',
    'maintenance',
    'business',
    'remittance',
    'interest',
    'travel',
    'car',
    'other',
  ];
}
