import 'package:flutter/material.dart';

const _cranberry = Color(0xFF7A2E3A);
const _linen = Color(0xFFF4EDE1);
const _ink = Color(0xFF2C2521);

void main() {
  runApp(const AicChurchApp());
}

class AicChurchApp extends StatelessWidget {
  const AicChurchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AIC Church',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: _cranberry,
          surface: _linen,
        ),
        scaffoldBackgroundColor: _linen,
        useMaterial3: true,
      ),
      home: const _WelcomePage(),
    );
  }
}

class _WelcomePage extends StatelessWidget {
  const _WelcomePage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                DecoratedBox(
                  decoration: const BoxDecoration(
                    color: _cranberry,
                    shape: BoxShape.circle,
                  ),
                  child: const SizedBox(
                    width: 76,
                    height: 76,
                    child: Icon(Icons.church_rounded, color: _linen, size: 38),
                  ),
                ),
                const SizedBox(height: 28),
                Text(
                  'AIC Church',
                  style: Theme.of(context).textTheme.headlineMedium
                      ?.copyWith(color: _ink, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                Text(
                  'Your church community, in one place.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge
                      ?.copyWith(color: _ink.withValues(alpha: 0.72)),
                ),
                const SizedBox(height: 36),
                Text(
                  'The Android app is taking shape.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: _ink.withValues(alpha: 0.72)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
