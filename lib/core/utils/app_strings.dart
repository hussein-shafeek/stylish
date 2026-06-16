/// Centralized string constants for the Stylish app.
abstract class AppStrings {
  // ─── App Info ──────────────────────────────────────────────
  static const String appName = 'Stylish';

  // ─── Onboarding ────────────────────────────────────────────
  static const String skip = 'Skip';
  static const String next = 'Next';
  static const String getStarted = 'Get Started';
  static const String onboardingTitle1 = 'Choose Products';
  static const String onboardingTitle2 = 'Make Payment';
  static const String onboardingTitle3 = 'Get Your Order';
  static const String onboardingDesc1 =
      'A product is the item offered for sale. A product can be a service or an item. It can be physical or in virtual or cyber form.';
  static const String onboardingDesc2 =
      'There are many payment methods available. You can choose the payment method that suits you best.';
  static const String onboardingDesc3 =
      'Business or commerce an activity of buying and selling, especially on a large scale. Your order will be delivered to your door.';

  // ─── Auth ──────────────────────────────────────────────────
  // TODO: Uncomment when auth is implemented
  // static const String welcomeBack = 'Welcome\nBack!';
  // static const String createAccount = 'Create an\naccount';
  // static const String forgotPassword = 'Forgot\npassword?';
  // static const String login = 'Login';
  // static const String signUp = 'Sign Up';
  // static const String email = 'Email';
  // static const String password = 'Password';
  // static const String confirmPassword = 'Confirm Password';
  // static const String orContinueWith = 'Or continue with';
  // static const String dontHaveAccount = "Don't have an account? ";
  // static const String alreadyHaveAccount = 'Already have an account? ';

  // ─── Errors ────────────────────────────────────────────────
  static const String connectionTimeoutErrorMessage =
      'Connection timeout. Please check your internet connection.';
  static const String sendTimeoutErrorMessage =
      'Send timeout. Unable to send request. Please try again.';
  static const String receiveTimeoutErrorMessage =
      'Receive timeout. Unable to receive data. Please try again.';
  static const String badCertificateErrorMessage =
      'Bad certificate. Secure connection could not be established.';
  static const String cancelErrorMessage = 'Request was canceled.';
  static const String connectionErrorMessage =
      'Please check your internet connection and try again.';
  static const String unknownErrorMessage =
      'Unexpected Error, Please try again.';
  static const String statusCode500ErrorMessage =
      'Internal server error, Please try later!';

  // ─── General ───────────────────────────────────────────────
  static const String pageNotFound = 'Page Not Found';
  static const String pageNotFoundDescription =
      'The page you are looking for might have been removed or is temporarily unavailable.';
  static const String goBack = 'Go Back';
}
