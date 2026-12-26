import 'package:flutter/material.dart';
import '../domain/app_settings.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.settingsStore,
  });

  final AppSettingsStore settingsStore;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: settingsStore,
      builder: (context, _) {
        final theme = Theme.of(context);
        final s = settingsStore.settings;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Settings'),
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
            children: [
              // Theme Selection
              _SettingsSection(
                title: 'Theme Selection',
                icon: Icons.palette_outlined,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Choose how MarabuBridge looks on your device.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: SegmentedButton<ThemeMode>(
                        segments: const [
                          ButtonSegment<ThemeMode>(
                            value: ThemeMode.system,
                            icon: Icon(Icons.brightness_auto_rounded),
                            label: Text('System'),
                          ),
                          ButtonSegment<ThemeMode>(
                            value: ThemeMode.light,
                            icon: Icon(Icons.light_mode_outlined),
                            label: Text('Light'),
                          ),
                          ButtonSegment<ThemeMode>(
                            value: ThemeMode.dark,
                            icon: Icon(Icons.dark_mode_outlined),
                            label: Text('Dark'),
                          ),
                        ],
                        selected: {s.themeMode},
                        onSelectionChanged: (selection) =>
                            settingsStore.setThemeMode(selection.first),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Notifications
              _SettingsSection(
                title: 'Notifications',
                icon: Icons.notifications_outlined,
                child: Column(
                  children: [
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      value: s.lessonReminders,
                      onChanged: settingsStore.setLessonReminders,
                      title: const Text('Lesson & Practice Reminders'),
                      subtitle: const Text(
                        'Gentle nudges to continue saved craft modules',
                      ),
                    ),
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      value: s.mentorshipAlerts,
                      onChanged: settingsStore.setMentorshipAlerts,
                      title: const Text('Mentorship Status Updates'),
                      subtitle: const Text(
                        'Alerts when an artisan responds to a request',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Language Preferences
              _SettingsSection(
                title: 'Language Preferences',
                icon: Icons.translate_rounded,
                child: DropdownButtonFormField<String>(
                  initialValue: kSupportedLanguages.contains(s.language)
                      ? s.language
                      : kSupportedLanguages.first,
                  decoration: InputDecoration(
                    labelText: 'Preferred App & Story Language',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  items: kSupportedLanguages
                      .map(
                        (lang) => DropdownMenuItem<String>(
                          value: lang,
                          child: Text(lang),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      settingsStore.setLanguage(value);
                    }
                  },
                ),
              ),
              const SizedBox(height: 16),

              // Accessibility
              _SettingsSection(
                title: 'Accessibility',
                icon: Icons.accessibility_new_rounded,
                child: Column(
                  children: [
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      value: s.largeText,
                      onChanged: settingsStore.setLargeText,
                      title: const Text('Larger Text Scale'),
                      subtitle: const Text(
                        'Increase reading comfort across lessons and stories',
                      ),
                    ),
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      value: s.highContrast,
                      onChanged: settingsStore.setHighContrast,
                      title: const Text('High-Contrast Borders'),
                      subtitle: const Text(
                        'Strengthen card outlines and control visibility',
                      ),
                    ),
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      value: s.reduceMotion,
                      onChanged: settingsStore.setReduceMotion,
                      title: const Text('Reduce Motion'),
                      subtitle: const Text(
                        'Minimize page transition animations',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // App Information
              _SettingsSection(
                title: 'App Information',
                icon: Icons.info_outline_rounded,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _InfoRow(label: 'App Name', value: 'MarabuBridge'),
                    const _InfoRow(label: 'Version', value: '1.0.0+1'),
                    const _InfoRow(
                      label: 'Storage Mode',
                      value: 'Offline-first (Local Preferences)',
                    ),
                    const _InfoRow(
                      label: 'Mission',
                      value: 'Preserving traditional Indian artisan skills',
                    ),
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        onPressed: () {
                          settingsStore.resetDefaults();
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              const SnackBar(
                                content: Text('Settings restored to defaults.'),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                        },
                        icon: const Icon(Icons.restore_rounded, size: 18),
                        label: const Text('Reset to Defaults'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SettingsSection extends StatelessWidget {
  const _SettingsSection({
    required this.title,
    required this.icon,
    required this.child,
  });

  final String title;
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: theme.colorScheme.outline.withValues(alpha: 0.22),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
