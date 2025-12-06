# BTL House - Ứng Dụng Quản Lý Nhà Chia Sẻ

Đây là ứng dụng Flutter để quản lý các nhà chia sẻ, giúp các thành viên cộng sống quản lý công việc nhà, chi phí, và bảng tin.

## 📋 Cấu Trúc Dự Án

```
lib/
├── main.dart                   # 🏁 Điểm bắt đầu
├── constants/
│   └── app_colors.dart         # 🎨 Bảng màu Pastel
├── common_widgets/             # 🧩 Widget dùng chung
│   ├── custom_textfield.dart
│   ├── custom_button.dart
│   └── loading_indicator.dart
├── models/                     # 📦 Models dữ liệu
│   ├── user_profile.dart
│   └── house_model.dart
├── core/                       # ⚙️ Xử lý logic nền
│   ├── services/
│   │   ├── auth_service.dart   # Firebase Auth
│   │   └── firestore_service.dart # Firestore
│   └── utils/
│       └── app_utils.dart      # Tiện ích chung
└── features/                   # 🔥 Các chức năng chính
    ├── auth/
    │   ├── login_screen.dart
    │   └── register_screen.dart
    ├── house_setup/
    │   └── welcome_screen.dart
    ├── dashboard/
    │   └── main_layout.dart
    ├── bulletin/
    │   ├── models/
    │   │   └── shopping_item.dart
    │   ├── screens/
    │   │   ├── bulletin_screen.dart
    │   │   └── house_rules_screen.dart
    │   └── widgets/
    │       ├── note_card.dart
    │       └── add_item_dialog.dart
    ├── chores/
    │   └── screens/
    │       └── chore_list_screen.dart
    └── finance/
        └── screens/
            └── expense_list_screen.dart
```

## 🚀 Bắt Đầu

### Yêu Cầu
- Flutter SDK >= 3.0
- Dart >= 3.0
- Firebase CLI (cho integration Firebase)

### Cài Đặt

1. **Clone hoặc mở dự án:**
   ```bash
   cd btl_house
   ```

2. **Cài đặt dependencies:**
   ```bash
   flutter pub get
   ```

3. **Chạy ứng dụng:**
   ```bash
   flutter run
   ```

## 🎨 Bảng Màu Pastel

Ứng dụng sử dụng bảng màu Pastel nhẹ nhàng:
- **Primary Light:** `#FFF8F0` (Kem nhạt)
- **Accent Pink:** `#FFB6C1` (Hồng nhạt)
- **Accent Blue:** `#ADD8E6` (Xanh dương nhạt)
- **Accent Green:** `#C8E6C9` (Xanh lá nhạt)
- **Accent Yellow:** `#FFFACD` (Vàng nhạt)

Xem chi tiết tại `lib/constants/app_colors.dart`

## 📱 Các Chức Năng

### 1. Xác Thực (Auth)
- Đăng ký tài khoản mới
- Đăng nhập với email/password
- Quên mật khẩu (TODO)
- Hồ sơ người dùng

### 2. Thiết Lập Nhà (House Setup)
- Tạo nhà mới
- Tham gia nhà bằng mã mời
- Quản lý thành viên

### 3. Bảng Tin (Bulletin)
- Xem thông báo nhà
- Danh sách mua sắm
- Nội quy nhà
- Thêm/sửa/xóa mục mua sắm

### 4. Việc Nhà (Chores)
- Danh sách công việc nhà
- Gán công việc cho thành viên
- Đánh dấu hoàn thành (TODO)

### 5. Tài Chính (Finance)
- Theo dõi chi phí chung
- Chia sẻ hóa đơn
- Báo cáo chi tiêu (TODO)

## 🔧 Firebase Setup (TODO)

Cần kết nối:
1. Firebase Authentication
2. Cloud Firestore
3. Cloud Storage (cho ảnh đại diện)

## 📝 TO-DO

- [ ] Kết nối Firebase Authentication
- [ ] Kết nối Cloud Firestore
- [ ] Thêm upload ảnh cho profile/house
- [ ] Thêm notification
- [ ] Hoàn thành chức năng Việc Nhà
- [ ] Hoàn thành chức năng Tài Chính
- [ ] Test toàn bộ ứng dụng
- [ ] UI/UX refinement

## 📚 Tài Nguyên

- [Flutter Documentation](https://flutter.dev/docs)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Dart Documentation](https://dart.dev/guides)

## 👥 Tác Giả

BTL Project - 2024

## 📄 License

MIT License
