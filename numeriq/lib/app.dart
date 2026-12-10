import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/app_state.dart';

class NumeriQApp extends ConsumerWidget {
  const NumeriQApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ready = ref.watch(appControllerProvider.select((s) => s.ready));
    final a11y = ref.watch(appControllerProvider.select((s) => s.a11y));
    final router = ref.watch(routerProvider);

    if (!ready) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.build(
          highContrast: false,
          dyslexiaFont: false,
          textScale: 1,
        ),
        home: const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
      );
    }

    return MaterialApp.router(
      title: 'NumeriQ',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.build(
        highContrast: a11y.highContrast,
        dyslexiaFont: a11y.dyslexiaFont,
        textScale: a11y.textScale,
      ),
      routerConfig: router,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(a11y.textScale),
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
