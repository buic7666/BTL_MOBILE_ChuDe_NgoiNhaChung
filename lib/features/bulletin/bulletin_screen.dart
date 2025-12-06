import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../constants/app_colors.dart';
import '../../core/services/auth_service.dart';
import '../../core/services/house_service.dart';
import 'rules_screen.dart';

class BulletinScreen extends StatefulWidget {
  const BulletinScreen({Key? key}) : super(key: key);

  @override
  State<BulletinScreen> createState() => _BulletinScreenState();
}

class _BulletinScreenState extends State<BulletinScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  // Mock data - Notes
  final List<Map<String, dynamic>> _notes = [
    {
      'id': '1',
      'title': 'Mật khẩu Wifi',
      'content': 'SSID: HouseWifi\nPassword: 123456789',
      'isPinned': true,
      'createdBy': 'Admin',
      'createdAt': DateTime.now().subtract(const Duration(days: 2)),
    },
    {
      'id': '2',
      'title': 'Số điện thoại chủ nhà',
      'content': '0123-456-789\nGọi khi cần sửa chữa hoặc khẩn cấp',
      'isPinned': true,
      'createdBy': 'Admin',
      'createdAt': DateTime.now().subtract(const Duration(days: 5)),
    },
  ];
  
  // Mock data - Shopping List
  final List<Map<String, dynamic>> _shoppingItems = [
    {
      'id': '1',
      'item': 'Giấy vệ sinh',
      'quantity': '2 cuộn',
      'addedBy': 'User A',
      'addedAt': DateTime.now().subtract(const Duration(hours: 3)),
      'isDone': false,
    },
    {
      'id': '2',
      'item': 'Nước rửa bát',
      'quantity': '1 chai',
      'addedBy': 'User B',
      'addedAt': DateTime.now().subtract(const Duration(hours: 5)),
      'isDone': false,
    },
    {
      'id': '3',
      'item': 'Gạo',
      'quantity': '5kg',
      'addedBy': 'User C',
      'addedAt': DateTime.now().subtract(const Duration(days: 1)),
      'isDone': true,
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _addNote() {
    final titleController = TextEditingController();
    final contentController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Thêm Ghi Chú Mới'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Tiêu đề',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: contentController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Nội dung',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.isNotEmpty) {
                setState(() {
                  _notes.insert(0, {
                    'id': DateTime.now().toString(),
                    'title': titleController.text,
                    'content': contentController.text,
                    'isPinned': false,
                    'createdBy': AuthService().currentUser?.name ?? 'User',
                    'createdAt': DateTime.now(),
                  });
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Thêm'),
          ),
        ],
      ),
    );
  }

  void _addShoppingItem() {
    final itemController = TextEditingController();
    final quantityController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Thêm Vật Phẩm Mua Sắm'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: itemController,
              decoration: const InputDecoration(
                labelText: 'Tên vật phẩm',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: quantityController,
              decoration: const InputDecoration(
                labelText: 'Số lượng (tùy chọn)',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          ElevatedButton(
            onPressed: () {
              if (itemController.text.isNotEmpty) {
                setState(() {
                  _shoppingItems.insert(0, {
                    'id': DateTime.now().toString(),
                    'item': itemController.text,
                    'quantity': quantityController.text,
                    'addedBy': AuthService().currentUser?.name ?? 'User',
                    'addedAt': DateTime.now(),
                    'isDone': false,
                  });
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Thêm'),
          ),
        ],
      ),
    );
  }

  void _togglePinNote(int index) {
    setState(() {
      _notes[index]['isPinned'] = !_notes[index]['isPinned'];
      // Sort: pinned items first
      _notes.sort((a, b) {
        if (a['isPinned'] == b['isPinned']) return 0;
        return a['isPinned'] ? -1 : 1;
      });
    });
  }

  void _deleteNote(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Xác nhận xóa'),
        content: const Text('Bạn có chắc muốn xóa ghi chú này?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          TextButton(
            onPressed: () {
              setState(() => _notes.removeAt(index));
              Navigator.pop(context);
            },
            child: const Text('Xóa', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _toggleShoppingItem(int index) {
    setState(() {
      _shoppingItems[index]['isDone'] = !_shoppingItems[index]['isDone'];
    });
  }

  void _deleteShoppingItem(int index) {
    setState(() => _shoppingItems.removeAt(index));
  }

  void _moveToExpense(int index) {
    // TODO: Implement move to expense module
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Chức năng chuyển sang Chi tiêu đang phát triển'),
        backgroundColor: Colors.orange,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final houseService = HouseService();
    final authService = AuthService();
    final houseName = houseService.getHouseName(authService.currentUser?.uid);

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
              'Bảng tin nhà',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xFF7B1FA2),
          unselectedLabelColor: AppColors.textSecondary,
          indicatorColor: const Color(0xFF7B1FA2),
          tabs: const [
            Tab(text: 'Ghi chú chung'),
            Tab(text: 'Danh sách mua sắm'),
            Tab(text: 'Nội quy'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Tab 1: Notes
          _buildNotesTab(),
          
          // Tab 2: Shopping List
          _buildShoppingListTab(),
          
          // Tab 3: Rules
          const RulesScreen(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (_tabController.index == 0) {
            _addNote();
          } else {
            _addShoppingItem();
          }
        },
        backgroundColor: const Color(0xFF7B1FA2),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildNotesTab() {
    if (_notes.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.note_outlined, size: 64, color: AppColors.textLight.withOpacity(0.5)),
            const SizedBox(height: 16),
            const Text(
              'Chưa có ghi chú nào',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
            ),
            const SizedBox(height: 8),
            const Text(
              'Bấm nút + để thêm ghi chú mới',
              style: TextStyle(color: AppColors.textLight, fontSize: 14),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _notes.length,
      itemBuilder: (context, index) {
        final note = _notes[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: note['isPinned']
                ? const BorderSide(color: Color(0xFF7B1FA2), width: 2)
                : BorderSide.none,
          ),
          child: InkWell(
            onTap: () {
              // Show full note detail
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Row(
                    children: [
                      Expanded(child: Text(note['title'])),
                      if (note['isPinned'])
                        const Icon(Icons.push_pin, color: Color(0xFF7B1FA2), size: 20),
                    ],
                  ),
                  content: SingleChildScrollView(
                    child: Text(note['content']),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Đóng'),
                    ),
                  ],
                ),
              );
            },
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (note['isPinned'])
                        const Icon(Icons.push_pin, color: Color(0xFF7B1FA2), size: 18),
                      if (note['isPinned']) const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          note['title'],
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      PopupMenuButton(
                        itemBuilder: (context) => [
                          PopupMenuItem(
                            value: 'pin',
                            child: Row(
                              children: [
                                Icon(
                                  note['isPinned'] ? Icons.push_pin_outlined : Icons.push_pin,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Text(note['isPinned'] ? 'Bỏ ghim' : 'Ghim'),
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
                          if (value == 'pin') {
                            _togglePinNote(index);
                          } else if (value == 'delete') {
                            _deleteNote(index);
                          }
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    note['content'],
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(Icons.person_outline, size: 14, color: AppColors.textLight),
                      const SizedBox(width: 4),
                      Text(
                        note['createdBy'],
                        style: const TextStyle(fontSize: 12, color: AppColors.textLight),
                      ),
                      const SizedBox(width: 16),
                      Icon(Icons.access_time, size: 14, color: AppColors.textLight),
                      const SizedBox(width: 4),
                      Text(
                        _formatTime(note['createdAt']),
                        style: const TextStyle(fontSize: 12, color: AppColors.textLight),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildShoppingListTab() {
    final activeItems = _shoppingItems.where((item) => !item['isDone']).toList();
    final doneItems = _shoppingItems.where((item) => item['isDone']).toList();

    if (_shoppingItems.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_cart_outlined, size: 64, color: AppColors.textLight.withOpacity(0.5)),
            const SizedBox(height: 16),
            const Text(
              'Danh sách mua sắm trống',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
            ),
            const SizedBox(height: 8),
            const Text(
              'Bấm nút + để thêm vật phẩm cần mua',
              style: TextStyle(color: AppColors.textLight, fontSize: 14),
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Active items
          if (activeItems.isNotEmpty) ...[
            const Text(
              'Cần mua',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            ...activeItems.map((item) => _buildShoppingItem(item, false)),
          ],
          
          // Done items
          if (doneItems.isNotEmpty) ...[
            const SizedBox(height: 24),
            const Text(
              'Đã mua',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 12),
            ...doneItems.map((item) => _buildShoppingItem(item, true)),
          ],
        ],
      ),
    );
  }

  Widget _buildShoppingItem(Map<String, dynamic> item, bool isDone) {
    final index = _shoppingItems.indexOf(item);
    
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Checkbox(
          value: item['isDone'],
          onChanged: (value) => _toggleShoppingItem(index),
          activeColor: AppColors.success,
        ),
        title: Text(
          item['item'],
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: isDone ? AppColors.textLight : AppColors.textPrimary,
            decoration: isDone ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (item['quantity'].isNotEmpty)
              Text(
                'Số lượng: ${item['quantity']}',
                style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
              ),
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.person_outline, size: 12, color: AppColors.textLight),
                const SizedBox(width: 4),
                Text(
                  item['addedBy'],
                  style: const TextStyle(fontSize: 12, color: AppColors.textLight),
                ),
                const SizedBox(width: 12),
                Icon(Icons.access_time, size: 12, color: AppColors.textLight),
                const SizedBox(width: 4),
                Text(
                  _formatTime(item['addedAt']),
                  style: const TextStyle(fontSize: 12, color: AppColors.textLight),
                ),
              ],
            ),
          ],
        ),
        trailing: PopupMenuButton(
          itemBuilder: (context) => [
            if (isDone)
              const PopupMenuItem(
                value: 'expense',
                child: Row(
                  children: [
                    Icon(Icons.attach_money, size: 20),
                    SizedBox(width: 8),
                    Text('Chuyển sang Chi tiêu'),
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
            if (value == 'delete') {
              _deleteShoppingItem(index);
            } else if (value == 'expense') {
              _moveToExpense(index);
            }
          },
        ),
      ),
    );
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final diff = now.difference(time);
    
    if (diff.inMinutes < 60) {
      return '${diff.inMinutes} phút trước';
    } else if (diff.inHours < 24) {
      return '${diff.inHours} giờ trước';
    } else if (diff.inDays < 7) {
      return '${diff.inDays} ngày trước';
    } else {
      return '${time.day}/${time.month}/${time.year}';
    }
  }
}
