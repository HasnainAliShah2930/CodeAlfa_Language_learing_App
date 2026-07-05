import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/di/injection_container.dart';
import '../../data/repositories/settings_repository_impl.dart';
import '../bloc/theme/theme_bloc.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late SettingsRepository _settingsRepository;
  int _dailyGoal = 15;
  String _reminderTime = '08:00';
  bool _reminderEnabled = true;

  @override
  void initState() {
    super.initState();
    _settingsRepository = sl<SettingsRepository>();
    _loadSettings();
  }

  void _loadSettings() {
    setState(() {
      _dailyGoal = _settingsRepository.getDailyGoal();
      _reminderTime = _settingsRepository.getReminderTime();
      _reminderEnabled = _settingsRepository.isReminderEnabled();
    });
  }

  Future<void> _selectTime(BuildContext context) async {
    final parts = _reminderTime.split(':');
    final initialTime = TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
    
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initialTime,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: Colors.white,
              onSurface: Theme.of(context).brightness == Brightness.light ? Colors.black : Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && mounted) {
      final newTime = '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
      await _settingsRepository.setReminderTime(newTime);
      setState(() => _reminderTime = newTime);
    }
  }

  void _showDailyGoalDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Set Daily Goal'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [5, 10, 15, 30, 45, 60].map((mins) {
                  return RadioListTile<int>(
                    title: Text('$mins Minutes'),
                    value: mins,
                    // ignore: deprecated_member_use
                    groupValue: _dailyGoal,
                    activeColor: AppColors.primary,
                    // ignore: deprecated_member_use
                    onChanged: (val) async {
                      if (val != null) {
                        await _settingsRepository.setDailyGoal(val);
                        setDialogState(() => _dailyGoal = val);
                        setState(() => _dailyGoal = val);
                        if (context.mounted) Navigator.pop(context);
                      }
                    },
                  );
                }).toList(),
              ),
            );
          }
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _buildSection(theme, 'Preferences'),
          BlocBuilder<ThemeBloc, ThemeState>(
            builder: (context, themeState) {
              return _buildSettingsTile(
                theme,
                Icons.dark_mode_outlined,
                'Dark Mode',
                trailing: Switch(
                  value: themeState.themeMode == ThemeMode.dark,
                  activeTrackColor: AppColors.primary.withValues(alpha: 0.5),
                  activeThumbColor: AppColors.primary,
                  onChanged: (v) => context.read<ThemeBloc>().add(ToggleTheme()),
                ),
              );
            },
          ),
          _buildSettingsTile(
            theme,
            Icons.timer_outlined,
            'Daily Learning Goal',
            trailing: Text('$_dailyGoal min', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
            onTap: _showDailyGoalDialog,
          ),
          _buildSettingsTile(
            theme,
            Icons.notifications_active_outlined,
            'Learning Reminder',
            trailing: Switch(
              value: _reminderEnabled,
              activeTrackColor: AppColors.primary.withValues(alpha: 0.5),
              activeThumbColor: AppColors.primary,
              onChanged: (v) async {
                await _settingsRepository.setReminderEnabled(v);
                setState(() => _reminderEnabled = v);
              },
            ),
          ),
          if (_reminderEnabled)
            _buildSettingsTile(
              theme,
              Icons.access_time,
              'Reminder Time',
              trailing: Text(_reminderTime, style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold)),
              onTap: () => _selectTime(context),
            ),
          const SizedBox(height: 24),
          _buildSection(theme, 'Legal & Support'),
          _buildSettingsTile(theme, Icons.help_outline, 'Help & Support', onTap: () => context.push('/help-support')),
          _buildSettingsTile(theme, Icons.privacy_tip_outlined, 'Privacy Policy', onTap: () => context.push('/privacy')),
          _buildSettingsTile(theme, Icons.description_outlined, 'Terms & Conditions', onTap: () => context.push('/terms')),
          _buildSettingsTile(theme, Icons.info_outline, 'About', onTap: () => context.push('/about')),
          const SizedBox(height: 24),
          _buildSettingsTile(theme, Icons.delete_outline, 'Reset Progress', isDestructive: true),
        ],
      ),
    );
  }

  Widget _buildSection(ThemeData theme, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0, left: 4),
      child: Text(
        title,
        style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold, color: Colors.grey),
      ),
    );
  }

  Widget _buildSettingsTile(ThemeData theme, IconData icon, String title,
      {String? subtitle, Widget? trailing, VoidCallback? onTap, bool isDestructive = false}) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      leading: Icon(icon, color: isDestructive ? Colors.red : (theme.brightness == Brightness.light ? Colors.grey.shade700 : Colors.white70)),
      title: Text(
        title,
        style: theme.textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.w500,
          color: isDestructive ? Colors.red : (theme.brightness == Brightness.light ? Colors.black : Colors.white),
        ),
      ),
      subtitle: subtitle != null ? Text(subtitle, style: theme.textTheme.bodySmall) : null,
      trailing: trailing ?? const Icon(Icons.chevron_right, size: 20, color: Colors.grey),
      onTap: onTap,
    );
  }
}
