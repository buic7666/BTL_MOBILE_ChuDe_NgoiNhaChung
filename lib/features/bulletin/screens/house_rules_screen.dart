import 'package:flutter/material.dart';
import '../../../constants/app_colors.dart';

class HouseRulesScreen extends StatelessWidget {
  const HouseRulesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgWhite,
      appBar: AppBar(
        backgroundColor: AppColors.bgWhite,
        elevation: 1,
        title: const Text(
          'Nội Quy Nhà',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Các quy tắc trong nhà',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            _buildRuleItem(
              '1',
              'Vệ sinh chung',
              'Dọn dẹp nơi ở chung hàng ngày',
            ),
            const SizedBox(height: 12),
            _buildRuleItem(
              '2',
              'Tôn trọng thời gian',
              'Không làm ồn vào ban đêm (22:00 - 06:00)',
            ),
            const SizedBox(height: 12),
            _buildRuleItem(
              '3',
              'Chia sẻ chi phí',
              'Cộng vào quỹ chung hàng tháng',
            ),
            const SizedBox(height: 12),
            _buildRuleItem(
              '4',
              'Giao tiếp',
              'Giải quyết vấn đề thông qua thảo luận lịch sự',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRuleItem(String number, String title, String description) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.bgLight,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppColors.accentBlue,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number,
                style: const TextStyle(
                  color: AppColors.bgWhite,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
