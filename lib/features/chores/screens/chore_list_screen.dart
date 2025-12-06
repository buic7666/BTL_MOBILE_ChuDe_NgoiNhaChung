import 'package:flutter/material.dart';
import '../../../constants/app_colors.dart';

class ChoreListScreen extends StatelessWidget {
  const ChoreListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgLight,
      appBar: AppBar(
        backgroundColor: AppColors.bgWhite,
        elevation: 1,
        title: const Text(
          'Việc Nhà',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
      ),
      body: const Center(
        child: Text(
          'Chức năng Việc Nhà (Sắp có)',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 16,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.accentBlue,
        onPressed: () {
          // TODO: Add new chore
        },
        child: const Icon(Icons.add, color: AppColors.bgWhite),
      ),
    );
  }
}
