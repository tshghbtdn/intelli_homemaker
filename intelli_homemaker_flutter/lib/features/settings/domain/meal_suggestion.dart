import 'recipe.dart';

/// Cách sắp xếp danh sách gợi ý món ăn, khớp với `MealSuggestionSort` phía
/// server (lib/src/models/meal_suggestion_sort.spy.yaml).
enum MealSuggestionSortOption {
  /// Ưu tiên công thức vừa khớp nhiều nguyên liệu vừa dùng thực phẩm sắp hết hạn.
  smart,

  /// Ưu tiên công thức dùng được thực phẩm sắp hết hạn nhất.
  expiringFirst,

  /// Ưu tiên công thức khớp nhiều nguyên liệu sẵn có nhất.
  matchRatio,
}

/// Phạm vi công thức dùng để gợi ý, khớp với `MealSuggestionRange` phía
/// server (lib/src/models/meal_suggestion_range.spy.yaml).
enum MealSuggestionRangeOption {
  /// Công thức của tôi (đã bookmark) + công thức công khai.
  all,

  /// Chỉ công thức đã bookmark của tôi.
  personal,

  /// Chỉ công thức công khai từ cộng đồng.
  publicOnly,
}

/// Một công thức được gợi ý kèm mức độ phù hợp với thực phẩm hiện có trong
/// tủ lạnh của gia đình.
class MealSuggestion {
  const MealSuggestion({
    required this.recipe,
    required this.score,
    required this.matchRatio,
    required this.expiryScore,
    this.missingIngredientNames = const [],
  });

  final Recipe recipe;

  /// Điểm tổng hợp dùng để sắp xếp (ý nghĩa phụ thuộc [MealSuggestionSortOption]
  /// đã chọn khi gọi gợi ý).
  final double score;

  /// Tỉ lệ nguyên liệu công thức đã có sẵn trong tủ lạnh (0..1).
  final double matchRatio;

  /// Điểm trung bình mức ưu tiên hết hạn của các nguyên liệu công thức đang
  /// có sẵn (mỗi nguyên liệu server chấm 0, 1 hoặc 3 tuỳ số ngày còn lại nên
  /// giá trị trung bình này không giới hạn 0..1, có thể lên tới 3). Càng cao
  /// càng nên nấu sớm để tránh lãng phí.
  final double expiryScore;

  /// Tên các nguyên liệu công thức cần nhưng chưa có trong tủ lạnh.
  final List<String> missingIngredientNames;

  /// Tỉ lệ khớp hiển thị dạng phần trăm, làm tròn.
  int get matchPercent => (matchRatio.clamp(0, 1) * 100).round();
}
