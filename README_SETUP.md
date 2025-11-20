# Настройка Firebase

## Инструкция по настройке

1. Создайте проект Firebase в [консоли Firebase](https://console.firebase.google.com/)

2. Установите FlutterFire CLI:
```bash
dart pub global activate flutterfire_cli
```

3. Сгенерируйте файл firebase_options.dart:
```bash
flutterfire configure
```

4. Включите Authentication в консоли Firebase:
   - Откройте раздел Authentication
   - На вкладке Sign-in method включите:
     - Email/Password
     - Google

## Структура проекта

- `lib/main.dart` - Главный файл приложения
- `lib/providers/locale_provider.dart` - Провайдер для переключения языков
- `lib/services/google_auth_service.dart` - Сервис для Google авторизации
- `lib/l10n/` - Файлы локализации (автоматически генерируются)

## Запуск

```bash
flutter pub get
flutter gen-l10n
flutter run -d chrome
```