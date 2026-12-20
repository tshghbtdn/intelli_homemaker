import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intelli_homemaker_client/intelli_homemaker_client.dart'
    show UuidValue;

import '../../shared/theme/app_theme.dart';
import '../../shared/widgets/app_button.dart';
import 'admin_store.dart';

const _titles = [
  'Tổng quan',
  'Người dùng',
  'Thực phẩm',
  'Danh mục',
  'Công thức',
];
const _icons = [
  Icons.dashboard_outlined,
  Icons.people_outline,
  Icons.kitchen_outlined,
  Icons.category_outlined,
  Icons.menu_book_outlined,
];

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});
  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  final store = AdminStore();
  final search = TextEditingController();
  AdminSection section = AdminSection.overview;
  String filter = 'Tất cả';

  @override
  void initState() {
    super.initState();
    store.addListener(_showStoreError);
    store.loadAll();
  }

  @override
  void dispose() {
    store.removeListener(_showStoreError);
    search.dispose();
    store.dispose();
    super.dispose();
  }

  /// Báo lỗi gọi API (kể cả lỗi tải ảnh lên) để admin biết thao tác chưa xong.
  void _showStoreError() {
    final message = store.errorMessage;
    if (message == null || !mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  void navigate(AdminSection value) {
    setState(() {
      section = value;
      search.clear();
      filter = 'Tất cả';
    });
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: store,
    builder: (context, _) => LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 800;
        final sidebar = _Sidebar(
          section: section,
          onSelect: (value) {
            if (!wide) Navigator.pop(context);
            navigate(value);
          },
        );
        return Scaffold(
          drawer: wide ? null : Drawer(child: sidebar),
          appBar: wide ? null : AppBar(title: const Text('Intelli Admin')),
          body: Row(
            children: [
              if (wide) SizedBox(width: 248, child: sidebar),
              Expanded(
                child: Column(
                  children: [
                    if (wide) _TopBar(title: _titles[section.index]),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.all(wide ? 32 : 18),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 1280),
                            child: section == AdminSection.overview
                                ? _overview(wide)
                                : _listing(wide),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    ),
  );

  Widget _overview(bool wide) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: AppColors.primaryContainer,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 24,
          runSpacing: 20,
          children: [
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'KHÔNG GIAN QUẢN TRỊ',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                    fontSize: 11,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Xin chào, quản trị viên!',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  'Theo dõi và chăm sóc cộng đồng Intelli Homemaker.',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              ],
            ),
            AppButton(
              label: 'Xem thực phẩm',
              icon: const Icon(Icons.arrow_forward, size: 18),
              isFullWidth: false,
              onPressed: () => navigate(AdminSection.foods),
            ),
          ],
        ),
      ),
      const SizedBox(height: 28),
      const Text(
        'Tổng quan hệ thống',
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 5),
      const Text(
        'Dữ liệu minh họa trong phiên làm việc',
        style: TextStyle(color: AppColors.textSecondary),
      ),
      const SizedBox(height: 16),
      LayoutBuilder(
        builder: (context, c) {
          final columns = c.maxWidth >= 900
              ? 4
              : c.maxWidth >= 500
              ? 2
              : 1;
          final width = (c.maxWidth - (columns - 1) * 16) / columns;
          return Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _StatCard(
                width: width,
                icon: Icons.people_outline,
                label: 'Người dùng',
                value: '${store.users.length}',
                note: '${store.activeUsers} đang hoạt động',
              ),
              _StatCard(
                width: width,
                icon: Icons.kitchen_outlined,
                label: 'Thực phẩm',
                value: '${store.foods.length}',
                note: 'Trong danh mục',
              ),
              _StatCard(
                width: width,
                icon: Icons.menu_book_outlined,
                label: 'Công thức',
                value: '${store.recipes.length}',
                note: 'Trong thư viện',
              ),
              _StatCard(
                width: width,
                icon: Icons.check_circle_outline,
                label: 'Đang hiển thị',
                value:
                    '${[...store.foods, ...store.recipes].where((e) => e.active).length}',
                note: 'Nội dung hoạt động',
              ),
            ],
          );
        },
      ),
      const SizedBox(height: 28),
      Card(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Truy cập nhanh',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              const Text(
                'Quản lý dữ liệu và nội dung của ứng dụng.',
                style: TextStyle(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 16),
              ...[
                AdminSection.users,
                AdminSection.foods,
                AdminSection.categories,
                AdminSection.recipes,
              ].map(
                (s) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor: AppColors.primaryContainer,
                    child: Icon(_icons[s.index], color: AppColors.primary),
                  ),
                  title: Text(
                    _titles[s.index],
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    [
                      '',
                      'Theo dõi trạng thái tài khoản',
                      'Cập nhật danh mục dùng chung',
                      'Phân loại thực phẩm kèm ảnh',
                      'Quản lý thư viện món ăn',
                    ][s.index],
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => navigate(s),
                ),
              ),
            ],
          ),
        ),
      ),
    ],
  );

  Widget _listing(bool wide) {
    final all = store.search(section, search.text);
    final items = all
        .where(
          (e) =>
              filter == 'Tất cả' ||
              (filter == 'Hoạt động' ? e.active : !e.active),
        )
        .toList();
    final singular = switch (section) {
      AdminSection.users => 'người dùng',
      AdminSection.foods => 'thực phẩm',
      AdminSection.categories => 'danh mục',
      AdminSection.recipes => 'công thức',
      _ => '',
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 20,
          runSpacing: 16,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _titles[section.index],
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Quản lý $singular trong hệ thống',
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
              ],
            ),
            AppButton(
              label: 'Thêm $singular',
              icon: const Icon(Icons.add, size: 20),
              isFullWidth: false,
              onPressed: () => editItem(),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    SizedBox(
                      width: wide ? 340 : 240,
                      child: TextField(
                        controller: search,
                        onChanged: (_) => setState(() {}),
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.search),
                          hintText: 'Tìm kiếm $singular...',
                          suffixIcon: search.text.isEmpty
                              ? null
                              : IconButton(
                                  onPressed: () => setState(search.clear),
                                  icon: const Icon(Icons.close),
                                ),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 220,
                      child: DropdownButtonFormField<String>(
                        isExpanded: true,
                        initialValue: filter,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.filter_list),
                        ),
                        items: const ['Tất cả', 'Hoạt động', 'Tạm ngưng']
                            .map(
                              (e) => DropdownMenuItem(value: e, child: Text(e)),
                            )
                            .toList(),
                        onChanged: (value) => setState(() => filter = value!),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  '${items.length} kết quả',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                if (items.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(36),
                    child: Center(
                      child: Text(
                        'Không tìm thấy dữ liệu phù hợp.',
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    ),
                  )
                else
                  ...items.map(
                    (item) => _ItemRow(
                      item: item,
                      section: section,
                      imageLoader: _imageLoaderFor(item),
                      onEdit: () => editItem(item),
                      onToggle: () => store.toggle(item),
                      onDelete: () => deleteItem(item),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// Ảnh để `_ItemRow` hiển thị trong danh sách, hoặc `null` nếu mục này
  /// không có ảnh (users, recipes...) hoặc chưa có id.
  Future<Uint8List?> Function()? _imageLoaderFor(AdminItem item) {
    final id = item.id;
    if (id == null) return null;
    return switch (section) {
      AdminSection.foods => () => store.foodImage(id),
      AdminSection.categories => () => store.categoryImage(id),
      _ => null,
    };
  }

  Future<void> editItem([AdminItem? item]) async {
    final isFood = section == AdminSection.foods;
    final isCategory = section == AdminSection.categories;
    final name = TextEditingController(text: item?.name);
    final detail = TextEditingController(text: item?.detail);
    final initialFoodDesc =
        item?.description ??
        (item == null ||
                item.extra == 'Thực phẩm hệ thống' ||
                item.extra == 'Hệ thống'
            ? ''
            : item.extra);
    final extra = TextEditingController(
      text: isFood ? initialFoodDesc : item?.extra,
    );
    final form = GlobalKey<FormState>();
    final labels = switch (section) {
      AdminSection.users => ['Họ và tên', 'Email', 'Vai trò'],
      AdminSection.foods => ['Tên thực phẩm', 'Danh mục', 'Mô tả (tùy chọn)'],
      AdminSection.categories => ['Tên danh mục', 'Mô tả'],
      _ => ['Tên công thức', 'Loại món', 'Thời gian'],
    };

    final categoryOptions = <({String key, String label, String? uuidStr})>[
      const (key: '', label: 'Chưa phân loại', uuidStr: null),
      if (store.categories.isNotEmpty)
        for (final c in store.categories)
          (
            key: c.id?.uuid ?? c.name,
            label: c.name,
            uuidStr: c.id?.uuid,
          )
      else
        for (final c in store.categoryItems)
          (
            key: c.id?.uuid ?? c.name,
            label: c.name,
            uuidStr: c.id?.uuid,
          ),
    ];

    var selectedCategoryKey = '';
    if (isFood && item != null) {
      final matchById = item.categoryId == null
          ? null
          : categoryOptions
                .where((o) => o.uuidStr == item.categoryId!.uuid)
                .firstOrNull;
      if (matchById != null) {
        selectedCategoryKey = matchById.key;
      } else {
        final itemCatName = item.detail.trim().toLowerCase();
        final matchByName = categoryOptions
            .where((o) => o.label.trim().toLowerCase() == itemCatName)
            .firstOrNull;
        if (matchByName != null) {
          selectedCategoryKey = matchByName.key;
        }
      }
    }

    const fallbackUnitNames = [
      'kg',
      'g',
      'quả',
      'hộp',
      'bó',
      'chai',
      'lít',
      'phần',
    ];
    final availableUnits = store.measuringUnits.isNotEmpty
        ? store.measuringUnits
              .map((u) => u.name.trim())
              .where((n) => n.isNotEmpty)
              .toList()
        : fallbackUnitNames;

    var selectedUnitKey = '';
    if (isFood && item != null) {
      final rawUnit = item.unitName?.trim() ?? '';
      if (rawUnit.isNotEmpty) {
        selectedUnitKey = rawUnit;
      } else if (availableUnits.contains(item.extra.trim())) {
        selectedUnitKey = item.extra.trim();
      }
    }

    // Nếu thêm mới (hoặc món cũ chưa có đơn vị), mặc định chọn đơn vị đầu tiên (hoặc rỗng để bắt buộc chọn)
    final allUnitChoices = <String>{
      ...availableUnits,
      if (selectedUnitKey.isNotEmpty) selectedUnitKey,
    }.toList();

    final unitOptions = <({String key, String label})>[
      if (selectedUnitKey.isEmpty)
        const (key: '', label: '-- Chọn đơn vị cố định --'),
      for (final u in allUnitChoices) (key: u, label: u),
    ];

    final hasImage = isCategory || isFood;
    Uint8List? pickedImage;
    var removeImage = false;
    final existingImage = item == null ? null : _imageLoaderFor(item)?.call();
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(
            '${item == null ? 'Thêm' : 'Chỉnh sửa'} ${_titles[section.index].toLowerCase()}',
          ),
          content: SizedBox(
            width: 420,
            child: Form(
              key: form,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: TextFormField(
                        controller: name,
                        decoration: InputDecoration(labelText: labels[0]),
                        validator: (value) =>
                            value == null || value.trim().isEmpty
                            ? 'Vui lòng nhập ${labels[0].toLowerCase()}'
                            : null,
                      ),
                    ),
                    if (isFood) ...[
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: DropdownButtonFormField<String>(
                          isExpanded: true,
                          initialValue: selectedCategoryKey,
                          decoration: InputDecoration(labelText: labels[1]),
                          items: categoryOptions
                              .map(
                                (o) => DropdownMenuItem<String>(
                                  value: o.key,
                                  child: Text(o.label),
                                ),
                              )
                              .toList(),
                          onChanged: (value) {
                            setDialogState(() {
                              selectedCategoryKey = value ?? '';
                            });
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: DropdownButtonFormField<String>(
                          isExpanded: true,
                          initialValue: selectedUnitKey,
                          decoration: const InputDecoration(
                            labelText: 'Đơn vị cố định *',
                            helperText:
                                'Người dùng sẽ bắt buộc nhập theo đơn vị này',
                          ),
                          items: unitOptions
                              .map(
                                (o) => DropdownMenuItem<String>(
                                  value: o.key,
                                  child: Text(
                                    o.label,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              )
                              .toList(),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Vui lòng chọn đơn vị đo lường cố định';
                            }
                            return null;
                          },
                          onChanged: (value) {
                            setDialogState(() {
                              selectedUnitKey = value ?? '';
                            });
                          },
                        ),
                      ),
                    ] else
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: TextFormField(
                          controller: detail,
                          decoration: InputDecoration(labelText: labels[1]),
                          validator: (value) {
                            // Mô tả của danh mục không bắt buộc.
                            if (isCategory) return null;
                            return value == null || value.trim().isEmpty
                                ? 'Vui lòng nhập ${labels[1].toLowerCase()}'
                                : null;
                          },
                        ),
                      ),
                    if (labels.length > 2)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: TextFormField(
                          controller: extra,
                          decoration: InputDecoration(labelText: labels[2]),
                          validator: (value) {
                            if (isFood) return null;
                            return value == null || value.trim().isEmpty
                                ? 'Vui lòng nhập ${labels[2].toLowerCase()}'
                                : null;
                          },
                        ),
                      ),
                    if (hasImage)
                      _ImagePickField(
                        existingImage: existingImage,
                        onChanged: (bytes) {
                          pickedImage = bytes;
                          removeImage = bytes == null;
                        },
                      ),
                  ],
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Hủy'),
            ),
            FilledButton(
              onPressed: () {
                if (form.currentState!.validate()) Navigator.pop(context, true);
              },
              child: const Text('Lưu'),
            ),
          ],
        ),
      ),
    );
    if (result == true) {
      final selectedOption = categoryOptions
          .where((o) => o.key == selectedCategoryKey)
          .firstOrNull;
      final selectedCategoryLabel = selectedOption?.label ?? 'Chưa phân loại';
      final selectedCategoryUuid = selectedOption?.uuidStr == null
          ? null
          : UuidValue.fromString(selectedOption!.uuidStr!);
      final selectedUnitValue = selectedUnitKey.trim().isEmpty
          ? null
          : selectedUnitKey.trim();
      final foodExtra = AdminStore.formatFoodExtra(
        unitName: selectedUnitValue,
        description: extra.text.trim(),
      );
      if (item == null) {
        await store.add(
          section,
          AdminItem(
            name: name.text.trim(),
            detail: isFood ? selectedCategoryLabel : detail.text.trim(),
            extra: isFood ? foodExtra : extra.text.trim(),
            imageBytes: pickedImage,
            categoryId: isFood ? selectedCategoryUuid : null,
            unitName: isFood ? selectedUnitValue : null,
            description: isFood ? extra.text.trim() : null,
          ),
        );
      } else {
        await store.update(
          section,
          item,
          name: name.text.trim(),
          detail: isFood ? selectedCategoryLabel : detail.text.trim(),
          extra: isFood ? foodExtra : extra.text.trim(),
          imageBytes: pickedImage,
          removeImage: removeImage,
          categoryId: isFood ? selectedCategoryUuid : null,
          unitName: isFood ? selectedUnitValue : null,
          description: isFood ? extra.text.trim() : null,
          updateCategoryLink: isFood,
          updateUnit: isFood,
        );
      }
      // Chỉ báo thành công khi server đã trả lời xong và không có lỗi; lỗi
      // (kể cả lỗi tải ảnh) đã được báo riêng qua _showStoreError.
      if (mounted && store.errorMessage == null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Đã lưu thay đổi.')));
      }
    }
    // The dialog's reverse transition still reads its controllers after pop.
    await Future<void>.delayed(const Duration(milliseconds: 400));
    name.dispose();
    detail.dispose();
    extra.dispose();
  }

  Future<void> deleteItem(AdminItem item) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Xóa mục này?'),
        content: Text('“${item.name}” sẽ bị xóa khỏi danh sách.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Xóa'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await store.remove(section, item);
      if (mounted && store.errorMessage == null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Đã xóa.')));
      }
    }
  }
}

/// Ô chọn ảnh trong hộp thoại thêm/sửa. Chỉ giữ ảnh trong bộ nhớ và báo lên
/// [onChanged]; ảnh được đẩy lên server sau khi bản ghi đã có id.
class _ImagePickField extends StatefulWidget {
  const _ImagePickField({required this.onChanged, this.existingImage});

  final ValueChanged<Uint8List?> onChanged;

  /// Ảnh đang lưu trên server khi sửa một mục đã có ảnh. Chỉ dùng để xem
  /// trước; chưa chọn ảnh mới thì [onChanged] vẫn không được gọi, nên không
  /// tự ý tải lại ảnh y hệt lên server.
  final Future<Uint8List?>? existingImage;

  @override
  State<_ImagePickField> createState() => _ImagePickFieldState();
}

class _ImagePickFieldState extends State<_ImagePickField> {
  final _picker = ImagePicker();
  Uint8List? _bytes;
  String? _fileName;
  String? _error;
  bool _loadingExisting = false;
  bool _changed = false;

  @override
  void initState() {
    super.initState();
    final existing = widget.existingImage;
    if (existing != null) {
      _loadingExisting = true;
      existing.then((bytes) {
        if (!mounted) return;
        setState(() {
          _loadingExisting = false;
          // Chỉ dùng làm xem trước; không gọi onChanged vì đây không phải
          // ảnh admin vừa chọn.
          if (!_changed && bytes != null) _bytes = bytes;
        });
      });
    }
  }

  Future<void> _pick() async {
    final file = await _picker.pickImage(source: ImageSource.gallery);
    if (file == null) return;
    final bytes = await file.readAsBytes();
    if (!mounted) return;
    if (bytes.lengthInBytes > AdminStore.maxImageBytes) {
      setState(() => _error = 'Ảnh tối đa 2MB.');
      return;
    }
    setState(() {
      _changed = true;
      _bytes = bytes;
      _fileName = file.name;
      _error = null;
    });
    widget.onChanged(bytes);
  }

  void _clear() {
    setState(() {
      _changed = true;
      _bytes = null;
      _fileName = null;
      _error = null;
    });
    widget.onChanged(null);
  }

  @override
  Widget build(BuildContext context) => Row(
    children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: SizedBox(
          width: 56,
          height: 56,
          child: _bytes == null
              ? const ColoredBox(
                  color: AppColors.primaryContainer,
                  child: Icon(Icons.image_outlined, color: AppColors.primary),
                )
              : Image.memory(_bytes!, fit: BoxFit.cover),
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _loadingExisting
                  ? 'Đang tải ảnh hiện có...'
                  : _fileName ??
                        (_bytes != null
                            ? 'Ảnh hiện tại (bấm Chọn ảnh để thay)'
                            : 'Chưa chọn ảnh (PNG, JPEG, GIF, WebP, tối đa 2MB)'),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
              ),
            ),
            if (_error != null)
              Text(
                _error!,
                style: const TextStyle(color: Colors.red, fontSize: 12),
              ),
          ],
        ),
      ),
      TextButton(onPressed: _pick, child: const Text('Chọn ảnh')),
      if (_bytes != null)
        IconButton(
          tooltip: 'Bỏ ảnh',
          onPressed: _clear,
          icon: const Icon(Icons.close),
        ),
    ],
  );
}

class _Sidebar extends StatelessWidget {
  const _Sidebar({required this.section, required this.onSelect});
  final AdminSection section;
  final ValueChanged<AdminSection> onSelect;
  @override
  Widget build(BuildContext context) => Container(
    color: Colors.white,
    child: SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(24, 30, 20, 32),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.primary,
                  child: Icon(Icons.spa_outlined, color: Colors.white),
                ),
                SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Intelli',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        height: 1,
                      ),
                    ),
                    Text(
                      'HOMEMAKER',
                      style: TextStyle(
                        fontSize: 9,
                        letterSpacing: 1.5,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'QUẢN LÝ',
              style: TextStyle(
                fontSize: 11,
                letterSpacing: 1,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 12),
          for (final s in AdminSection.values)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
              child: Material(
                color: section == s
                    ? AppColors.primaryContainer
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
                child: ListTile(
                  selected: section == s,
                  selectedColor: AppColors.primary,
                  leading: Icon(_icons[s.index]),
                  title: Text(
                    _titles[s.index],
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  onTap: () => onSelect(s),
                ),
              ),
            ),
          const Spacer(),
          const Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'QUẢN TRỊ HỆ THỐNG',
              style: TextStyle(
                fontSize: 13,
                height: 1.5,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.title});
  final String title;
  @override
  Widget build(BuildContext context) => Container(
    height: 76,
    padding: const EdgeInsets.symmetric(horizontal: 32),
    decoration: const BoxDecoration(
      color: Colors.white,
      border: Border(bottom: BorderSide(color: AppColors.outline)),
    ),
    child: Row(
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
        ),
        const Spacer(),
        const CircleAvatar(
          radius: 19,
          backgroundColor: AppColors.primaryContainer,
          child: Icon(Icons.person_outline, color: AppColors.primary),
        ),
        const SizedBox(width: 10),
        const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quản trị viên',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            Text(
              'Tài khoản demo',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
            ),
          ],
        ),
      ],
    ),
  );
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.width,
    required this.icon,
    required this.label,
    required this.value,
    required this.note,
  });
  final double width;
  final IconData icon;
  final String label, value, note;
  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    child: Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                CircleAvatar(
                  radius: 20,
                  backgroundColor: AppColors.primaryContainer,
                  child: Icon(icon, color: AppColors.primary, size: 20),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Text(
              value,
              style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              note,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// Ảnh thumbnail cho một dòng danh sách; icon mặc định khi chưa có ảnh,
/// đang tải, lỗi, hoặc mục này không có khái niệm ảnh.
class _Thumbnail extends StatelessWidget {
  const _Thumbnail({required this.icon, required this.loader});

  final IconData icon;
  final Future<Uint8List?> Function()? loader;

  @override
  Widget build(BuildContext context) {
    final load = loader;
    if (load == null) {
      return CircleAvatar(
        backgroundColor: AppColors.primaryContainer,
        child: Icon(icon, color: AppColors.primary, size: 20),
      );
    }
    return FutureBuilder<Uint8List?>(
      future: load(),
      builder: (context, snapshot) {
        final bytes = snapshot.data;
        if (bytes == null) {
          return CircleAvatar(
            backgroundColor: AppColors.primaryContainer,
            child: Icon(icon, color: AppColors.primary, size: 20),
          );
        }
        return ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: SizedBox(
            width: 40,
            height: 40,
            child: Image.memory(bytes, fit: BoxFit.cover),
          ),
        );
      },
    );
  }
}

class _ItemRow extends StatelessWidget {
  const _ItemRow({
    required this.item,
    required this.section,
    required this.onEdit,
    required this.onToggle,
    required this.onDelete,
    this.imageLoader,
  });
  final AdminItem item;
  final AdminSection section;
  final VoidCallback onEdit, onToggle, onDelete;

  /// Tải ảnh thật từ server để hiển thị thumbnail; `null` nếu mục này không
  /// có khái niệm ảnh (người dùng, công thức...).
  final Future<Uint8List?> Function()? imageLoader;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      const Divider(height: 1),
      ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 8),
        leading: _Thumbnail(icon: _icons[section.index], loader: imageLoader),
        title: Text(
          item.name,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          item.extra.trim().isEmpty
              ? item.detail
              : '${item.detail} · ${item.extra}',
        ),
        trailing: Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (MediaQuery.sizeOf(context).width > 600)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: item.active
                      ? AppColors.successContainer
                      : AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  item.active ? 'Hoạt động' : 'Tạm ngưng',
                  style: TextStyle(
                    color: item.active
                        ? AppColors.primary
                        : AppColors.textSecondary,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            PopupMenuButton<String>(
              tooltip: 'Thao tác',
              onSelected: (value) {
                if (value == 'edit') onEdit();
                if (value == 'toggle') onToggle();
                if (value == 'delete') onDelete();
              },
              itemBuilder: (_) => [
                const PopupMenuItem(value: 'edit', child: Text('Chỉnh sửa')),
                PopupMenuItem(
                  value: 'toggle',
                  child: Text(item.active ? 'Tạm ngưng' : 'Kích hoạt'),
                ),
                const PopupMenuItem(value: 'delete', child: Text('Xóa')),
              ],
            ),
          ],
        ),
      ),
    ],
  );
}
