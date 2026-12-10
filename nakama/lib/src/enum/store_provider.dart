import 'package:freezed_annotation/freezed_annotation.dart';

/// Validation Provider used to validate an in-app purchase.
enum StoreProvider {
  /// Apple App Store
  @JsonValue(0)
  appleAppStore,

  /// Google Play Store
  @JsonValue(1)
  googlePlayStore,

  /// Huawei App Gallery
  @JsonValue(2)
  huaweiAppGallery,

  /// Facebook Instant Store
  @JsonValue(3)
  facebookInstantStore,

  /// Samsung Galaxy Store
  @JsonValue(4)
  samsungGalaxyStore,
}
