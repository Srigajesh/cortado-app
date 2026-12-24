/// Asset paths. Keep every asset reference here.
abstract final class AppAssets {
  static const String _img = 'assets/images';
  static const String _icons = 'assets/icons';

  // Splash
  static const String logoCortado = '$_img/splash/logo_cortado.svg';
  static const String logoRoasters = '$_img/splash/logo_roasters.svg';

  // Onboarding illustration
  static const String onboardingHero = '$_img/onboarding/hero.jpg';

  // Icons
  static const String bulletDot = '$_icons/bullet_dot.svg';
  static const String chevronRight = '$_icons/chevron_right.svg';
  static const String google = '$_icons/google.svg';
  static const String apple = '$_icons/apple.svg';
  static const String chevronLeft = '$_icons/chevron_left.svg';
  static const String chevronDown = '$_icons/chevron_down.svg';
  static const String camera = '$_icons/camera.svg';
  static const String calendar = '$_icons/calendar.svg';
  static const String bell = '$_icons/bell.svg';
  static const String search = '$_icons/search.svg';
  static const String mic = '$_icons/mic.svg';
  static const String plus = '$_icons/plus.svg';
  static const String adIced = '$_img/ads/ad_iced.jpg';
  static const String adHot = '$_img/ads/ad_hot.jpg';
  static const String adSweet = '$_img/ads/ad_sweet.jpg';
  static const String adBrew = '$_img/ads/ad_brew.jpg';
  static const String filterButton = '$_icons/filter_button.svg';
  static const String sortArrow = '$_icons/sort_arrow.svg';
  static const String navHome = '$_icons/nav_home.svg';
  static const String navBranches = '$_icons/nav_branches.svg';
  static const String navOrder = '$_icons/nav_order.svg';
  static const String navCart = '$_icons/nav_cart.svg';
  static const String navProfile = '$_icons/nav_profile.svg';

  static const String chevronLeftLight = '$_icons/chevron_left_light.svg';
  static const String chevronRightDark = '$_icons/chevron_right_dark.svg';
  static const String listChevron = '$_icons/list_chevron.svg';
  static const String heart = '$_icons/heart.svg';
  static const String phoneSmall = '$_icons/phone_small.svg';
  static const String trash = '$_icons/trash.svg';
  static const String minusSmall = '$_icons/minus_small.svg';
  static const String plusSmall = '$_icons/plus_small.svg';
  static const String bag = '$_icons/bag.svg';
  static const String percent = '$_icons/percent.svg';
  static const String wallet = '$_icons/wallet.svg';
  static const String walletGreen = '$_icons/wallet_green.svg';
  static const String phonePay = '$_icons/phone_pay.svg';
  static const String addCard = '$_icons/add_card.svg';
  static const String checkCircle = '$_icons/check_circle.svg';
  static const String dotPending = '$_icons/dot_pending.svg';
  static const String dotCompleted = '$_icons/dot_completed.svg';
  static const String dotCancelled = '$_icons/dot_cancelled.svg';
  static const String plRewards = '$_icons/pl_rewards.svg';
  static const String plOrders = '$_icons/pl_orders.svg';
  static const String plWallet = '$_icons/pl_wallet_list.svg';
  static const String plGift = '$_icons/pl_gift.svg';
  static const String plAddress = '$_icons/pl_address.svg';
  static const String plCars = '$_icons/pl_cars.svg';
  static const String plCafes = '$_icons/pl_cafes.svg';
  static const String plFeedback = '$_icons/pl_feedback.svg';
  static const String plPrivacy = '$_icons/pl_privacy.svg';
  static const String plContact = '$_icons/pl_contact.svg';
  static const String plHelp = '$_icons/pl_help.svg';
  static const String plLogout = '$_icons/pl_logout.svg';

  // Other imagery
  static const String coin = '$_img/common/coin.png';
  static const String cafeAskar = '$_img/branches/cafe_askar.png';
  static const String cafeSeef = '$_img/branches/cafe_seef.png';
  static const String cafeRifa = '$_img/branches/cafe_rifa.png';
  static const String cartEmptyA = '$_img/cart/empty_a.svg';
  static const String cartEmptyB = '$_img/cart/empty_b.svg';
  static const String orderCafe = '$_img/orders/order_cafe.png';
  static const String ordersEmptyA = '$_img/orders/empty_a.svg';
  static const String ordersEmptyB = '$_img/orders/empty_b.svg';
  static const String ordersEmptyLogo = '$_img/orders/empty_logo.png';

  // Home imagery
  static const String _home = '$_img/home';
  static const String catBakery = '$_home/cat_bakery.png';
  static const String cupCold = '$_home/cup_cold.png';
  static const String cupHot = '$_home/cup_hot.png';

  /// Menu photo by file slug (see assets/images/products/).
  static String product(String slug) => 'assets/images/products/$slug.jpg';
}
