import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../core/services/auth_service.dart';
import '../../core/services/house_service.dart';
import '../bulletin/bulletin_screen.dart';

class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({Key? key}) : super(key: key);

  // Helper function để lấy lời chào theo thời gian
  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour < 12) {
      return 'Chào buổi sáng,';
    } else if (hour >= 12 && hour < 18) {
      return 'Chào buổi chiều,';
    } else {
      return 'Chào buổi tối,';
    }
  }

  Future<bool> _onWillPop(BuildContext context) async {
    // Hiển thị dialog xác nhận đăng xuất
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Xác nhận đăng xuất'),
            content: const Text('Bạn có muốn đăng xuất khỏi ứng dụng?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Hủy'),
              ),
              TextButton(
                onPressed: () async {
                  // Đăng xuất
                  final authService = AuthService();
                  await authService.logout();
                  if (context.mounted) {
                    Navigator.of(context).pop(true);
                  }
                },
                child: const Text('Đăng xuất', style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
        ) ??
        false;
  }

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    final houseService = HouseService();
    final currentUser = authService.currentUser;

    // Lấy thông tin người dùng động
    final String displayName = currentUser?.name ?? 'Người dùng ẩn danh';
    final String avatarUrl = currentUser?.avatar ?? 'https://ui-avatars.com/api/?name=${Uri.encodeComponent(displayName)}&background=E6D7F0&color=7B1FA2&size=128';
    
    // Lấy tên nhà động từ HouseService theo userId
    final String roomName = houseService.getHouseName(currentUser?.uid);

    return WillPopScope(
      onWillPop: () => _onWillPop(context),
      child: Scaffold(
        backgroundColor: AppColors.bgLight,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
            onPressed: () async {
              // Màn hình đầu tiên - hiển thị dialog đăng xuất
              final shouldLogout = await _onWillPop(context);
              if (shouldLogout && context.mounted) {
                Navigator.of(context).pop();
              }
            },
          ),
          title: Text(
            houseService.getHouseName(currentUser?.uid),
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ========== KHỐI 1: HEADER (ROOM + BELL) ==========
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(width: 40),
                    Text(
                      roomName,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    IconButton(
                      icon: const Icon(Icons.notifications_none, color: AppColors.textPrimary),
                      onPressed: () {},
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // ========== KHỐI 2: USER INFO ==========
                Row(
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundColor: AppColors.accentPurple,
                      backgroundImage: NetworkImage(avatarUrl),
                      onBackgroundImageError: (_, __) {
                        // Nếu load ảnh lỗi, sẽ hiển thị icon mặc định
                      },
                      child: currentUser?.avatar == null
                          ? const Icon(Icons.person, size: 40, color: Colors.white)
                          : null,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _getGreeting(),
                            style: TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '$displayName!',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 36),

                // ========== KHỐI 3: MENU CARDS ==========
                MenuCard(
                  icon: Icons.cleaning_services_outlined,
                  title: 'QUẢN LÝ VIỆC NHÀ',
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF9C3E), Color(0xFFFF7043)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  onTap: () {},
                ),
                const SizedBox(height: 16),
                MenuCard(
                  icon: Icons.account_balance_wallet_outlined,
                  title: 'TÀI CHÍNH & CHIA TIỀN',
                  gradient: const LinearGradient(
                    colors: [Color(0xFF66BB6A), Color(0xFF43A047)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  onTap: () {},
                ),
                const SizedBox(height: 16),
                MenuCard(
                  icon: Icons.dashboard_outlined,
                  title: 'BẢNG TIN & TIỆN ÍCH',
                  gradient: const LinearGradient(
                    colors: [Color(0xFF5C9CFF), Color(0xFF1E88E5)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const BulletinScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
      ), // Đóng WillPopScope
    );
  }
}

/// ========== MENU CARD WIDGET ==========
class MenuCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final LinearGradient gradient;
  final VoidCallback? onTap;

  const MenuCard({
    Key? key,
    required this.icon,
    required this.title,
    required this.gradient,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 130,
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: Colors.white),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 14,
                letterSpacing: 0.5,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
