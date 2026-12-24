/// User-facing copy. Move to ARB files when localisation is introduced.
abstract final class AppStrings {
  // Onboarding
  static const String onboardingHeadline =
      'Your favourite brew, ahead of the queue.';
  static const List<String> onboardingValueProps = [
    'Order ahead and skip the line',
    'Earn points on every cup',
    'Pick up in store, curbside or delivery',
  ];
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
  static const String genericError = 'Something went wrong. Please try again.';
}
