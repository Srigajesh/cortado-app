abstract final class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String signIn = '/sign-in';
  static const String verifyOtp = '/verify-otp';
  static const String createAccount = '/create-account';
  static const String home = '/home';
  static const String orders = '/orders';
  static const String addresses = '/addresses';
  static const String addAddress = '/addresses/add';
  static const String cars = '/cars';
  static const String addCar = '/cars/add';
  static const String addCard = '/cards/add';
  static const String giftCards = '/gift-cards';
  static const String deliveryDetails = '/details/delivery';
  static const String pickupDetails = '/details/pickup';
  static const String carDetails = '/details/car';
  static const String dineInDetails = '/details/dine-in';
  static const String productPattern = '/product/:id';
  static String product(String id) => '/product/$id';
}
