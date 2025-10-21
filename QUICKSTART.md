# Быстрый старт - Task Manager App

## Минимальные шаги для запуска

### 1️⃣ Установка зависимостей
```bash
flutter pub get
```

### 2️⃣ Запуск приложения
```bash
flutter run
```

### 3️⃣ Вход в систему
- **Логин:** `admin`
- **Пароль:** `1234`

## Доступные команды

### Проверка устройств
```bash
flutter devices
```

### Запуск на конкретном устройстве
```bash
flutter run -d <device-id>
```

### Запуск веб-версии
```bash
flutter run -d chrome
```

### Проверка кода
```bash
flutter analyze
```

### Форматирование кода
```bash
flutter format lib/
```

### Очистка проекта
```bash
flutter clean
flutter pub get
```

## Возможные проблемы и решения

### ❌ "Flutter not found"
**Решение:** Установите Flutter SDK с официального сайта: https://flutter.dev/docs/get-started/install

### ❌ "No devices found"
**Решение для Android:**
1. Установите Android Studio
2. Создайте виртуальное устройство (AVD)
3. Запустите эмулятор

**Решение для iOS (только macOS):**
1. Установите Xcode
2. Запустите симулятор: `open -a Simulator`

**Решение для веб:**
```bash
flutter config --enable-web
flutter run -d chrome
```

### ❌ Ошибки после клонирования
```bash
flutter clean
flutter pub get
flutter run
```

### ❌ Зависимости не устанавливаются
```bash
flutter pub cache repair
flutter pub get
```

## Функциональность приложения

✅ Вход с логином и паролем  
✅ Просмотр списка задач  
✅ Добавление новых задач  
✅ Отметка задач как выполненных  
✅ Удаление задач  
✅ Статистика по задачам  
✅ Pull-to-refresh  

## Структура проекта

```
lib/
├── models/         # Модели данных
├── screens/        # Экраны приложения
├── services/       # Бизнес-логика
├── widgets/        # UI компоненты
└── main.dart       # Точка входа
```

## Дополнительная информация

Подробное описание проекта и архитектуры смотрите в:
- `README.md` - полная документация
- `ARCHITECTURE.md` - описание архитектуры

## Поддержка

Если возникли проблемы, создайте issue в репозитории проекта.
