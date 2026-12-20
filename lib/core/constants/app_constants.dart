/// Shared application-wide constants for SnapPose AI.
class AppConstants {
  AppConstants._();

  // Brand & Copy
  static const String appName = 'SnapPose AI';
  static const String brandPrefix = 'SnapPose ';
  static const String brandSuffix = 'AI';
  static const String brandWordmark = 'snappose';
  static const String appTagline = 'Pose better. Post faster.';

  // Asset Paths
  static const String logoAssetPath = 'assets/images/logo.png';

  // Timings
  static const Duration splashDuration = Duration(seconds: 2);
  static const Duration splashTransitionDuration = Duration(milliseconds: 300);

  // Guide Walkthrough (MIM-11)
  static const int guideTotalSteps = 4;
  static const String guideStepPrefix = 'Step';
  static const String guideStepConnector = 'of';
  static const String guideSkipLabel = 'Skip';
  static const String guideNextLabel = 'Next';
  static const String guideGotItLabel = 'Got it';

  static const String guidePoseTitle = 'Follow the pose';
  static const String guidePoseDescription =
      'Match the outline to get the shot.';

  static const String guideShutterTitle = 'Take the photo';
  static const String guideShutterDescription = 'Tap when your pose lines up.';

  static const String guideSaveTitle = 'Save your photo';
  static const String guideSaveDescription =
      'Keep it in your gallery with one tap.';

  static const String guideShareTitle = 'Instant Dispatch';
  static const String guideShareDescription =
      'Share your caption and hashtags in one tap.';

  // Guide Walkthrough Mock Background Context
  static const String guideYourPhotoTitle = 'Your photo';
  static const String guideSavedBannerText = 'Photo saved to gallery';
  static const String guideSaveActionLabel = 'Save';
  static const String guideEditPromptActionLabel = 'Edit prompt';
  static const String guideDiscardActionLabel = 'Discard';
  static const String guideWriteCaptionTitle = 'Write caption';
  static const String guideCaptionCountHint = '13 of 20 left';
  static const String guidePromptInputHint = 'Add a prompt hint...';
  static const String guidePlatformHeading = 'PLATFORM';
  static const String guideToneHeading = 'TONE';
  static const String guideShareOptionsHeading = 'SHARE OPTIONS';
  static const String guidePlatformInstagram = 'Instagram';
  static const String guidePlatformTikTok = 'TikTok';
  static const String guidePlatformLinkedIn = 'LinkedIn';
  static const String guidePlatformFacebook = 'Facebook';
  static const String guideToneCasual = 'Casual';
  static const String guideToneProfessional = 'Professional';
  static const String guideToneFunny = 'Funny';
  static const String guideToneAesthetic = 'Aesthetic';
  static const String guideSampleCaption =
      'Chasing the last bit of golden hour light before the city slows down.';
  static const String guideSampleHashtagGoldenHour = '#GoldenHour';
  static const String guideSampleHashtagCityStrolls = '#CityStrolls';
  static const String guideSampleHashtagWeekend = '#WeekendMood';
  static const String guideIncludeCaptionLabel = 'Include caption';
  static const String guideIncludeHashtagsLabel = 'Include hashtags';

  static String guideStepLabel(int stepNumber) =>
      '$guideStepPrefix $stepNumber $guideStepConnector $guideTotalSteps';

  // Sign In Screen (MIM-12)
  static const String signInWelcomeTitle = 'Welcome back';
  static const String signInSubtitle = 'Sign in to continue posing.';
  static const String signInTabLabel = 'Sign in';
  static const String createAccountTabLabel = 'Create account';
  static const String emailFieldLabel = 'Email';
  static const String emailFieldHint = 'you@example.com';
  static const String passwordFieldLabel = 'Password';
  static const String passwordFieldHint = 'Enter your password';
  static const String forgotPasswordLabel = 'Forgot password?';
  static const String signInButtonLabel = 'Sign in';
  static const String authOrDividerLabel = 'OR';
  static const String continueWithGoogleLabel = 'Continue with Google';
  static const String newHerePromptLabel = 'New here?';
  static const String createAccountLinkLabel = 'Create account';

  // Create Account Screen (MIM-13)
  static const String createAccountHeadline = 'Create your account';
  static const String createAccountSubtitle = 'Pose better and post faster.';
  static const String fullNameFieldLabel = 'Full name';
  static const String fullNameFieldHint = 'e.g. Jane Doe';
  static const String createPasswordFieldHint = 'Create a password';
  static const String confirmPasswordFieldLabel = 'Confirm password';
  static const String confirmPasswordFieldHint = 'Re-enter password';
  static const String termsCheckboxLabel = 'I agree to the ';
  static const String termsLinkLabel = 'Terms';
  static const String termsAndLabel = ' and ';
  static const String privacyLinkLabel = 'Privacy notice';
  static const String createAccountButtonLabel = 'Create account';
  static const String alreadyHaveAccountPrompt = 'Already have an account?';
  static const String signInLinkLabel = 'Sign in';

  // Share preview sheet (MIM-25)
  static const String sharePreviewCancelLabel = 'Cancel';
  static String sharePreviewTitle(String platform) => 'Share to $platform';
  static String sharePreviewOpenLabel(String platform) => 'Open $platform';
}
