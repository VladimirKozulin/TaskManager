import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:untitled/main.dart';

void main() {
  testWidgets('App starts with login screen', (WidgetTester tester) async {
    // Запуск приложения
    await tester.pumpWidget(const TaskManagerApp());

    // Проверка, что отображается экран входа
    expect(find.text('Task Manager'), findsOneWidget);
    expect(find.text('Войдите, чтобы продолжить'), findsOneWidget);
    
    // Проверка наличия полей ввода
    expect(find.byType(TextFormField), findsNWidgets(2));
    
    // Проверка наличия кнопки входа
    expect(find.text('Войти'), findsOneWidget);
  });

  testWidgets('Login form validation', (WidgetTester tester) async {
    await tester.pumpWidget(const TaskManagerApp());

    // Нажимаем кнопку входа без заполнения полей
    await tester.tap(find.text('Войти'));
    await tester.pump();

    // Проверяем, что появились сообщения об ошибках
    expect(find.text('Пожалуйста, введите логин'), findsOneWidget);
    expect(find.text('Пожалуйста, введите пароль'), findsOneWidget);
  });
}

