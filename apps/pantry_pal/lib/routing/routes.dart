/// Named route path constants for Pantry Pal.
abstract final class PantryRoutes {
  static const String inventory = '/inventory';
  static const String mealPlan = '/meal-plan';
  static const String grocery = '/grocery';
  static const String manage = '/manage';

  /// Detail path for a single inventory item.
  static String itemDetail(String itemId) => '/inventory/$itemId';
}
