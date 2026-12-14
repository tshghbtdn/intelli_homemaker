import 'package:flutter/material.dart';

import '../../settings/application/recipes_controller.dart';
import '../../settings/domain/recipe.dart';
import '../../settings/presentation/meal_suggestions_screen.dart';
import '../../settings/presentation/recipe_detail_screen.dart';
import '../../settings/presentation/widgets/recipe_card.dart';
import '../../settings/presentation/widgets/recipe_form.dart';
import '../../../shared/theme/app_colors.dart';
import '../../../shared/theme/app_tokens.dart';
import '../../../shared/widgets/user_avatar.dart';
import 'explore_recipes_screen.dart';

class RecipeLibraryScreen extends StatefulWidget {
  const RecipeLibraryScreen({super.key, required this.recipesController});

  final RecipesController recipesController;

  @override
  State<RecipeLibraryScreen> createState() => _RecipeLibraryScreenState();
}

class _RecipeLibraryScreenState extends State<RecipeLibraryScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openAddRecipe() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => RecipeForm(
        loadIngredientOptions: widget.recipesController.loadIngredientOptions,
        requireCatalogSelection: widget.recipesController.isUsingServerpod,
        onClose: () => Navigator.pop(sheetContext),
        onSave: (draft) async {
          try {
            await widget.recipesController.addRecipe(draft);
            if (sheetContext.mounted) Navigator.pop(sheetContext);
          } on RecipeImageSyncException catch (e) {
            if (sheetContext.mounted) Navigator.pop(sheetContext);
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(e.message)),
              );
            }
          } catch (e) {
            final msg = e is UnsupportedError
                ? (e.message ?? 'Server chưa hỗ trợ tạo công thức.')
                : 'Không thể tạo công thức: $e';
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(msg)),
              );
            }
          }
        },
      ),
    );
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

  void _openExplore() {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => ExploreRecipesScreen(
          recipesController: widget.recipesController,
        ),
      ),
    );
  }

  void _openSuggestions() {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => MealSuggestionsScreen(
          recipesController: widget.recipesController,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.recipesController,
      builder: (context, _) {
        final recipes = widget.recipesController.recipes.where((recipe) {
          final query = _query.trim().toLowerCase();
          return query.isEmpty ||
              recipe.name.toLowerCase().contains(query) ||
              recipe.mealType.toLowerCase().contains(query);
        }).toList();

        return Scaffold(
          appBar: AppBar(
            title: const Text('Chia sẻ & công thức'),
            actions: const [
              Padding(
                padding: EdgeInsets.only(right: AppSpacing.md),
                child: UserAvatar(
                  isCurrentUser: true,
                  radius: 18,
                  backgroundColor: AppColors.primaryContainer,
                  foregroundColor: AppColors.primary,
                ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: _openAddRecipe,
            icon: const Icon(Icons.add),
            label: const Text('Tạo công thức'),
          ),
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.md,
                    AppSpacing.sm,
                    AppSpacing.md,
                    0,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: FilledButton.tonalIcon(
                          onPressed: _openExplore,
                          icon: const Icon(Icons.explore_outlined),
                          label: const Text(
                            'Khám phá công thức',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          style: FilledButton.styleFrom(
                            minimumSize: const Size.fromHeight(48),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: FilledButton.tonalIcon(
                          onPressed: _openSuggestions,
                          icon: const Icon(Icons.auto_awesome_outlined),
                          label: const Text(
                            'Gợi ý từ tủ lạnh',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          style: FilledButton.styleFrom(
                            minimumSize: const Size.fromHeight(48),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: AppSpacing.page.copyWith(
                    top: AppSpacing.sm,
                    bottom: AppSpacing.xs,
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) => setState(() => _query = value),
                    textInputAction: TextInputAction.search,
                    decoration: InputDecoration(
                      labelText: 'Tìm công thức',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: _query.isEmpty
                          ? null
                          : IconButton(
                              tooltip: 'Xóa tìm kiếm',
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _query = '');
                              },
                              icon: const Icon(Icons.close),
                            ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.xs,
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<RecipeScope>(
                      segments: const [
                        ButtonSegment<RecipeScope>(
                          value: RecipeScope.mine,
                          label: Text('Của tôi'),
                          icon: Icon(Icons.person_outline, size: 18),
                        ),
                        ButtonSegment<RecipeScope>(
                          value: RecipeScope.family,
                          label: Text('Gia đình'),
                          icon: Icon(Icons.group_outlined, size: 18),
                        ),
                        ButtonSegment<RecipeScope>(
                          value: RecipeScope.saved,
                          label: Text('Đã lưu'),
                          icon: Icon(Icons.bookmark_border, size: 18),
                        ),
                      ],
                      selected: {widget.recipesController.currentScope},
                      onSelectionChanged: (newSelection) {
                        widget.recipesController.setScope(newSelection.first);
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: _buildContent(recipes),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildContent(List<Recipe> recipes) {
    final controller = widget.recipesController;
    if (controller.isLoading && controller.recipes.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (controller.errorMessage != null && controller.recipes.isEmpty) {
      return _LibraryMessage(
        icon: Icons.error_outline,
        message: controller.errorMessage!,
        actionLabel: 'Thử lại',
        onAction: controller.retry,
      );
    }
    if (recipes.isEmpty) {
      String emptyMsg;
      if (_query.isNotEmpty) {
        emptyMsg = 'Không tìm thấy công thức phù hợp.';
      } else {
        switch (controller.currentScope) {
          case RecipeScope.mine:
            emptyMsg = 'Bạn chưa tạo công thức nào.';
            break;
          case RecipeScope.family:
            emptyMsg = 'Gia đình chưa chia sẻ món ăn nào.';
            break;
          case RecipeScope.saved:
            emptyMsg = 'Chưa có công thức đã lưu nào.';
            break;
        }
      }

      return _LibraryMessage(
        icon: Icons.restaurant_menu_outlined,
        message: emptyMsg,
        actionLabel:
            _query.isEmpty && controller.currentScope == RecipeScope.mine
            ? 'Tạo công thức'
            : null,
        onAction: _query.isEmpty ? _openAddRecipe : null,
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = width >= 900
            ? 4
            : width >= 600
            ? 3
            : 2;
        return GridView.builder(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.sm,
            AppSpacing.md,
            96,
          ),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: AppSpacing.sm,
            mainAxisSpacing: AppSpacing.sm,
            childAspectRatio: width < 380 ? 0.66 : 0.72,
          ),
          itemCount: recipes.length,
          itemBuilder: (context, index) => RecipeCard(
            recipe: recipes[index],
            onTap: () => _openRecipe(recipes[index]),
          ),
        );
      },
    );
  }
}

class _LibraryMessage extends StatelessWidget {
  const _LibraryMessage({
    required this.icon,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 48, color: AppColors.textSecondary),
          const SizedBox(height: AppSpacing.md),
          Text(message, textAlign: TextAlign.center),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: AppSpacing.md),
            OutlinedButton(onPressed: onAction, child: Text(actionLabel!)),
          ],
        ],
      ),
    ),
  );
}
