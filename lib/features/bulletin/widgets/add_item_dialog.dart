import 'package:flutter/material.dart';
import '../../../constants/app_colors.dart';
import '../../../common_widgets/custom_textfield.dart';
import '../../../common_widgets/custom_button.dart';

class AddItemDialog extends StatefulWidget {
  final Function(String title, double price, String category) onAdd;

  const AddItemDialog({
    Key? key,
    required this.onAdd,
  }) : super(key: key);

  @override
  State<AddItemDialog> createState() => _AddItemDialogState();
}

class _AddItemDialogState extends State<AddItemDialog> {
  final _titleController = TextEditingController();
  final _priceController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String _selectedCategory = 'Thực phẩm';
  bool _isLoading = false;

  final List<String> _categories = ['Thực phẩm', 'Đồ dùng', 'Khác'];

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _handleAdd() {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    try {
      widget.onAdd(
        _titleController.text,
        double.parse(_priceController.text),
        _selectedCategory,
      );
      if (mounted) Navigator.pop(context);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(
        'Thêm Mục Mới',
        style: TextStyle(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
        ),
      ),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomTextField(
                label: 'Tên Mục',
                hint: 'Ví dụ: Mì, Trứng...',
                controller: _titleController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập tên mục';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'Giá Tiền',
                hint: '0',
                controller: _priceController,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập giá tiền';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Vui lòng nhập giá tiền hợp lệ';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                decoration: InputDecoration(
                  labelText: 'Danh Mục',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: AppColors.borderLight),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(
                      color: AppColors.accentBlue,
                      width: 2,
                    ),
                  ),
                  filled: true,
                  fillColor: AppColors.bgLight,
                ),
                items: _categories
                    .map((category) => DropdownMenuItem(
                          value: category,
                          child: Text(category),
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() => _selectedCategory = value ?? 'Thực phẩm');
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text(
            'Hủy',
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ),
        CustomButton(
          label: 'Thêm',
          onPressed: _handleAdd,
          isLoading: _isLoading,
        ),
      ],
    );
  }
}
