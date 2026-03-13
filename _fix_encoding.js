const fs = require('fs');
const path = require('path');

const base = 'C:\\Users\\prns-\\Desktop\\aqari_app\\lib';

const files = {
  [path.join(base, 'main.dart')]: `import 'package:flutter/material.dart';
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
            title: '\u0639\u0642\u0627\u0631\u064a',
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
`,

  [path.join(base, 'core', 'constants', 'dummy_data.dart')]: `import '../../models/property_model.dart';

class DummyData {
  static List<Property> get properties => [
        Property(
          id: '1',
          title: '\u0634\u0642\u0629 \u0641\u0627\u062e\u0631\u0629 \u0641\u064a \u062d\u064a \u0627\u0644\u0646\u062e\u064a\u0644',
          description: '\u0634\u0642\u0629 \u0641\u0627\u062e\u0631\u0629 \u0628\u062a\u0635\u0645\u064a\u0645 \u0639\u0635\u0631\u064a\u060c \u062a\u0634\u0637\u064a\u0628 \u0633\u0648\u0628\u0631 \u062f\u064a\u0644\u0648\u0643\u0633\u060c \u0642\u0631\u064a\u0628\u0629 \u0645\u0646 \u062c\u0645\u064a\u0639 \u0627\u0644\u062e\u062f\u0645\u0627\u062a.',
          type: '\u0634\u0642\u0629',
          listingType: '\u0644\u0644\u0628\u064a\u0639',
          price: 850000,
          priceLabel: '850,000 \u0631\u064a\u0627\u0644',
          location: '\u062d\u064a \u0627\u0644\u0646\u062e\u064a\u0644\u060c \u0627\u0644\u0631\u064a\u0627\u0636',
          city: '\u0627\u0644\u0631\u064a\u0627\u0636',
          neighborhood: '\u062d\u064a \u0627\u0644\u0646\u062e\u064a\u0644',
          area: 180,
          bedrooms: 3,
          bathrooms: 2,
          livingRooms: 2,
          images: [
            'https://images.unsplash.com/photo-1545324418-cc1a3fa10c00?w=800',
            'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800',
            'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=800',
          ],
          agentId: 'a1',
          agentName: '\u0623\u062d\u0645\u062f \u0627\u0644\u0639\u062a\u064a\u0628\u064a',
          agentPhone: '+966501234567',
          agentAvatar: 'https://i.pravatar.cc/150?img=11',
          isVerified: true,
          isFeatured: true,
          createdAt: DateTime.now().subtract(const Duration(days: 2)),
        ),
        Property(
          id: '2',
          title: '\u0641\u064a\u0644\u0627 \u0645\u0639 \u0645\u0633\u0628\u062d \u062e\u0627\u0635',
          description: '\u0641\u064a\u0644\u0627 \u0648\u0627\u0633\u0639\u0629 \u0645\u0639 \u0645\u0633\u0628\u062d \u062e\u0627\u0635 \u0648\u062d\u062f\u064a\u0642\u0629\u060c \u0645\u0648\u0642\u0639 \u0645\u0645\u064a\u0632.',
          type: '\u0641\u064a\u0644\u0627',
          listingType: '\u0644\u0644\u0628\u064a\u0639',
          price: 2500000,
          priceLabel: '2,500,000 \u0631\u064a\u0627\u0644',
          location: '\u062d\u064a \u0627\u0644\u0645\u0644\u0642\u0627\u060c \u0627\u0644\u0631\u064a\u0627\u0636',
          city: '\u0627\u0644\u0631\u064a\u0627\u0636',
          neighborhood: '\u062d\u064a \u0627\u0644\u0645\u0644\u0642\u0627',
          area: 450,
          bedrooms: 5,
          bathrooms: 4,
          livingRooms: 3,
          images: [
            'https://images.unsplash.com/photo-1613490493576-7fde63acd811?w=800',
            'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800',
            'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800',
          ],
          agentId: 'a2',
          agentName: '\u0645\u062d\u0645\u062f \u0627\u0644\u0634\u0645\u0631\u064a',
          agentPhone: '+966509876543',
          agentAvatar: 'https://i.pravatar.cc/150?img=12',
          isVerified: true,
          isFeatured: true,
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
        ),
        Property(
          id: '3',
          title: '\u0634\u0642\u0629 \u062c\u062f\u064a\u062f\u0629 \u0644\u0644\u0625\u064a\u062c\u0627\u0631',
          description: '\u0634\u0642\u0629 \u062c\u062f\u064a\u062f\u0629 \u0628\u0645\u0648\u0642\u0639 \u0645\u0645\u062a\u0627\u0632 \u0642\u0631\u064a\u0628\u0629 \u0645\u0646 \u0627\u0644\u0645\u0631\u0627\u0643\u0632 \u0627\u0644\u062a\u062c\u0627\u0631\u064a\u0629.',
          type: '\u0634\u0642\u0629',
          listingType: '\u0644\u0644\u0625\u064a\u062c\u0627\u0631',
          price: 45000,
          priceLabel: '45,000 \u0631\u064a\u0627\u0644/\u0633\u0646\u0629',
          location: '\u0637\u0631\u064a\u0642 \u0627\u0644\u0645\u0644\u0643 \u0641\u0647\u062f\u060c \u0627\u0644\u0631\u064a\u0627\u0636',
          city: '\u0627\u0644\u0631\u064a\u0627\u0636',
          neighborhood: '\u0637\u0631\u064a\u0642 \u0627\u0644\u0645\u0644\u0643 \u0641\u0647\u062f',
          area: 150,
          bedrooms: 2,
          bathrooms: 2,
          livingRooms: 1,
          images: [
            'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=800',
            'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800',
          ],
          agentId: 'a3',
          agentName: '\u062e\u0627\u0644\u062f \u0627\u0644\u0633\u0628\u064a\u0639\u064a',
          agentPhone: '+966505551234',
          agentAvatar: 'https://i.pravatar.cc/150?img=13',
          isVerified: false,
          isFeatured: false,
          createdAt: DateTime.now().subtract(const Duration(days: 5)),
        ),
        Property(
          id: '4',
          title: '\u0639\u0645\u0627\u0631\u0629 \u062a\u062c\u0627\u0631\u064a\u0629 \u062d\u062f\u064a\u062b\u0629',
          description: '\u0639\u0645\u0627\u0631\u0629 \u062a\u062c\u0627\u0631\u064a\u0629 4 \u0637\u0648\u0627\u0628\u0642 \u0628\u0645\u0648\u0642\u0639 \u0627\u0633\u062a\u0631\u0627\u062a\u064a\u062c\u064a.',
          type: '\u0639\u0645\u0627\u0631\u0629',
          listingType: '\u0644\u0644\u0628\u064a\u0639',
          price: 5200000,
          priceLabel: '5,200,000 \u0631\u064a\u0627\u0644',
          location: '\u062d\u064a \u0627\u0644\u0639\u0644\u064a\u0627\u060c \u0627\u0644\u0631\u064a\u0627\u0636',
          city: '\u0627\u0644\u0631\u064a\u0627\u0636',
          neighborhood: '\u062d\u064a \u0627\u0644\u0639\u0644\u064a\u0627',
          area: 800,
          bedrooms: 10,
          bathrooms: 6,
          livingRooms: 0,
          images: [
            'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?w=800',
            'https://images.unsplash.com/photo-1497366216548-37526070297c?w=800',
          ],
          agentId: 'a1',
          agentName: '\u0623\u062d\u0645\u062f \u0627\u0644\u0639\u062a\u064a\u0628\u064a',
          agentPhone: '+966501234567',
          agentAvatar: 'https://i.pravatar.cc/150?img=11',
          isVerified: true,
          isFeatured: false,
          createdAt: DateTime.now().subtract(const Duration(days: 3)),
        ),
        Property(
          id: '5',
          title: '\u0641\u064a\u0644\u0627 \u0639\u0635\u0631\u064a\u0629 \u0645\u0641\u0631\u0648\u0634\u0629',
          description: '\u0641\u064a\u0644\u0627 \u0639\u0635\u0631\u064a\u0629 \u0645\u0641\u0631\u0648\u0634\u0629 \u0628\u0627\u0644\u0643\u0627\u0645\u0644 \u0645\u0639 \u062d\u062f\u064a\u0642\u0629 \u0648\u0645\u0633\u0628\u062d.',
          type: '\u0641\u064a\u0644\u0627',
          listingType: '\u0644\u0644\u0625\u064a\u062c\u0627\u0631',
          price: 120000,
          priceLabel: '120,000 \u0631\u064a\u0627\u0644/\u0633\u0646\u0629',
          location: '\u062d\u064a \u0627\u0644\u064a\u0627\u0633\u0645\u064a\u0646\u060c \u0627\u0644\u0631\u064a\u0627\u0636',
          city: '\u0627\u0644\u0631\u064a\u0627\u0636',
          neighborhood: '\u062d\u064a \u0627\u0644\u064a\u0627\u0633\u0645\u064a\u0646',
          area: 350,
          bedrooms: 4,
          bathrooms: 3,
          livingRooms: 2,
          images: [
            'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800',
            'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800',
          ],
          agentId: 'a2',
          agentName: '\u0645\u062d\u0645\u062f \u0627\u0644\u0634\u0645\u0631\u064a',
          agentPhone: '+966509876543',
          agentAvatar: 'https://i.pravatar.cc/150?img=12',
          isVerified: true,
          isFeatured: true,
          createdAt: DateTime.now(),
        ),
      ];

  static List<Map<String, dynamic>> get categories => [
        {'name': '\u0627\u0644\u062c\u0645\u064a\u0639', 'icon': 'grid_view', 'count': 5},
        {'name': '\u0634\u0642\u0629', 'icon': 'apartment', 'count': 2},
        {'name': '\u0641\u064a\u0644\u0627', 'icon': 'villa', 'count': 2},
        {'name': '\u0639\u0645\u0627\u0631\u0629', 'icon': 'business', 'count': 1},
        {'name': '\u0623\u0631\u0636', 'icon': 'landscape', 'count': 0},
        {'name': '\u0645\u0643\u062a\u0628', 'icon': 'work', 'count': 0},
      ];
}
`,
};

let count = 0;
for (const [fp, content] of Object.entries(files)) {
  try {
    fs.writeFileSync(fp, content, 'utf8');
    count++;
    console.log('OK: ' + fp);
  } catch (e) {
    console.error('FAIL: ' + fp + ' - ' + e.message);
  }
}
console.log('Written: ' + count + '/' + Object.keys(files).length);
