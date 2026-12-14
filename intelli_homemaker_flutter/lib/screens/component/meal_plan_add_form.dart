import 'package:flutter/material.dart';
import '../../shared/theme/app_colors.dart';
import '../mock/meal_plan_model.dart';

class AddDishForm extends StatelessWidget {
  final String mealType; // 'Breakfast', 'Lunch', 'Dinner'
  final List<Dish> availableDishes;
  final List<String>
  currentPlannedDishIds; // ID các món đã thêm vào bữa này rồi
  final Function(Dish) onDishSelected;
  final VoidCallback onClose;

  const AddDishForm({
    super.key,
    required this.mealType,
    required this.availableDishes,
    required this.currentPlannedDishIds,
    required this.onDishSelected,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    // Sắp xếp theo Suggested
    final sortedDishes = List<Dish>.from(availableDishes)
      ..sort((a, b) {
        if (a.mealType == mealType && b.mealType != mealType) return -1;
        if (a.mealType != mealType && b.mealType == mealType) return 1;
        return 0;
      });

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.8,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.outline,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Select dish · $mealType',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              IconButton(
                onPressed: onClose,
                icon: const Icon(Icons.close, size: 20),
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.surfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Danh sách món
          Expanded(
            child: ListView.separated(
              itemCount: sortedDishes.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final dish = sortedDishes[index];
                final isAdded = currentPlannedDishIds.contains(dish.id);
                final isSuggested = dish.mealType == mealType && !isAdded;

                return InkWell(
                  onTap: isAdded ? null : () => onDishSelected(dish),
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: isAdded
                            ? AppColors.outline.withOpacity(0.5)
                            : AppColors.outline,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Opacity(
                          opacity: isAdded ? 0.5 : 1.0,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              dish.imageUrl,
                              width: 56,
                              height: 56,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Opacity(
                            opacity: isAdded ? 0.5 : 1.0,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  dish.name,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${dish.mealType} · ${dish.time}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (isAdded)
                          const Text(
                            'Added',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          )
                        else if (isSuggested)
                          const Text(
                            'Suggested',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
