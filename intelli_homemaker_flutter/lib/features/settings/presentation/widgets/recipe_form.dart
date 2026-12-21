import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../shared/theme/app_colors.dart';
import '../../../../shared/utils/app_image_cache.dart';
import '../../../../shared/utils/app_image_picker.dart';
import '../../../fridge/domain/food_catalog_item.dart';
import '../../data/serverpod_meal_recipe_repository.dart';
import '../../domain/recipe.dart';
import '../../domain/recipe_draft.dart';
import '../../domain/recipe_ingredient.dart';

typedef IngredientCatalogLoader =
    Future<({List<FoodCatalogItem> foods, List<String> units})> Function();

class RecipeForm extends StatefulWidget {
  const RecipeForm({
    super.key,
    this.initialRecipe,
    this.loadIngredientOptions,
    this.requireCatalogSelection = false,
    required this.onClose,
    required this.onSave,
  });

  final Recipe? initialRecipe;
  final IngredientCatalogLoader? loadIngredientOptions;
  final bool requireCatalogSelection;
  final VoidCallback onClose;
  final Future<void> Function(RecipeDraft draft) onSave;

  @override
  State<RecipeForm> createState() => _RecipeFormState();
}

class _IngredientRowController {
  _IngredientRowController({
    this.foodItemId,
    String name = '',
    double quantity = 1.0,
    this.measuringUnitId,
    this.unitName,
  }) : nameController = TextEditingController(text: name),
       quantityController = TextEditingController(
         text: RecipeIngredient.formatQuantity(quantity > 0 ? quantity : 1.0),
       );

  String? foodItemId;
  final TextEditingController nameController;
  final TextEditingController quantityController;
  String? measuringUnitId;
  String? unitName;

  void dispose() {
    nameController.dispose();
    quantityController.dispose();
  }
}

class _RecipeFormState extends State<RecipeForm> {
  static const List<String> _fallbackUnits = [
    'phần',
    'kg',
    'g',
    'quả',
    'hộp',
    'chai',
    'bó',
    'lít',
  ];

  late TextEditingController _nameController;
  late TextEditingController _instructionsController;
  late TextEditingController _prepTimeController;
  final List<_IngredientRowController> _ingredientRows = [];
  List<FoodCatalogItem> _catalogFoods = const [];
  List<String> _availableUnits = _fallbackUnits;
  bool _isLoadingCatalog = false;
  late String _mealType;
  bool _shareWithFamily = false;
  bool _isPublic = false;
  bool _isSubmitting = false;
  String? _errorMessage;
  final ScrollController _scrollController = ScrollController();

  Uint8List? _imageBytes;
  bool _imageChanged = false;
  bool _removeImage = false;

  final List<String> _mealTypes = [
    'Bữa sáng',
    'Bữa trưa',
    'Bữa tối',
    'Ăn vặt',
  ];

  static String _normalizeMealTypeLabel(String? raw) {
    switch (raw?.trim().toLowerCase()) {
      case 'breakfast':
      case 'bữa sáng':
        return 'Bữa sáng';
      case 'lunch':
      case 'bữa trưa':
        return 'Bữa trưa';
      case 'dinner':
      case 'bữa tối':
        return 'Bữa tối';
      case 'snack':
      case 'ăn vặt':
        return 'Ăn vặt';
      default:
        final trimmed = raw?.trim();
        return (trimmed == null || trimmed.isEmpty) ? 'Bữa tối' : trimmed;
    }
  }

  @override
  void initState() {
    super.initState();
    final recipe = widget.initialRecipe;
    _nameController = TextEditingController(text: recipe?.name ?? '');
    _initIngredientRows(recipe);
    _instructionsController = TextEditingController(
      text: recipe?.instructions.join('\n') ?? '',
    );
    _prepTimeController = TextEditingController(
      text: recipe?.prepTimeMinutes != null
          ? recipe!.prepTimeMinutes.toString()
          : '20',
    );
    _mealType = _normalizeMealTypeLabel(recipe?.mealType);
    if (!_mealTypes.contains(_mealType)) {
      _mealTypes.insert(0, _mealType);
    }
    _shareWithFamily = recipe?.familyGroupId != null;
    _isPublic = recipe?.isPublic ?? false;

    if (widget.loadIngredientOptions != null) {
      _isLoadingCatalog = true;
      unawaited(_loadCatalogOptions());
    }

    if (recipe != null) {
      AppImageCache.getMealRecipeImage(recipe.id).then((bytes) {
        if (bytes != null && mounted && !_imageChanged) {
          setState(() {
            _imageBytes = bytes;
          });
        }
      });
    }
  }

  void _initIngredientRows(Recipe? recipe) {
    if (recipe == null) return;
    if (recipe.structuredIngredients.isNotEmpty) {
      for (final ing in recipe.structuredIngredients) {
        _ingredientRows.add(
          _IngredientRowController(
            foodItemId: ing.foodItemId,
            name: ing.name,
            quantity: ing.quantity,
            measuringUnitId: ing.measuringUnitId,
            unitName: ing.unitName,
          ),
        );
      }
      return;
    }
    for (final raw in recipe.ingredients) {
      final cleaned = raw.trim();
      if (cleaned.isEmpty) continue;
      final parsed = ServerpodMealRecipeRepository.parseIngredientEntry(
        cleaned,
      );
      _ingredientRows.add(
        _IngredientRowController(
          name: parsed.name,
          quantity: parsed.quantity,
        ),
      );
    }
  }

  Future<void> _loadCatalogOptions() async {
    try {
      final loaded = await widget.loadIngredientOptions!.call();
      if (!mounted) return;
      setState(() {
        _catalogFoods = loaded.foods;
        if (loaded.units.isNotEmpty) {
          _availableUnits = loaded.units;
        }
        _isLoadingCatalog = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoadingCatalog = false);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    for (final row in _ingredientRows) {
      row.dispose();
    }
    _instructionsController.dispose();
    _prepTimeController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _pickCatalogFood({_IngredientRowController? targetRow}) async {
    if (_catalogFoods.isEmpty &&
        widget.loadIngredientOptions != null &&
        !_isLoadingCatalog) {
      await _loadCatalogOptions();
    }
    if (!mounted) return;

    if (_catalogFoods.isEmpty) {
      if (!widget.requireCatalogSelection) {
        setState(() {
          if (targetRow == null) {
            _ingredientRows.add(_IngredientRowController());
          }
        });
      } else {
        setState(() {
          _errorMessage = 'Danh mục thực phẩm đang trống hoặc chưa tải xong.';
        });
      }
      return;
    }

    var searchQuery = '';
    final picked = await showModalBottomSheet<FoodCatalogItem>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => StatefulBuilder(
        builder: (sheetCtx, setSheetState) {
          final q = searchQuery.trim().toLowerCase();
          final matches = _catalogFoods.where((f) {
            return q.isEmpty ||
                f.name.toLowerCase().contains(q) ||
                f.categoryName.toLowerCase().contains(q);
          }).toList();
          return SafeArea(
            child: Padding(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: MediaQuery.of(sheetCtx).viewInsets.bottom + 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Chọn nguyên liệu từ danh mục',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(sheetCtx),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    autofocus: true,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.search),
                      hintText: 'Tìm thực phẩm (vd: Trứng, Cà chua)...',
                    ),
                    onChanged: (val) => setSheetState(() => searchQuery = val),
                  ),
                  const SizedBox(height: 12),
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.of(sheetCtx).size.height * 0.45,
                    ),
                    child: matches.isEmpty
                        ? const Padding(
                            padding: EdgeInsets.symmetric(vertical: 28),
                            child: Center(
                              child: Text(
                                'Không tìm thấy thực phẩm phù hợp.',
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ),
                          )
                        : ListView.separated(
                            shrinkWrap: true,
                            itemCount: matches.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 6),
                            itemBuilder: (_, index) {
                              final food = matches[index];
                              return ListTile(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  side: const BorderSide(
                                    color: AppColors.outline,
                                  ),
                                ),
                                title: Text(
                                  food.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                subtitle: Text(
                                  '${food.categoryName}${food.unitName != null ? ' · ${food.unitName}' : ''}',
                                ),
                                trailing: const Icon(
                                  Icons.add_circle_outline,
                                  color: AppColors.primary,
                                ),
                                onTap: () => Navigator.pop(sheetCtx, food),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );

    if (picked == null || !mounted) return;
    setState(() {
      if (targetRow != null) {
        targetRow.foodItemId = picked.id;
        targetRow.nameController.text = picked.name;
        if ((targetRow.unitName == null || targetRow.unitName!.isEmpty) &&
            picked.unitName != null &&
            picked.unitName!.isNotEmpty) {
          targetRow.unitName = picked.unitName;
        }
      } else {
        _ingredientRows.add(
          _IngredientRowController(
            foodItemId: picked.id,
            name: picked.name,
            quantity: 1.0,
            unitName: picked.unitName,
          ),
        );
      }
    });
  }

  void _showError(String message) {
    setState(() => _errorMessage = message);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  Future<void> _submit() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      _showError('Vui lòng nhập tên công thức');
      return;
    }

    final prepTime = int.tryParse(_prepTimeController.text.trim());

    final structuredIngredients = <RecipeIngredient>[];
    for (final row in _ingredientRows) {
      final ingName = row.nameController.text.trim();
      if (ingName.isEmpty) {
        if (widget.requireCatalogSelection) {
          _showError('Vui lòng chọn thực phẩm cho từng nguyên liệu');
          return;
        }
        continue;
      }
      final qty = RecipeIngredient.parseQuantity(row.quantityController.text);
      if (qty == null) {
        _showError('Số lượng của "$ingName" phải lớn hơn 0 (vd: 2 hoặc 1,5)');
        return;
      }
      structuredIngredients.add(
        RecipeIngredient(
          foodItemId: row.foodItemId,
          name: ingName,
          quantity: qty,
          measuringUnitId: row.measuringUnitId,
          unitName: (row.unitName?.trim().isEmpty ?? true)
              ? null
              : row.unitName!.trim(),
        ),
      );
    }

    if (widget.requireCatalogSelection && structuredIngredients.isEmpty) {
      _showError('Vui lòng thêm ít nhất một nguyên liệu');
      return;
    }

    final ingredients = structuredIngredients
        .map((e) => e.displayLabel)
        .toList();

    final instructions = _instructionsController.text
        .split('\n')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    try {
      final draft = RecipeDraft(
        name: name,
        mealType: _mealType,
        prepTimeMinutes: prepTime,
        ingredients: ingredients,
        structuredIngredients: structuredIngredients,
        instructions: instructions,
        imageAsset: widget.initialRecipe?.imageAsset,
        imageBytes: _imageChanged && !_removeImage ? _imageBytes : null,
        removeImage: _removeImage,
        lastUsed: widget.initialRecipe?.lastUsed ?? 'Vừa lưu',
        shareWithFamily: _shareWithFamily,
        isPublic: _isPublic,
      );
      await widget.onSave(draft);
    } catch (e) {
      if (mounted) {
        _showError('Không thể lưu công thức: $e');
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isUpdate = widget.initialRecipe != null;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          controller: _scrollController,
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.outline,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    isUpdate ? 'Sửa công thức' : 'Thêm công thức',
                    style: const TextStyle(
                      fontSize: 21.5,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  IconButton(
                    onPressed: widget.onClose,
                    icon: const Icon(Icons.close, size: 20),
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.surfaceVariant,
                    ),
                  ),
                ],
              ),
              if (_errorMessage != null) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.dangerContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.error_outline,
                        size: 18,
                        color: AppColors.danger,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _errorMessage!,
                          style: const TextStyle(
                            color: AppColors.danger,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 20),
              const Text(
                'Tên công thức',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _nameController,
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'Ví dụ: Lemon risotto',
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Ảnh món ăn',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: () async {
                  final bytes = await showImagePickerDialog(
                    context,
                    title: 'Chọn ảnh món ăn',
                  );
                  if (bytes != null && mounted) {
                    setState(() {
                      _imageBytes = bytes;
                      _imageChanged = true;
                      _removeImage = false;
                    });
                  }
                },
                child: _imageBytes != null
                    ? Stack(
                        alignment: Alignment.topRight,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.memory(
                              _imageBytes!,
                              height: 140,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            top: 8,
                            right: 8,
                            child: CircleAvatar(
                              radius: 16,
                              backgroundColor: Colors.black54,
                              child: IconButton(
                                padding: EdgeInsets.zero,
                                iconSize: 18,
                                icon: const Icon(
                                  Icons.close,
                                  color: Colors.white,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _imageBytes = null;
                                    _imageChanged = true;
                                    _removeImage = true;
                                  });
                                },
                              ),
                            ),
                          ),
                        ],
                      )
                    : Container(
                        height: 90,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: AppColors.primaryContainer.withValues(
                            alpha: 0.3,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: AppColors.primary.withValues(alpha: 0.5),
                            width: 1.5,
                          ),
                        ),
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.add_photo_alternate_outlined,
                              color: AppColors.primary,
                              size: 28,
                            ),
                            SizedBox(height: 6),
                            Text(
                              'Tải ảnh món ăn lên',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Loại bữa ăn',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        DropdownButtonFormField<String>(
                          initialValue: _mealType,
                          items: _mealTypes
                              .map(
                                (e) =>
                                    DropdownMenuItem(value: e, child: Text(e)),
                              )
                              .toList(),
                          onChanged: (val) {
                            if (val != null) {
                              setState(() => _mealType = val);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Thời gian (phút)',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _prepTimeController,
                          keyboardType: TextInputType.number,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Nguyên liệu',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                  ),
                  if (_isLoadingCatalog)
                    const SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              if (_ingredientRows.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceVariant.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.outline),
                  ),
                  child: const Text(
                    'Chưa có nguyên liệu nào. Bấm "Thêm nguyên liệu" bên dưới để chọn thực phẩm, số lượng và đơn vị.',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                )
              else
                Column(
                  children: [
                    for (var i = 0; i < _ingredientRows.length; i++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: _buildIngredientRow(i),
                      ),
                  ],
                ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () => _pickCatalogFood(),
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Thêm nguyên liệu'),
              ),
              const SizedBox(height: 16),
              const Text(
                'Các bước thực hiện (mỗi dòng một bước)',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _instructionsController,
                maxLines: 4,
                decoration: const InputDecoration(
                  hintText: 'Đảo gạo trên chảo\nThêm nước dùng\nTrộn phô mai',
                ),
              ),
              const SizedBox(height: 12),
              Material(
                color: Colors.transparent,
                child: Column(
                  children: [
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Chia sẻ với gia đình'),
                      subtitle: const Text(
                        'Thành viên trong nhóm gia đình hiện tại đều xem được',
                      ),
                      value: _shareWithFamily,
                      activeTrackColor: AppColors.primary,
                      onChanged: (value) =>
                          setState(() => _shareWithFamily = value),
                    ),
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Công khai cho cộng đồng'),
                      subtitle: const Text(
                        'Hiển thị trong mục Khám phá công thức',
                      ),
                      value: _isPublic,
                      activeTrackColor: AppColors.primary,
                      onChanged: (value) => setState(() => _isPublic = value),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _isSubmitting ? null : _submit,
                  child: _isSubmitting
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.onPrimary,
                          ),
                        )
                      : Text(isUpdate ? 'Lưu thay đổi' : 'Lưu công thức'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIngredientRow(int index) {
    final row = _ingredientRows[index];
    final currentUnit = row.unitName?.trim() ?? '';
    final unitOptions = <String>[
      '',
      ...{
        ..._availableUnits,
        if (currentUnit.isNotEmpty) currentUnit,
      },
    ];
    final canPickCatalog =
        widget.requireCatalogSelection || _catalogFoods.isNotEmpty;

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.outline),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: canPickCatalog
                    ? InkWell(
                        onTap: () => _pickCatalogFood(targetRow: row),
                        borderRadius: BorderRadius.circular(10),
                        child: InputDecorator(
                          decoration: const InputDecoration(
                            labelText: 'Thực phẩm',
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            suffixIcon: Icon(Icons.search, size: 18),
                          ),
                          child: Text(
                            row.nameController.text.trim().isEmpty
                                ? 'Chọn thực phẩm'
                                : row.nameController.text.trim(),
                            style: TextStyle(
                              fontSize: 14,
                              color: row.nameController.text.trim().isEmpty
                                  ? AppColors.textSecondary
                                  : AppColors.textPrimary,
                            ),
                          ),
                        ),
                      )
                    : TextFormField(
                        controller: row.nameController,
                        decoration: const InputDecoration(
                          labelText: 'Thực phẩm',
                          hintText: 'Ví dụ: Trứng gà',
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                        ),
                      ),
              ),
              const SizedBox(width: 6),
              IconButton(
                tooltip: 'Xóa nguyên liệu',
                onPressed: () {
                  setState(() {
                    final removed = _ingredientRows.removeAt(index);
                    removed.dispose();
                  });
                },
                icon: const Icon(
                  Icons.delete_outline,
                  color: AppColors.danger,
                  size: 20,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              SizedBox(
                width: 110,
                child: TextFormField(
                  controller: row.quantityController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                  ],
                  decoration: const InputDecoration(
                    labelText: 'Số lượng',
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: currentUnit,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Đơn vị',
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                  ),
                  items: unitOptions
                      .map(
                        (u) => DropdownMenuItem<String>(
                          value: u,
                          child: Text(
                            u.isEmpty ? 'Không chọn' : u,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      row.unitName = (value == null || value.isEmpty)
                          ? null
                          : value;
                      row.measuringUnitId = null;
                    });
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
