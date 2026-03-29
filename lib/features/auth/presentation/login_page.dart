import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/auth/auth_providers.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _userCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _submittingGoogle = false;
  bool _submittingDemo = false;
  bool _submittingLocal = false;
  bool _showAdmin = false;

  @override
  void dispose() {
    _userCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authControllerProvider);
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Sign in with your Google account to continue.',
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 12),
                    if (auth.error != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Text(
                          auth.error!,
                          style: TextStyle(color: theme.colorScheme.error),
                        ),
                      ),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        icon: const Icon(Icons.account_circle_rounded),
                        onPressed: _submittingGoogle
                            ? null
                            : () async {
                                setState(() => _submittingGoogle = true);
                                final ok = await ref
                                    .read(authControllerProvider)
                                    .signInWithGoogle();
                                setState(() => _submittingGoogle = false);
                                if (!ok || !context.mounted) return;
                                context.go('/dashboard');
                              },
                        label: Text(
                          _submittingGoogle
                              ? 'Connecting Google...'
                              : 'Continue With Google',
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.play_circle_outline_rounded),
                        onPressed: _submittingDemo
                            ? null
                            : () async {
                                setState(() => _submittingDemo = true);
                                final ok = await ref
                                    .read(authControllerProvider)
                                    .signInDemo();
                                setState(() => _submittingDemo = false);
                                if (!ok || !context.mounted) return;
                                context.go('/dashboard');
                              },
                        label: Text(
                          _submittingDemo ? 'Opening demo...' : 'Try Demo Mode',
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextButton.icon(
                      onPressed: () {
                        setState(() => _showAdmin = !_showAdmin);
                      },
                      icon: Icon(
                        _showAdmin
                            ? Icons.keyboard_arrow_up_rounded
                            : Icons.keyboard_arrow_down_rounded,
                      ),
                      label: const Text('Admin login'),
                    ),
                    if (_showAdmin) ...[
                      const SizedBox(height: 8),
                      TextField(
                        controller: _userCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Username',
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _passCtrl,
                        obscureText: true,
                        decoration: const InputDecoration(
                          labelText: 'Password',
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: _submittingLocal
                              ? null
                              : () async {
                                  setState(() => _submittingLocal = true);
                                  final ok = await ref
                                      .read(authControllerProvider)
                                      .signIn(
                                        _userCtrl.text.trim(),
                                        _passCtrl.text,
                                      );
                                  setState(() => _submittingLocal = false);
                                  if (!ok || !context.mounted) return;
                                  context.go('/dashboard');
                                },
                          child: Text(
                            _submittingLocal
                                ? 'Signing in...'
                                : 'Sign in (Admin)',
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class BootPage extends StatelessWidget {
  const BootPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
