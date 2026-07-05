import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

abstract class SettingsRepository {
  bool isOnboardingCompleted();
  Future<void> setOnboardingCompleted(bool completed);
  ThemeMode getThemeMode();
  Future<void> setThemeMode(ThemeMode mode);
  int getSelectedLanguageId();
  Future<void> setSelectedLanguageId(int id);
  int getLastActiveLessonId();
  Future<void> setLastActiveLessonId(int id);
  int getDailyGoal();
  Future<void> setDailyGoal(int minutes);
  String getReminderTime();
  Future<void> setReminderTime(String time);
  bool isReminderEnabled();
  Future<void> setReminderEnabled(bool enabled);
}

class SettingsRepositoryImpl implements SettingsRepository {
  final Box settingsBox;

  SettingsRepositoryImpl(this.settingsBox);

  @override
  bool isOnboardingCompleted() {
    return settingsBox.get('onboardingCompleted', defaultValue: false);
  }

  @override
  Future<void> setOnboardingCompleted(bool completed) async {
    await settingsBox.put('onboardingCompleted', completed);
  }

  @override
  ThemeMode getThemeMode() {
    final mode = settingsBox.get('themeMode', defaultValue: 'light');
    return mode == 'dark' ? ThemeMode.dark : ThemeMode.light;
  }

  @override
  Future<void> setThemeMode(ThemeMode mode) async {
    await settingsBox.put('themeMode', mode == ThemeMode.dark ? 'dark' : 'light');
  }

  @override
  int getSelectedLanguageId() {
    return settingsBox.get('selectedLanguageId', defaultValue: 1);
  }

  @override
  Future<void> setSelectedLanguageId(int id) async {
    await settingsBox.put('selectedLanguageId', id);
  }

  @override
  int getLastActiveLessonId() {
    return settingsBox.get('lastActiveLessonId', defaultValue: 1);
  }

  @override
  Future<void> setLastActiveLessonId(int id) async {
    await settingsBox.put('lastActiveLessonId', id);
  }

  @override
  int getDailyGoal() {
    return settingsBox.get('dailyGoal', defaultValue: 15);
  }

  @override
  Future<void> setDailyGoal(int minutes) async {
    await settingsBox.put('dailyGoal', minutes);
  }

  @override
  String getReminderTime() {
    return settingsBox.get('reminderTime', defaultValue: '08:00');
  }

  @override
  Future<void> setReminderTime(String time) async {
    await settingsBox.put('reminderTime', time);
  }

  @override
  bool isReminderEnabled() {
    return settingsBox.get('reminderEnabled', defaultValue: true);
  }

  @override
  Future<void> setReminderEnabled(bool enabled) async {
    await settingsBox.put('reminderEnabled', enabled);
  }
}
