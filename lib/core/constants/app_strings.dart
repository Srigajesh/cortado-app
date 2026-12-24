/// User-facing copy. Move to ARB files when localisation is introduced.
abstract final class AppStrings {
  // Onboarding
  static const String onboardingHeadline =
      'Your favourite brew, ahead of the queue.';
  static const String onboardingBadge = 'ORDER AHEAD';
  static const String onboardingOverlay = 'SIP FIRST.\nSKIP THE\nQUEUE.';
  static const String onboardingTitle = 'Welcome to Cortado';
  static const String getStarted = 'Get started';
  static const String alreadyHaveAccount = 'Already have an account?';
  static const String signInLink = 'Sign in';

  // Sign in
  static const String signInTitle = 'Sign in or create account';
  static const String signInSubtitle =
      'Enter your phone number and we’ll text you a 4-digit code.';
  static const String phoneLabel = 'Phone number';
  static const String phoneHint = '123456789';
  static const String phoneInvalid = 'Enter a valid phone number';
  static const String continueLabel = 'Continue';
  static const String or = 'or';
  static const String continueWithGoogle = 'Continue with Google';
  static const String continueWithApple = 'Continue with Apple';
  static const String terms =
      'By continuing, you agree to our Terms of Service and Privacy Policy.';
  // OTP
  static const String otpTitle = 'Enter verification code';
  static String otpSubtitle(String phone) =>
      'We sent a 4-digit code to $phone.';
  static const String didntGetCode = 'Didn’t get the code?';
  static String resendIn(String mmss) => 'Resend in $mmss';
  static const String resend = 'Resend code';
  static const String verify = 'Verify';
  static const String changePhone = 'Change phone number';
  static const String otpInvalid = 'That code is incorrect. Please try again.';
  static const String codeResent = 'A new code is on its way.';

  // Create account
  static const String createTitle = 'Create your account';
  static const String createSubtitle =
      'Tell us a little about you to finish setting up.';
  static const String profilePhotoOptional = 'Profile photo (optional)';
  static const String fullName = 'Full name';
  static const String fullNameHint = 'Your name';
  static const String gender = 'Gender';
  static const String selectGender = 'Select gender';
  static const String dob = 'Date of birth';
  static const String dobHint = 'DD/MM/YYYY';
  static const String createAccount = 'Create account';
  static const String createTerms = 'By creating an account, you agree to our';
  static const String termsPrivacy = 'Terms & Privacy';
  static const String nameRequired = 'Please enter your full name';
  static const String genderRequired = 'Please select your gender';
  static const String dobRequired = 'Please select your date of birth';
  static const String takePhoto = 'Take photo';
  static const String chooseGallery = 'Choose from gallery';
  static const String removePhoto = 'Remove photo';
  static const String photoFailed =
      'Couldn’t access the photo. Check app permissions.';
  static const String back = 'Back';

  // Home
  static const String branchName = 'Seef Branch';
  static const String branchAddress = 'Al Seef District, Manama';
  static const String tierBronze = 'Bronze';
  static const String findYourCup = 'Find your cup';
  static const String pickup = 'Pickup';
  static const String catBakery = 'Bakery';
  static const String catCold = 'Cold Drinks';
  static const String catHot = 'Hot Drinks';
  static const String catAll = 'All';
  static const String catMerch = 'Merch';
  static const String catBeans = 'Coffee Beans';
  static const String popularNow = 'Popular now';
  static const String quickReorder = 'Quick reorder';
  static const String promoTitle1 = 'Get 30% off';
  static const String promoTitle2 = 'all drinks';
  static String endsIn(String t) => 'Ends in $t';
  static const String orderNow = 'Order now';
  static const String yourUsual = 'YOUR USUAL';
  static const String seeAll = 'See all';
  static const String reorder = 'Re-order';
  static const String navHome = 'Home';
  static const String navBranches = 'Branches';
  static const String navCart = 'Cart';
  static const String navProfile = 'Profile';
  static const String comingSoon = 'Coming soon';
  static const String signOut = 'Sign out';
  static String added(String name) => '$name added to cart';
  // Header titles
  static const String selectCafe = 'Select Cafe';
  static const String myCart = 'My Cart';
  static const String myOrders = 'My Orders';
  static const String myProfile = 'My Profile';

  // Menu
  static const String menuTitle = 'Menu';
  static const String searchMenu = 'Search the menu';
  static const String brewingProducts = 'Brewing Products';
  static String itemCount(int n) => n == 1 ? '1 item' : '$n items';
  static String sortLabel(String s) => 'Sort: $s';
  static const String sortBy = 'Sort by';
  static const String sortPopular = 'Popular';
  static const String sortPriceLow = 'Price: Low to High';
  static const String sortPriceHigh = 'Price: High to Low';
  static const String sortName = 'Name A–Z';
  static const String searchResults = 'Search results';
  static const String noResults = 'No items match your search';

  // Branches
  static const String cafesTitle = 'Ready to Order? Pick a Cafe';
  static const String cafesSubtitle =
      'Select a nearby location, Order your favourites.';
  static String cafeSelected(String name) => '$name selected';
  static const String favouriteAdded = 'Added to favourites';
  static const String favouriteRemoved = 'Removed from favourites';

  // Cart
  static const String items = 'Items';
  static const String notes = 'Notes';
  static const String notesHint = 'Add a note for your order';
  static const String orderType = 'Order Type';
  static const String promoTitle = 'Apply Promo code';
  static const String promoHint = 'Code';
  static const String apply = 'Apply';
  static const String remove = 'Remove';
  static const String promoApplied = 'Promo applied';
  static const String promoInvalid = 'That code isn’t valid';
  static const String orderDetails = 'Order Details';
  static const String subTotal = 'Sub Total';
  static const String discount = 'Discount';
  static const String tax = 'Tax (10%)';
  static const String total = 'Total';
  static String earningPoints(int p) => 'You Earning $p Points in this Order.';
  static const String paymentType = 'Payment Type';
  static const String savedCards = 'Saved Cards';
  static const String addNewCard = 'Add New Card';
  static const String enterCvv = 'Enter CVV';
  static const String cvv = 'CVV';
  static const String cvvInvalid = 'Enter the 3-digit CVV';
  static const String proceedCheckout = 'Proceed to Checkout';
  static const String cartEmptyTitle = 'Cart is Empty';
  static const String emptySubtitle = 'Add Coffee and enjoy your movement.';
  static const String addItems = 'Add Items';
  static const String orderPlaced = 'Order placed — thank you!';
  static String removedItem(String n) => '$n removed';
  static const String undo = 'Undo';
  static String wallet(String bal) => 'Wallet ($bal)';
  static const String applePay = 'Apple Pay';
  static const String walletCaption = 'Available balance';
  static const String applePayCaption = 'Pay with Face ID';
  static const String chooseOrderType = 'Choose order type';

  // Orders
  static const String noOrders = 'No Orders available';
  static const String orderNowButton = 'Order Now';
  static const String trackOrder = 'Track Order';
  static const String cancel = 'Cancel';
  static const String rate = 'Rate';
  static const String reorderCaps = 'Re-Order';
  static const String statusPending = 'Pending';
  static const String statusCompleted = 'Completed';
  static const String statusCancelled = 'Cancelled';
  static const String cancelOrderTitle = 'Cancel this order?';
  static const String cancelOrderBody = 'This can’t be undone.';
  static const String keepOrder = 'Keep order';
  static const String cancelOrderYes = 'Cancel order';
  static const String orderCancelled = 'Order cancelled';
  static const String itemsAddedToCart = 'Items added to your cart';
  static String pointsLabel(int p) => '$p Points';
  static String itemsLabel(int n) => '${n.toString().padLeft(2, '0')} Items';

  // Profile
  static const String bronzeMember = 'Bronze Member';
  static const String verifyTitle = 'Get Your Account Verified';
  static const String verifySubtitle = 'Enjoy more features and build trust.';
  static const String verifyNow = 'Verify Now';
  static const String rewards = 'Rewards';
  static const String myWallet = 'My Wallet';
  static const String giftCards = 'Gift Cards';
  static const String manageAddress = 'Manage Address';
  static const String manageCars = 'Manage Cars';
  static const String cafeList = 'Cafe List';
  static const String feedback = 'Feedback';
  static const String privacyPolicy = 'Privacy Policy';
  static const String contactUs = 'Contact Us';
  static const String helpSupport = 'Help & Support';
  static const String logoutDelete = 'Logout & Delete Account';
  static const String logOut = 'Log out';
  static const String deleteAccount = 'Delete account';
  static const String logOutTitle = 'Log out of Cortado?';
  static const String deleteTitle = 'Delete your account?';
  static const String deleteBody =
      'Your profile and order history will be removed. This can’t be undone.';
  static const String confirm = 'Confirm';
  static const String genericError = 'Something went wrong. Please try again.';
}
