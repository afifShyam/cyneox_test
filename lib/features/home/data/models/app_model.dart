import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_model.freezed.dart';
part 'app_model.g.dart';

@freezed
sealed class AppModel with _$AppModel {
  const factory AppModel({
    required String name,
    required String description,
    required double rating,
    required int totalReviews,
    required String ageRating,
    required String category,
    required String developer,
    String? longDescription,
    List<PreviewCard>? previewCards,

    required int startGradient,
    required int endGradient,

    /// ✅ New fields for store links
    String? appStoreUrl,
    String? playStoreUrl,
    // New fields
    required String size, // e.g. "42MB"
    required String iconPath, // path to asset icon
  }) = _AppModel;

  factory AppModel.fromJson(Map<String, dynamic> json) =>
      _$AppModelFromJson(json);
}

@freezed
sealed class PreviewCard with _$PreviewCard {
  const factory PreviewCard({
    required String title,
    required String subtitle,
    String? buttonText,
    String? icon, // store IconData as string (e.g. "pets")
  }) = _PreviewCard;

  factory PreviewCard.fromJson(Map<String, dynamic> json) =>
      _$PreviewCardFromJson(json);
}
