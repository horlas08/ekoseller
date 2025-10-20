class AuthRoute{
  static const String home = 'home';
  static const String login = 'login';
  static const String register = 'register';
  static const String resetPassword = 'resetPassword';
  static const String otp = 'otp';
  static const String getStarted = 'getStarted';
  static const String biometric = 'biometric';
  static const String registerSuccessful = 'register/successful';

  static const String homePath = '/';
  static const String loginPath = '/login';
  static const String registerPath = '/register';
  static const String registerSuccessfulPath = '/register/successful';
  static const String resetPasswordPath = '/password/reset';
  static const String otpPath = '/otp';
  static const String getStartedPath = '/get-started';
  static const String biometricPath = '/biometricToggle';
}

sealed class UserRoute {
  static const String basePath = '/user';
  static const String home = 'user.home';
  static const String saving = 'user.saving';
  static const String cart = 'user.cart';
  static const String profile = 'user.profile';
  static const String addSaving = 'user.addSaving';
  static const String becomeSeller = 'user.apply.seller';
  static const String sell = 'user.sell';
  static const String withdrawPayment = 'user.withdraw.payment';
  static const String savingPayment = 'user.saving.payment';
  static const String paymentSuccessful = 'user.paymentSuccessful';
  static const String confirmProductCondition = 'user.confirmProductCondition';
  static const String personalInfo  = 'user.personalInfo';
  static const String editProfile  = 'user.editProfile';
  static const String myAddress  = 'user.myAddress';
  static const String settings  = 'user.settings';
  static const String appReview  = 'user.app.review';
  static const String productDetails = 'user.product.details';


  static const String homePath = '/home';
  static const String savingPath = '/saving';
  static const String addSavingPath = '/add/saving';
  static const String cartPath = '/cart';
  static const String profilePath  = '/profile';
  static const String becomeSellerPath  = '/seller/apply';
  static const String sellPath  = '/sell/market';
  static const String confirmProductConditionPath  = '/confirm/product/condition';
  static const String withdrawPaymentPath  = '/withdraw/payment';
  static const String savingPaymentPath  = '/saving/payment';
  static const String paymentSuccessfulPath  = '/payment/successful';
  static const String personalInfoPath  = '/personalInfo';
  static const String editProfilePath  = '/editProfile';
  static const String myAddressPath  = '/myAddress';
  static const String settingsPath  = '/settings';
  static const String appReviewPath  = '/app/review';

  static const String productDetailsPath = '/product/details';
}