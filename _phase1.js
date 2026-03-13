const fs = require('fs');
const path = require('path');
const base = 'C:\\Users\\prns-\\Desktop\\aqari_app\\lib';

// Delete then write
function writeFile(rel, content) {
  const full = path.join(base, rel);
  fs.mkdirSync(path.dirname(full), { recursive: true });
  try { fs.unlinkSync(full); } catch(e) {}
  fs.writeFileSync(full, content, 'utf8');
  console.log('OK: ' + rel);
}

writeFile('main.dart', `import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'blocs/theme/theme_cubit.dart';
import 'core/theme/app_theme.dart';
import 'screens/auth/login_screen.dart';

void main() {
  runApp(const AqariApp());
}

class AqariApp extends StatelessWidget {
  const AqariApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ThemeCubit(),
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp(
            title: '\\u0639\\u0642\\u0627\\u0631\\u064a',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeMode,
            locale: const Locale('ar', 'SA'),
            home: const LoginScreen(),
            builder: (context, child) {
              return Directionality(
                textDirection: TextDirection.rtl,
                child: child!,
              );
            },
          );
        },
      ),
    );
  }
}
`);

console.log('Phase 1 done');
`);
