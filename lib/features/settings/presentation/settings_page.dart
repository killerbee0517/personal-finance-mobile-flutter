import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/auth/auth_providers.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/services/google_drive_providers.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final persistedAlerts =
        ref.watch(persistedAlertListProvider).asData?.value ?? const [];
    final auth = ref.watch(authControllerProvider);
    final users = ref.watch(authUsersProvider);
    final drive = ref.watch(googleDriveServiceProvider);
    final theme = Theme.of(context);

    return ListView(
      children: [
        const Text(
          'Settings',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: const Icon(Icons.notifications_outlined),
            title: const Text('Notification preferences'),
            subtitle: Text(
              'Local reminders active for ${persistedAlerts.length} alerts',
            ),
          ),
        ),
        const SizedBox(height: 10),
        const Card(
          child: ListTile(
            leading: Icon(Icons.cloud_off_rounded),
            title: Text('Backup & Sync'),
            subtitle: Text(
              'Offline-first mode enabled. Cloud sync will be added later.',
            ),
          ),
        ),
        const SizedBox(height: 10),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Google Drive Backup',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  drive.isConnected
                      ? 'Connected: ${drive.email}'
                      : 'Not connected. Sign in with your Google account to backup your data.',
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (!drive.isConnected)
                      FilledButton.icon(
                        onPressed: drive.isBusy
                            ? null
                            : () async {
                                final ok = await ref
                                    .read(googleDriveServiceProvider)
                                    .signIn();
                                if (!context.mounted) return;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      ok
                                          ? 'Google account connected'
                                          : 'Google sign-in cancelled',
                                    ),
                                  ),
                                );
                              },
                        icon: const Icon(Icons.login_rounded),
                        label: const Text('Connect Google'),
                      ),
                    if (drive.isConnected)
                      FilledButton.icon(
                        onPressed: drive.isBusy
                            ? null
                            : () async {
                                try {
                                  final fileName = await ref
                                      .read(googleDriveServiceProvider)
                                      .exportBackupExcel(
                                        db: ref.read(appDatabaseProvider),
                                        username:
                                            auth.currentUser?.label ??
                                            'user',
                                      );
                                  if (!context.mounted) return;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Backup uploaded to Google Drive as $fileName',
                                      ),
                                    ),
                                  );
                                } catch (e) {
                                  if (!context.mounted) return;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Backup failed: $e'),
                                    ),
                                  );
                                }
                              },
                        icon: const Icon(Icons.upload_file_rounded),
                        label: const Text('Export Excel To Drive'),
                      ),
                    if (drive.isConnected)
                      OutlinedButton.icon(
                        onPressed: drive.isBusy
                            ? null
                            : () async {
                                await ref
                                    .read(googleDriveServiceProvider)
                                    .signOut();
                              },
                        icon: const Icon(Icons.logout_rounded),
                        label: const Text('Disconnect'),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        if (auth.currentUser?.role == 'demo')
          Card(
            child: ListTile(
              leading: const Icon(Icons.restart_alt_rounded),
              title: const Text('Reset Demo Data'),
              subtitle: const Text(
                'Reloads the demo account with fresh sample records.',
              ),
              trailing: FilledButton(
                onPressed: () async {
                  final db = ref.read(appDatabaseProvider);
                  await db.resetWithSeed();
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Demo data reset complete')),
                  );
                },
                child: const Text('Reset'),
              ),
            ),
          ),
        if (auth.currentUser?.role == 'demo') const SizedBox(height: 10),
        if (auth.currentUser?.role == 'admin')
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Admin: User Management',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  users.when(
                    data: (list) => Column(
                      children: list
                          .map(
                            (u) => ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: CircleAvatar(
                                radius: 15,
                                child: Text(
                                  u.username.isNotEmpty
                                      ? u.username[0].toUpperCase()
                                      : 'U',
                                ),
                              ),
                              title: Text(u.username),
                              subtitle: Text('Role: ${u.role}'),
                              trailing: u.username == 'admin'
                                  ? const Text('protected')
                                  : IconButton(
                                      icon: const Icon(
                                        Icons.delete,
                                        color: Colors.red,
                                      ),
                                      onPressed: () async {
                                        await ref
                                            .read(authControllerProvider)
                                            .deleteUser(u.username);
                                        ref.invalidate(authUsersProvider);
                                      },
                                    ),
                            ),
                          )
                          .toList(),
                    ),
                    loading: () => const CircularProgressIndicator(),
                    error: (e, _) => Text('$e'),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: () async {
                        final username = TextEditingController();
                        final password = TextEditingController();
                        final role = TextEditingController(text: 'user');
                        await showDialog<void>(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: const Text('Create user'),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                TextField(
                                  controller: username,
                                  decoration: const InputDecoration(
                                    labelText: 'Username',
                                  ),
                                ),
                                TextField(
                                  controller: password,
                                  decoration: const InputDecoration(
                                    labelText: 'Password',
                                  ),
                                ),
                                TextField(
                                  controller: role,
                                  decoration: const InputDecoration(
                                    labelText: 'Role',
                                  ),
                                ),
                              ],
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx),
                                child: const Text('Cancel'),
                              ),
                              FilledButton(
                                onPressed: () async {
                                  await ref
                                      .read(authControllerProvider)
                                      .createUser(
                                        username: username.text.trim(),
                                        password: password.text,
                                        role: role.text.trim().isEmpty
                                            ? 'user'
                                            : role.text.trim(),
                                      );
                                  if (ctx.mounted) Navigator.pop(ctx);
                                },
                                child: const Text('Create'),
                              ),
                            ],
                          ),
                        );
                        ref.invalidate(authUsersProvider);
                      },
                      icon: const Icon(Icons.person_add),
                      label: const Text('Add user'),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
