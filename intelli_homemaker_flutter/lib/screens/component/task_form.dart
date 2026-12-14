import 'package:flutter/material.dart';
import '../../shared/theme/app_colors.dart';
import '../mock/tasks_model.dart';
import 'task_assignee_dropdown.dart';

class TaskForm extends StatefulWidget {
  final TaskItem? initialTask;
  final List<Assignee> availableAssignees;
  final VoidCallback onClose;
  final Function(
    String name,
    String qty,
    String unit,
    DateTime due,
    Assignee assignee,
  )
  onSave;

  const TaskForm({
    super.key,
    this.initialTask,
    required this.availableAssignees,
    required this.onClose,
    required this.onSave,
  });

  @override
  State<TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends State<TaskForm> {
  late TextEditingController _nameController;
  late TextEditingController _qtyController;
  late String _selectedUnit;
  late DateTime _selectedDate;
  Assignee? _selectedAssignee;

  final List<String> _units = ['pcs', 'bottle', 'pack', 'g', 'kg', 'L'];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: widget.initialTask?.name ?? '',
    );
    _qtyController = TextEditingController(
      text: widget.initialTask != null
          ? widget.initialTask!.quantity.toString()
          : '1',
    );
    _selectedUnit = widget.initialTask?.unit ?? 'pcs';
    _selectedDate =
        widget.initialTask?.dueDate ??
        DateTime.now().add(const Duration(days: 1));

    // Gán Assignee ban đầu, nếu không có thì lấy người đầu tiên trong list
    if (widget.initialTask != null) {
      _selectedAssignee = widget.availableAssignees.firstWhere(
        (a) => a.id == widget.initialTask!.assignee.id,
        orElse: () => widget.availableAssignees.first,
      );
    } else if (widget.availableAssignees.isNotEmpty) {
      _selectedAssignee = widget.availableAssignees.first;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _qtyController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(primary: AppColors.primary),
        ),
        child: child!,
      ),
    );
    if (pickedDate != null && pickedDate != _selectedDate) {
      setState(() => _selectedDate = pickedDate);
    }
  }

  String get _formattedDate {
    return '${_selectedDate.day.toString().padLeft(2, '0')}/${_selectedDate.month.toString().padLeft(2, '0')}/${_selectedDate.year}';
  }

  @override
  Widget build(BuildContext context) {
    final isUpdate = widget.initialTask != null;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),

      child: SingleChildScrollView(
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
                  isUpdate ? 'Update Task' : 'Add Task',
                  style: const TextStyle(
                    fontSize: 22,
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
            const SizedBox(height: 20),

            const Text(
              'Item name',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _nameController,
              autofocus: true,
              decoration: const InputDecoration(hintText: 'e.g. Greek yogurt'),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Quantity',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _qtyController,
                        keyboardType: TextInputType.number,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Unit',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        value: _selectedUnit,
                        items: _units
                            .map(
                              (e) => DropdownMenuItem(value: e, child: Text(e)),
                            )
                            .toList(),
                        onChanged: (val) {
                          if (val != null) setState(() => _selectedUnit = val);
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            const Text(
              'Due date',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            TextFormField(
              key: ValueKey(_formattedDate),
              initialValue: _formattedDate,
              readOnly: true,
              onTap: _pickDate,
              decoration: const InputDecoration(
                suffixIcon: Icon(
                  Icons.calendar_today_outlined,
                  size: 20,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              'Assignee',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            AssigneeDropdown(
              selectedAssignee: _selectedAssignee,
              assignees: widget.availableAssignees,
              onChanged: (val) {
                if (val != null) setState(() => _selectedAssignee = val);
              },
            ),
            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: () {
                if (_nameController.text.trim().isEmpty ||
                    _selectedAssignee == null) {
                  return;
                }
                widget.onSave(
                  _nameController.text.trim(),
                  _qtyController.text.trim(),
                  _selectedUnit,
                  _selectedDate,
                  _selectedAssignee!,
                );
              },
              child: Text(isUpdate ? 'Save changes' : 'Add task'),
            ),
          ],
        ),
      ),
    );
  }
}
