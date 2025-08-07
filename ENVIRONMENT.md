# Environment Configuration với .env Files

Dự án này được cấu hình để hỗ trợ nhiều môi trường: Development và Production sử dụng `.env` files để quản lý các thông tin nhạy cảm.

## 🏗️ Cấu trúc môi trường

### Files chính:
- `lib/main.dart` - Entry point mặc định (development)
- `lib/main_development.dart` - Entry point cho development
- `lib/main_production.dart` - Entry point cho production
- `lib/core/config/environment.dart` - Cấu hình môi trường
- `.env.development` - Environment variables cho development
- `.env.production` - Environment variables cho production (không commit)
- `.env.example` - Template cho environment variables

## � Setup Environment Variables

### 1. Tạo file .env từ template:
```bash
# Copy template và điều chỉnh values
cp .env.example .env.development
cp .env.example .env.production
```

### 2. Cấu hình .env.development:
```env
BASE_URL=https://api-dev.yourapp.com
APP_NAME=Study Flow Dev
GEMINI_API_KEY=your_dev_gemini_key
STRIPE_PUBLISHABLE_KEY=pk_test_...
STRIPE_SECRET_KEY=sk_test_...
LIVESTREAM_APP_ID=your_dev_app_id
LIVESTREAM_CHANNEL_NAME=testChannel
LIVESTREAM_TOKEN=your_dev_token
ENABLE_LOGGING=true
ENABLE_DEBUG_MODE=true
```

### 3. Cấu hình .env.production:
```env
BASE_URL=https://api.yourapp.com
APP_NAME=Study Flow
GEMINI_API_KEY=your_prod_gemini_key
STRIPE_PUBLISHABLE_KEY=pk_live_...
STRIPE_SECRET_KEY=sk_live_...
LIVESTREAM_APP_ID=your_prod_app_id
LIVESTREAM_CHANNEL_NAME=liveChannel
LIVESTREAM_TOKEN=your_prod_token
ENABLE_LOGGING=false
ENABLE_DEBUG_MODE=false
```

## �🚀 Cách chạy ứng dụng 

Chạy bằng scripts:  bash build_env.sh

### 1. Development Mode
```bash
# Chạy debug với main.dart (mặc định development)
flutter run

# Hoặc chạy với main_development.dart
flutter run -t lib/main_development.dart

# Build APK development
flutter build apk -t lib/main_development.dart --debug
```

### 2. Production Mode
```bash
# Chạy production
flutter run -t lib/main_production.dart --release

# Build APK production
flutter build apk -t lib/main_production.dart --release
```

### 3. Sử dụng script tự động
```bash
# Chạy script build
./build_env.sh

# Hoặc cấp quyền execute nếu cần
chmod +x build_env.sh && ./build_env.sh
```

## ⚙️ Cấu hình môi trường

### Development Environment:
- **App Name**: Study Flow Dev (từ .env)
- **Base URL**: Từ .env.development
- **Debug Mode**: Bật
- **Logging**: Bật
- **Application ID**: com.studyflow.app.dev
- **API Keys**: Development keys từ .env

### Production Environment:
- **App Name**: Study Flow (từ .env)
- **Base URL**: Từ .env.production
- **Debug Mode**: Tắt (từ .env)
- **Logging**: Tắt (từ .env)
- **Application ID**: com.studyflow.app
- **API Keys**: Production keys từ .env

## 🔐 Bảo mật API Keys

### ⚠️ Quan trọng:
1. **KHÔNG commit `.env.production`** - File này đã được thêm vào `.gitignore`
2. **Sử dụng `.env.development`** cho team development
3. **Sao chép `.env.example`** để tạo file .env mới
4. **Thay thế placeholder values** bằng keys thực tế
5. **Sử dụng environment variables** trong CI/CD cho production

### Fallback Values:
Nếu .env file không tồn tại hoặc thiếu values, hệ thống sẽ sử dụng fallback values từ code.

## 📱 Android Flavors

Dự án hỗ trợ Android flavors:
- `development`: com.studyflow.app.dev
- `production`: com.studyflow.app

```bash
# Build specific flavor
flutter build apk --flavor development -t lib/main_development.dart
flutter build apk --flavor production -t lib/main_production.dart
```

## 🏃‍♂️ Quick Commands

```bash
# Development với .env
flutter run -t lib/main_development.dart

# Production với .env
flutter run -t lib/main_production.dart --release

# Install dependencies
flutter pub get

# Clean build
flutter clean && flutter pub get

# Build release APK
flutter build apk -t lib/main_production.dart --release
```

## 🔧 Thêm Environment Variables mới

### 1. Thêm vào .env files:
```env
# .env.development
NEW_API_KEY=dev_value

# .env.production  
NEW_API_KEY=prod_value
```

### 2. Cập nhật Environment class:
```dart
static String get newApiKey {
  return dotenv.env['NEW_API_KEY'] ?? _getFallbackNewApiKey();
}

static String _getFallbackNewApiKey() {
  switch (_currentEnvironment) {
    case EnvironmentType.development:
      return 'fallback_dev_value';
    case EnvironmentType.production:
      return 'fallback_prod_value';
  }
}
```

## 📋 Environment Variables List

| Variable | Development | Production | Description |
|----------|-------------|------------|-------------|
| BASE_URL | api-dev.yourapp.com | api.yourapp.com | API Base URL |
| APP_NAME | Study Flow Dev | Study Flow | App Display Name |
| GEMINI_API_KEY | dev_key | prod_key | Gemini AI API Key |
| STRIPE_PUBLISHABLE_KEY | pk_test_... | pk_live_... | Stripe Public Key |
| STRIPE_SECRET_KEY | sk_test_... | sk_live_... | Stripe Secret Key |
| LIVESTREAM_APP_ID | dev_app_id | prod_app_id | LiveStream App ID |
| LIVESTREAM_CHANNEL_NAME | testChannel | liveChannel | Default Channel |
| LIVESTREAM_TOKEN | dev_token | prod_token | LiveStream Token |
| ENABLE_LOGGING | true | false | Enable Debug Logging |
| ENABLE_DEBUG_MODE | true | false | Enable Debug Features |
