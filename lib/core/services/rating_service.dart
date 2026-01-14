import 'package:in_app_review/in_app_review.dart';

/// Service for requesting app ratings
class RatingService {
  final InAppReview _inAppReview = InAppReview.instance;

  /// Request the user to rate the app
  Future<void> requestReview() async {
    try {
      if (await _inAppReview.isAvailable()) {
        await _inAppReview.requestReview();
      }
    } catch (e) {
      // Silently fail if review request fails
    }
  }

  /// Open the app store page for rating
  Future<void> openStoreListing() async {
    try {
      await _inAppReview.openStoreListing(
        appStoreId: '', // Add iOS App Store ID when available
      );
    } catch (e) {
      // Silently fail if opening store fails
    }
  }
}
