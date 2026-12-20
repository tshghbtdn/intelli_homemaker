import 'dart:async';

import 'package:flutter/material.dart';
import '../../../../app/app_theme.dart';
import '../../application/fridge_controller.dart';
import '../../domain/food_catalog_item.dart';
import '../../domain/fridge_item.dart';
import 'food_icon.dart';

class CatalogFoodPickerSheet extends StatefulWidget {
  const CatalogFoodPickerSheet({
    super.key,
    required this.controller,
    required this.onSelectFood,
    this.onSelectExistingItemForEdit,
  });

  final FridgeController controller;
  final ValueChanged<FoodCatalogItem> onSelectFood;
  final ValueChanged<FridgeItem>? onSelectExistingItemForEdit;

  @override
  State<CatalogFoodPickerSheet> createState() => _CatalogFoodPickerSheetState();
}

class _CatalogFoodPickerSheetState extends State<CatalogFoodPickerSheet> {
  String _searchQuery = '';
  String? _selectedCategory;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        unawaited(widget.controller.refreshCatalog());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final catalogFoods = widget.controller.catalogFoods;
        final existingFoodIds = widget.controller.items
            .map((item) => item.foodId)
            .toSet();

        // Hợp nhất danh mục từ server và từ danh sách thực phẩm hiện có.
        final categories = <String>{...widget.controller.categories};
        for (final food in catalogFoods) {
          if (food.categoryName.trim().isNotEmpty) {
            categories.add(food.categoryName.trim());
          }
        }

        final query = _searchQuery.trim().toLowerCase();
        final filtered = catalogFoods.where((food) {
          final matchesQuery =
              query.isEmpty ||
              food.name.toLowerCase().contains(query) ||
              food.categoryName.toLowerCase().contains(query);
          final matchesCategory =
              _selectedCategory == null ||
              food.categoryName == _selectedCategory;
          return matchesQuery && matchesCategory;
        }).toList();

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (widget.controller.isRefreshingCatalog)
                  const Padding(
                    padding: EdgeInsets.only(bottom: 8),
                    child: LinearProgressIndicator(minHeight: 2),
                  ),
                // Handle bar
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
                const SizedBox(height: 12),
                // Header
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Chọn thực phẩm',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                // Search field
                TextField(
                  decoration: InputDecoration(
                    hintText: widget.controller.isUsingServerCatalog
                        ? 'Tìm trong danh mục thực phẩm'
                        : 'Tìm trong danh mục thực phẩm',
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  onChanged: (val) {
                    setState(() {
                      _searchQuery = val;
                    });
                  },
                ),
                const SizedBox(height: 10),
                // Categories chip row
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      ChoiceChip(
                        label: const Text('Tất cả'),
                        selected: _selectedCategory == null,
                        onSelected: (selected) {
                          if (selected) {
                            setState(() {
                              _selectedCategory = null;
                            });
                          }
                        },
                      ),
                      const SizedBox(width: 8),
                      ...categories.map((cat) {
                        final isSel = _selectedCategory == cat;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(cat),
                            selected: isSel,
                            onSelected: (selected) {
                              setState(() {
                                _selectedCategory = selected ? cat : null;
                              });
                            },
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                // Food items list
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(context).size.height * 0.45,
                  ),
                  child: filtered.isEmpty
                      ? const Padding(
                          padding: EdgeInsets.symmetric(vertical: 32),
                          child: Center(
                            child: Text(
                              'Chưa có trong danh mục — nhờ admin thêm',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                        )
                      : ListView.separated(
                          shrinkWrap: true,
                          itemCount: filtered.length,
                          separatorBuilder: (_, _) => const SizedBox(height: 8),
                          itemBuilder: (context, index) {
                            final food = filtered[index];
                            final alreadyInFridge = existingFoodIds.contains(
                              food.id,
                            );

                            return Material(
                              color: AppColors.surface,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                                side: const BorderSide(
                                  color: AppColors.outline,
                                ),
                              ),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(16),
                                onTap: () {
                                  widget.onSelectFood(food);
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Row(
                                    children: [
                                      FoodIcon(
                                        iconKey: food.iconKey,
                                        foodId: food.id,
                                        size: 24,
                                        containerSize: 44,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              food.name,
                                              style: const TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w700,
                                                color: AppColors.textPrimary,
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              '${food.categoryName}${food.unitName != null ? ' · ${food.unitName}' : ''}',
                                              style: const TextStyle(
                                                fontSize: 12,
                                                color: AppColors.textSecondary,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      if (alreadyInFridge)
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.primaryContainer,
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          child: const Text(
                                            'Đã có · Cộng thêm',
                                            style: TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w600,
                                              color: AppColors.primary,
                                            ),
                                          ),
                                        )
                                      else
                                        const Icon(
                                          Icons.add_circle_outline_rounded,
                                          color: AppColors.primary,
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
