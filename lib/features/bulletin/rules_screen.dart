import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../core/services/auth_service.dart';
import '../../core/services/house_service.dart';

class RulesScreen extends StatefulWidget {
  const RulesScreen({Key? key}) : super(key: key);

  @override
  State<RulesScreen> createState() => _RulesScreenState();
}

class _RulesScreenState extends State<RulesScreen> {
  bool _isEditing = false;
  
  // Mock data - Rules
  final List<Map<String, dynamic>> _rules = [
    {
      'id': '1',
      'title': '1. Giờ giác sinh hoạt',
      'icon': Icons.access_time_rounded,
      'color': const Color(0xFF1E88E5),
      'details': [
        'Đóng cửa công cộng trong giờ 23h00',
        'Nếu về muộn gõ chuông, vệ lịnh báo trước trong phòng Zalo chung',
        'Sau 23h tối, hạn chế hát karaoke hoặc nghe nhạc to',
      ],
    },
    {
      'id': '2',
      'title': '2. Vệ sinh & Rác thải',
      'icon': Icons.cleaning_services_rounded,
      'color': const Color(0xFFFF9C3E),
      'details': [
        'Ăn xong phải rửa bát ngay, tuyệt đối không ngâm qua đêm.',
        'Rác sinh hoạt đổ trước 18h00 hàng ngày.',
        'Khu vực bếp rửa sạch sẽ sau khi ăn.',
        'Cuối tuần (CN) tổng vệ sinh nhà theo từng vị trí, người khác phối hợp',
      ],
    },
    {
      'id': '3',
      'title': '3. Khách & Bạn bè',
      'icon': Icons.people_alt_rounded,
      'color': const Color(0xFFEA4335),
      'details': [
        'Không đón người lạ/bạn gái để ngủ qua đêm (trừ trường hợp đặc biệt có sự đồng ý của cả nhà)',
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final houseService = HouseService();
    final authService = AuthService();
    final houseName = houseService.getHouseName(authService.currentUser?.uid);
    final currentUser = authService.currentUser;

    return Scaffold(
      backgroundColor: AppColors.bgLight,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              houseName,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Text(
              'Nội quy nhà chung',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(_isEditing ? Icons.done : Icons.edit, color: AppColors.textPrimary),
            onPressed: () {
              setState(() {
                _isEditing = !_isEditing;
              });
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Header - Icon
            Center(
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppColors.accentGreen.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.rule_rounded,
                  size: 50,
                  color: Color(0xFF4CAF50),
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Title
            const Text(
              'Quy định chung',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            
            const SizedBox(height: 8),
            
            const Text(
              'Để cuộc sống tập thể luôn vui vẻ và thỏa mãi, mọi người vui lòng tuân thủ các quy tắc dưới đây ❤️',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 28),
            
            // Rules List
            ..._rules.asMap().entries.map((entry) {
              final index = entry.key;
              final rule = entry.value;
              return _buildRuleCard(rule, index);
            }).toList(),
            
            const SizedBox(height: 24),
            
            // Edit Rules Button
            if (!_isEditing)
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    setState(() => _isEditing = true);
                  },
                  icon: const Icon(Icons.edit),
                  label: const Text('Sửa nội quy'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.textPrimary,
                    side: const BorderSide(color: AppColors.textLight),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            
            if (_isEditing) ...[
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    setState(() => _isEditing = false);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('✓ Đã lưu nội quy'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                  icon: const Icon(Icons.check),
                  label: const Text('Lưu thay đổi'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4CAF50),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildRuleCard(Map<String, dynamic> rule, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: rule['color'].withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    rule['icon'],
                    color: rule['color'],
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    rule['title'],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                if (_isEditing)
                  PopupMenuButton(
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'edit',
                        child: Row(
                          children: [
                            Icon(Icons.edit, size: 20),
                            SizedBox(width: 8),
                            Text('Sửa'),
                          ],
                        ),
                      ),
                      const PopupMenuItem(
                        value: 'delete',
                        child: Row(
                          children: [
                            Icon(Icons.delete, size: 20, color: Colors.red),
                            SizedBox(width: 8),
                            Text('Xóa', style: TextStyle(color: Colors.red)),
                          ],
                        ),
                      ),
                    ],
                    onSelected: (value) {
                      if (value == 'edit') {
                        _showEditRuleDialog(rule);
                      } else if (value == 'delete') {
                        _deleteRule(rule['id']);
                      }
                    },
                  ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Details
            ...((rule['details'] as List<String>).asMap().entries.map((entry) {
              final idx = entry.key;
              final detail = entry.value;
              return Padding(
                padding: EdgeInsets.only(bottom: idx < (rule['details'] as List<String>).length - 1 ? 8 : 0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(width: 4),
                    Text(
                      '• ',
                      style: TextStyle(
                        fontSize: 16,
                        color: rule['color'],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        detail,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                          height: 1.6,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList()),
          ],
        ),
      ),
    );
  }

  void _showEditRuleDialog(Map<String, dynamic> rule) {
    final titleController = TextEditingController(text: rule['title']);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sửa nội quy'),
        content: SingleChildScrollView(
          child: TextField(
            controller: titleController,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Tiêu đề nội quy',
              border: OutlineInputBorder(),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                rule['title'] = titleController.text;
              });
              Navigator.pop(context);
            },
            child: const Text('Lưu'),
          ),
        ],
      ),
    );
  }

  void _deleteRule(String id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Xác nhận xóa'),
        content: const Text('Bạn có chắc muốn xóa nội quy này?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _rules.removeWhere((rule) => rule['id'] == id);
              });
              Navigator.pop(context);
            },
            child: const Text('Xóa', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
