import 'package:flutter/material.dart';

import '../../../shared/theme/app_colors.dart';
import '../../../shared/theme/app_tokens.dart';
import '../application/recipes_controller.dart';
import '../domain/meal_suggestion.dart';
import '../domain/recipe.dart';
import 'recipe_detail_screen.dart';

/// Màn hình gợi ý món ăn dựa trên thực phẩm hiện có trong tủ lạnh của gia
/// đình, đáp ứng yêu cầu "Đề xuất món ăn" / "Gợi ý món ăn từ thực phẩm sẵn
/// có" trong đề bài.
class MealSuggestionsScreen extends StatefulWidget {
  const MealSuggestionsScreen({super.key, required this.recipesController});

  final RecipesController recipesController;

  @override
  State<MealSuggestionsScreen> createState() => _MealSuggestionsScreenState();
}

class _MealSuggestionsScreenState extends State<MealSuggestionsScreen> {
  MealSuggestionSortOption _sort = MealSuggestionSortOption.smart;

  @override
  void initState() {
    super.initState();
    widget.recipesController.loadSuggestions(sort: _sort);
  }

  void _changeSort(MealSuggestionSortOption sort) {
    setState(() => _sort = sort);
    widget.recipesController.loadSuggestions(sort: sort);
  }

  void _openRecipe(Recipe recipe) {
    widget.recipesController.selectRecipe(recipe.id);
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => RecipeDetailScreen(
          recipe: recipe,
          recipesController: widget.recipesController,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gợi ý món ăn'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: AppSpacing.page.copyWith(
                top: AppSpacing.sm,
                bottom: AppSpacing.xs,
              ),
              child: SizedBox(
                width: double.infinity,
                child: SegmentedButton<MealSuggestionSortOption>(
                  segments: const [
                    ButtonSegment(
                      value: MealSuggestionSortOption.smart,
                      label: Text('Thông minh'),
                      icon: Icon(Icons.auto_awesome, size: 16),
                    ),
                    ButtonSegment(
                      value: MealSuggestionSortOption.expiringFirst,
                      label: Text('Sắp hết hạn'),
                      icon: Icon(Icons.schedule, size: 16),
                    ),
                    ButtonSegment(
                      value: MealSuggestionSortOption.matchRatio,
                      label: Text('Khớp nhiều nhất'),
                      icon: Icon(Icons.checklist, size: 16),
                    ),
                  ],
                  selected: {_sort},
                  onSelectionChanged: (selection) =>
                      _changeSort(selection.first),
                ),
              ),
            ),
            Expanded(
              child: ListenableBuilder(
                listenable: widget.recipesController,
                builder: (context, _) => _buildBody(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody() {
    final controller = widget.recipesController;

    if (controller.isLoadingSuggestions && controller.suggestions.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (controller.suggestionsError != null &&
        controller.suggestions.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.error_outline,
                size: 48,
                color: AppColors.textSecondary,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                controller.suggestionsError!,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.md),
              OutlinedButton(
                onPressed: controller.retrySuggestions,
                child: const Text('Thử lại'),
              ),
            ],
          ),
        ),
      );
    }

    if (controller.suggestions.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.ramen_dining_outlined,
                size: 48,
                color: AppColors.textSecondary,
              ),
              SizedBox(height: AppSpacing.md),
              Text(
                'Chưa có món nào phù hợp với thực phẩm hiện có trong tủ lạnh.\n'
                'Thêm thực phẩm vào tủ lạnh hoặc lưu thêm công thức để xem gợi ý.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.sm,
        AppSpacing.md,
        AppSpacing.xl,
      ),
      itemCount: controller.suggestions.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (context, index) {
        final suggestion = controller.suggestions[index];
        return _SuggestionTile(
          suggestion: suggestion,
          onTap: () => _openRecipe(suggestion.recipe),
        );
      },
    );
  }
}

class _SuggestionTile extends StatelessWidget {
  const _SuggestionTile({required this.suggestion, required this.onTap});

  final MealSuggestion suggestion;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final recipe = suggestion.recipe;
    final missing = suggestion.missingIngredientNames;

    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _MatchBadge(percent: suggestion.matchPercent),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      recipe.name,
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      recipe.mealType,
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (missing.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Thiếu: ${missing.join(', ')}',
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: AppColors.textSecondary,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ] else ...[
                      const SizedBox(height: 4),
                      const Text(
                        'Đã đủ nguyên liệu trong tủ lạnh',
                        style: TextStyle(
                          fontSize: 12.5,
                          color: AppColors.success,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MatchBadge extends StatelessWidget {
  const _MatchBadge({required this.percent});

  final int percent;

  @override
  Widget build(BuildContext context) {
    final color = percent >= 80
        ? AppColors.success
        : percent >= 50
        ? AppColors.primary
        : AppColors.textSecondary;
    return Container(
      width: 48,
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        shape: BoxShape.circle,
      ),
      child: Text(
        '$percent%',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }
}
