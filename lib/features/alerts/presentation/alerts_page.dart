import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';

class AlertsPage extends ConsumerWidget {
  const AlertsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final events = ref.watch(persistedAlertListProvider);
    final theme = Theme.of(context);

    return ListView(
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
            ),
          ),
          child: Text(
            'Alerts Center',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(height: 14),
        events.when(
          data: (items) {
            if (items.isEmpty) {
              return Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  leading: const Icon(
                    Icons.check_circle_outline,
                    color: Colors.green,
                  ),
                  title: Text(
                    'All clear',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: const Text('No alerts due in next 30 days.'),
                ),
              );
            }
            return Column(
              children: items
                  .map(
                    (e) => Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        leading: const Icon(
                          Icons.notifications_active_rounded,
                          color: Colors.orange,
                        ),
                        title: Text(e.title),
                        subtitle: Text('Due on ${e.dueDate}  •  ${e.status}'),
                        trailing: e.status == 'read'
                            ? const Icon(
                                Icons.check_circle,
                                color: Colors.green,
                              )
                            : TextButton(
                                onPressed: () async {
                                  await ref
                                      .read(appDatabaseProvider)
                                      .markAlertRead(e.id);
                                },
                                child: const Text('Mark read'),
                              ),
                      ),
                    ),
                  )
                  .toList(),
            );
          },
          loading: () => const Padding(
            padding: EdgeInsets.only(top: 24),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (e, _) => Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text('Could not load alerts: $e'),
            ),
          ),
        ),
      ],
    );
  }
}
