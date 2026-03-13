const fs = require('fs');
const path = require('path');

const base = 'C:\\Users\\prns-\\Desktop\\aqari_app\\lib';

// Files to delete and recreate
const filesToDelete = [
  'main.dart',
  'core\\constants\\dummy_data.dart',
  'screens\\home\\home_screen.dart',
  'screens\\property_details\\property_details_screen.dart',
  'screens\\projects\\projects_screen.dart',
];

// Delete specific files
filesToDelete.forEach(f => {
  const fp = path.join(base, f);
  try { fs.unlinkSync(fp); console.log('DELETED: ' + f); }
  catch(e) { console.log('SKIP_DEL: ' + f + ' (' + e.code + ')'); }
});

// Delete all files in auth dir
const authDir = path.join(base, 'screens', 'auth');
try {
  const items = fs.readdirSync(authDir);
  items.forEach(item => {
    const fp = path.join(authDir, item);
    try {
      if (fs.statSync(fp).isFile()) {
        fs.unlinkSync(fp);
        console.log('DELETED auth: ' + item);
      }
    } catch(e) { console.log('SKIP auth: ' + item); }
  });
} catch(e) {
  console.log('AUTH DIR: ' + e.code);
  fs.mkdirSync(authDir, { recursive: true });
}

console.log('DELETION COMPLETE');
console.log('Now recreating files...');

// Ensure directories exist
const dirs = [
  path.join(base, 'core', 'constants'),
  path.join(base, 'screens', 'home'),
  path.join(base, 'screens', 'property_details'),
  path.join(base, 'screens', 'projects'),
  path.join(base, 'screens', 'auth'),
];
dirs.forEach(d => fs.mkdirSync(d, { recursive: true }));

// Write main.dart
fs.writeFileSync(path.join(base, 'main.dart'), `import 'package:flutter/material.dart';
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
            title: '\u0639\u0642\u0627\u0631\u064A',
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
`, 'utf8');
console.log('CREATED: main.dart');

console.log('main.dart done. Run _recreate2.js for remaining files.');
