import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../app/app_theme.dart';
import '../../application/fridge_controller.dart';
import '../../domain/food_catalog_item.dart';
import '../../domain/fridge_item.dart';
import '../../domain/fridge_item_draft.dart';
import 'food_icon.dart';

class FridgeItemEditorSheet extends StatefulWidget {
  const FridgeItemEditorSheet({
    super.key,
    required this.controller,
    this.catalogItem,
    this.itemToEdit,
    this.onSaved,
  });

  final FridgeController controller;
  final FoodCatalogItem? catalogItem;
  final FridgeItem? itemToEdit;
  final VoidCallback? onSaved;

  @override
  State<FridgeItemEditorSheet> createState() => _FridgeItemEditorSheetState();
}

class _FridgeItemEditorSheetState extends State<FridgeItemEditorSheet> {
  late final bool _isEditing;
  late final FoodCatalogItem _catalogFood;
  late final String _lockedUnitName;
  FridgeItem? _existingInFridge;
  double? _quantity;
  DateTime? _expiryDate;
  late final TextEditingController _quantityController;
  late final TextEditingController _noteController;
  bool _isSaving = false;
  String? _errorMessage;

  static String _formatQuantity(double q) {
    if ((q - q.roundToDouble()).abs() < 1e-9) {
      return q.round().toString();
    }
    return q.toStringAsFixed(3).replaceFirst(RegExp(r'\.?0+$'), '');
  }

  /// Đọc số lượng từ chuỗi nhập tay (hỗ trợ cả dấu chấm `.` và dấu phẩy `,`).
  static double? parseQuantityInput(String raw) {
    final normalized = raw.trim().replaceAll(',', '.');
    if (normalized.isEmpty) return null;
    final parsed = double.tryParse(normalized);
    if (parsed == null || !parsed.isFinite || parsed <= 0) return null;
    return parsed;
  }

  @override
  void initState() {
    super.initState();
    _isEditing = widget.itemToEdit != null;

    if (_isEditing) {
      final item = widget.itemToEdit!;
      _catalogFood = widget.controller.catalogFoods.firstWhere(
        (f) => f.id == item.foodId,
        orElse: () => FoodCatalogItem(
          id: item.foodId,
          name: item.name,
          categoryName: 'Thực phẩm',
          unitName: item.unitName,
          tracksQuantity: item.quantity != null,
          iconKey: item.iconKey,
        ),
      );
      _quantity = item.quantity;
      // Ưu tiên đơn vị cố định trên catalog; fallback về đơn vị hiện có của item
      final catalogUnit = _catalogFood.unitName?.trim() ?? '';
      final itemUnit = item.unitName?.trim() ?? '';
      _lockedUnitName = catalogUnit.isNotEmpty
          ? catalogUnit
          : (itemUnit.isNotEmpty ? itemUnit : 'phần');
      _expiryDate = item.expiryDate;
      _noteController = TextEditingController(text: item.note);
    } else {
      _catalogFood = widget.catalogItem!;
      _quantity = _catalogFood.tracksQuantity ? 1.0 : null;
      final catalogUnit = _catalogFood.unitName?.trim() ?? '';
      _lockedUnitName = catalogUnit.isNotEmpty ? catalogUnit : 'phần';

      // Kiểm tra xem món này đã có sẵn trong tủ lạnh chưa để thông báo cộng dồn
      for (final existing in widget.controller.items) {
        if (existing.foodId == _catalogFood.id) {
          _existingInFridge = existing;
          break;
        }
      }

      _expiryDate = DateTime.now().add(const Duration(days: 3));
      _noteController = TextEditingController();
    }

    _quantityController = TextEditingController(
      text: _quantity != null ? _formatQuantity(_quantity!) : '1',
    );
  }

  @override
  void dispose() {
    _quantityController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final initial = _expiryDate ?? now;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: now.subtract(const Duration(days: 365)),
      lastDate: now.add(const Duration(days: 365 * 3)),
    );
    if (picked != null) {
      setState(() {
        _expiryDate = DateTime(picked.year, picked.month, picked.day);
      });
    }
  }

  Future<void> _save() async {
    if (_catalogFood.tracksQuantity) {
      _quantity = parseQuantityInput(_quantityController.text);
      if (_quantity == null || _quantity! <= 0) {
        setState(() {
          _errorMessage = 'Vui lòng nhập số lượng hợp lệ lớn hơn 0.';
        });
        return;
      }
    }

    setState(() {
      _isSaving = true;
      _errorMessage = null;
    });

    try {
      if (_isEditing) {
        final current = widget.itemToEdit!;
        final updated = current.copyWith(
          quantity: _quantity,
          unitName: _lockedUnitName,
          expiryDate: _expiryDate,
          note: _noteController.text.trim(),
        );
        await widget.controller.updateItem(updated);
        if (mounted) {
          Navigator.pop(context);
          widget.onSaved?.call();
        }
      } else {
        final draft = FridgeItemDraft(
          foodId: _catalogFood.id,
          quantity: _quantity,
          expiryDate: _expiryDate,
          note: _noteController.text.trim(),
          unitName: _lockedUnitName,
        );
        final success = await widget.controller.addItem(draft);
        if (!success) {
          setState(() {
            _errorMessage =
                'Không thể lưu thực phẩm vào tủ lạnh. Vui lòng thử lại.';
          });
          return;
        }
        if (mounted) {
          Navigator.pop(context);
          widget.onSaved?.call();
        }
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Lỗi lưu thông tin: $e';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'Chưa chọn ngày';
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year.toString();
    return '$day/$month/$year';
  }

  /// Ô hiển thị đơn vị đo lường cố định với nền xám mờ, vô hiệu hóa hoàn toàn thao tác bấm/đổi.
  Widget _buildLockedUnitBox() {
    return AbsorbPointer(
      absorbing: true,
      child: Tooltip(
        message: 'Đơn vị được cố định bởi quản trị viên',
        child: Container(
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFE5E7EB),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: const Color(0xFFD1D5DB),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Đơn vị',
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF6B7280),
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _lockedUnitName,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF4B5563),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                Icons.lock_outline_rounded,
                size: 16,
                color: Color(0xFF6B7280),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 16,
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
              const SizedBox(height: 14),
              // Header
              Row(
                children: [
                  FoodIcon(
                    iconKey: _catalogFood.iconKey,
                    size: 28,
                    containerSize: 48,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _isEditing
                              ? 'Sửa ${_catalogFood.name}'
                              : 'Thêm ${_catalogFood.name}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          '${_catalogFood.categoryName} · $_lockedUnitName',
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Divider(color: AppColors.outline),
              const SizedBox(height: 14),

              // Banner thông báo cộng dồn nếu món đã có trong tủ lạnh
              if (!_isEditing && _existingInFridge != null) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.primary.withAlpha(80),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.add_circle_outline_rounded,
                        color: AppColors.primary,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Trong tủ đang có ${_formatQuantity(_existingInFridge!.quantity ?? 0)} $_lockedUnitName. '
                          'Số lượng bạn nhập sẽ được cộng dồn vào tủ lạnh.',
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                            color: AppColors.onPrimaryContainer,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
              ],

              if (_errorMessage != null) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFDE8E8),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.danger.withAlpha(100)),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.error_outline_rounded,
                        color: AppColors.danger,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _errorMessage!,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: AppColors.danger,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
              ],

              // Quantity & Locked Unit Field
              if (_catalogFood.tracksQuantity) ...[
                Text(
                  !_isEditing && _existingInFridge != null
                      ? 'Số lượng thêm & Đơn vị'
                      : 'Số lượng & Đơn vị',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    IconButton.filledTonal(
                      onPressed: (_quantity ?? 1) > 1
                          ? () {
                              final current = _quantity ?? 1;
                              final next =
                                  ((current - 1) * 1000).round() / 1000;
                              setState(() {
                                _quantity = next;
                                _quantityController.text = _formatQuantity(
                                  next,
                                );
                              });
                            }
                          : null,
                      icon: const Icon(Icons.remove_rounded),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      width: 76,
                      child: TextField(
                        controller: _quantityController,
                        textAlign: TextAlign.center,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                        ],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                        decoration: const InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 12,
                          ),
                        ),
                        onChanged: (val) {
                          setState(() {
                            _quantity = parseQuantityInput(val);
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton.filledTonal(
                      onPressed: () {
                        final current = _quantity ?? 0;
                        final next = ((current + 1) * 1000).round() / 1000;
                        setState(() {
                          _quantity = next;
                          _quantityController.text = _formatQuantity(next);
                        });
                      },
                      icon: const Icon(Icons.add_rounded),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildLockedUnitBox(),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
              ],

              // Expiry Date Field
              const Text(
                'Ngày hết hạn',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              InkWell(
                onTap: _pickDate,
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.outline),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.calendar_today_rounded,
                        color: AppColors.primary,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          _formatDate(_expiryDate),
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: _expiryDate != null
                                ? AppColors.textPrimary
                                : AppColors.textSecondary,
                          ),
                        ),
                      ),
                      if (_expiryDate != null)
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          icon: const Icon(
                            Icons.clear_rounded,
                            size: 18,
                            color: AppColors.textSecondary,
                          ),
                          onPressed: () {
                            setState(() {
                              _expiryDate = null;
                            });
                          },
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),

              // Note Field
              const Text(
                'Ghi chú',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _noteController,
                maxLines: 2,
                decoration: const InputDecoration(
                  hintText: 'Thêm ghi chú… (ví dụ: dùng cho bữa sáng)',
                ),
              ),
              const SizedBox(height: 24),

              // Save CTA Button
              ElevatedButton(
                onPressed: _isSaving ? null : _save,
                child: _isSaving
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        _isEditing
                            ? 'Lưu thay đổi'
                            : (_existingInFridge != null
                                  ? 'Cộng thêm vào tủ lạnh'
                                  : 'Lưu vào tủ lạnh'),
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}