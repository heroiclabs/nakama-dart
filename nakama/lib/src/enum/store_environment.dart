import 'package:freezed_annotation/freezed_annotation.dart';

/// Environment where a purchase/subscription took place.
enum StoreEnvironment {
  /// Unknown environment.
  @JsonValue(0)
  unknown,

  /// Sandbox/test environment.
  @JsonValue(1)
  sandbox,

  /// Production environment.
  @JsonValue(2)
  production,
}
