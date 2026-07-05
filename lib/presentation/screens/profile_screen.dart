import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/di/injection_container.dart';
import '../../data/repositories/settings_repository_impl.dart';
import '../bloc/auth/auth_bloc.dart';
import '../bloc/auth/auth_event.dart';
import '../bloc/auth/auth_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _logout(BuildContext context) {
    context.read<AuthBloc>().add(AuthLogoutRequested());
    context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    final settings = sl<SettingsRepository>();
    final dailyGoal = settings.getDailyGoal();
    final reminderTime = settings.getReminderTime();
    final reminderEnabled = settings.isReminderEnabled();

    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        final user = (state is AuthAuthenticated) ? state.user : null;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Profile'),
            centerTitle: true,
            actions: [
              IconButton(
                onPressed: () => context.push('/settings'),
                icon: const Icon(Icons.settings_outlined),
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: AppColors.primary,
                  backgroundImage: user?.profileImage != null ? NetworkImage(user!.profileImage!) : null,
                  child: user?.profileImage == null
                    ? Text(
                        user != null && user.name.isNotEmpty ? user.name.substring(0, 1).toUpperCase() : 'U',
                        style: const TextStyle(fontSize: 40, color: Colors.white, fontWeight: FontWeight.bold),
                      )
                    : null,
                ),
                const SizedBox(height: 16),
                Text(
                  user?.name ?? 'Guest User',
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                Text(
                  user?.email ?? 'guest@example.com',
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 32),
                _buildProfileItem(context, Icons.language, 'My Languages', '', onTap: () => context.push('/language-selection')),
                _buildProfileItem(context, Icons.emoji_events_outlined, 'Achievements', '', onTap: () => context.push('/achievements')),
                _buildProfileItem(context, Icons.timer_outlined, 'Daily Goal', '$dailyGoal min', onTap: () => context.push('/settings')),
                _buildProfileItem(context, Icons.notifications_none, 'Reminders', reminderEnabled ? reminderTime : 'Off', onTap: () => context.push('/settings')),
                _buildProfileItem(context, Icons.help_outline, 'Help & Support', '', onTap: () => context.push('/help-support')),
                _buildProfileItem(context, Icons.logout, 'Log Out', '', isDestructive: true, onTap: () => _logout(context)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildProfileItem(BuildContext context, IconData icon, String title, String trailing, {bool isDestructive = false, VoidCallback? onTap}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 5)],
          ),
          child: Row(
            children: [
              Icon(icon, color: isDestructive ? Colors.red : Colors.grey.shade700),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: isDestructive ? Colors.red : Colors.black,
                  ),
                ),
              ),
              if (trailing.isNotEmpty)
                Text(trailing, style: TextStyle(color: Colors.grey.shade500, fontSize: 13)),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right, size: 20, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
