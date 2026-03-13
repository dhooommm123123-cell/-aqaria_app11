const fs = require('fs');
const path = require('path');
const base = 'C:\\Users\\prns-\\Desktop\\aqari_app\\lib';

// login_screen.dart
fs.writeFileSync(path.join(base, 'screens', 'auth', 'login_screen.dart'), `import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/app_colors.dart';
import '../main_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  int _selectedRole = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 50),
              Container(
                width: 80, height: 80,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10))],
                ),
                child: const Center(child: Text('\u0639', style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.w800))),
              ),
              const SizedBox(height: 20),
              Text('\u0639\u0642\u0627\u0631\u064A', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              Text('\u0645\u0631\u062D\u0628\u0627\u064B \u0628\u0643 \u0641\u064A \u0645\u0646\u0635\u0629 \u0627\u0644\u0639\u0642\u0627\u0631\u0627\u062A \u0627\u0644\u0623\u0648\u0644\u0649', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withOpacity(0.6))),
              const SizedBox(height: 36),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10)],
                ),
                child: Row(
                  children: [
                    _roleTab('\u0639\u0645\u064A\u0644', Iconsax.user, 0, theme),
                    _roleTab('\u0648\u0643\u064A\u0644 \u0639\u0642\u0627\u0631\u064A', Iconsax.building_4, 1, theme),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              _buildTextField(controller: _emailController, hint: '\u0627\u0644\u0628\u0631\u064A\u062F \u0627\u0644\u0625\u0644\u0643\u062A\u0631\u0648\u0646\u064A', icon: Iconsax.sms, theme: theme),
              const SizedBox(height: 14),
              _buildTextField(
                controller: _passwordController, hint: '\u0643\u0644\u0645\u0629 \u0627\u0644\u0645\u0631\u0648\u0631', icon: Iconsax.lock, theme: theme,
                obscure: _obscurePassword,
                suffix: IconButton(
                  icon: Icon(_obscurePassword ? Iconsax.eye_slash : Iconsax.eye, size: 20),
                  onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                ),
              ),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: () {},
                  child: Text('\u0646\u0633\u064A\u062A \u0643\u0644\u0645\u0629 \u0627\u0644\u0645\u0631\u0648\u0631\u061F', style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.w600, fontSize: 13)),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity, height: 52,
                child: ElevatedButton(
                  onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainScreen())),
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                  child: const Text('\u062A\u0633\u062C\u064A\u0644 \u0627\u0644\u062F\u062E\u0648\u0644', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(child: Divider(color: theme.dividerColor)),
                  Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Text('\u0623\u0648', style: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.5), fontSize: 13))),
                  Expanded(child: Divider(color: theme.dividerColor)),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(child: _socialButton('\u062C\u0648\u062C\u0644', Icons.g_mobiledata, const Color(0xFFEA4335), theme)),
                  const SizedBox(width: 12),
                  Expanded(child: _socialButton('\u0622\u0628\u0644', Icons.apple, Colors.black, theme)),
                ],
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('\u0644\u064A\u0633 \u0644\u062F\u064A\u0643 \u062D\u0633\u0627\u0628\u061F', style: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.6))),
                  TextButton(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen())),
                    child: Text('\u0633\u062C\u0644 \u0627\u0644\u0622\u0646', style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _roleTab(String label, IconData icon, int index, ThemeData theme) {
    final isActive = _selectedRole == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedRole = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(gradient: isActive ? AppColors.primaryGradient : null, borderRadius: BorderRadius.circular(12)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: isActive ? Colors.white : theme.colorScheme.onSurface.withOpacity(0.5)),
              const SizedBox(width: 6),
              Text(label, style: TextStyle(color: isActive ? Colors.white : theme.colorScheme.onSurface.withOpacity(0.5), fontWeight: isActive ? FontWeight.w700 : FontWeight.w500, fontSize: 13)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({required TextEditingController controller, required String hint, required IconData icon, required ThemeData theme, bool obscure = false, Widget? suffix}) {
    return Container(
      decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)]),
      child: TextField(
        controller: controller, obscureText: obscure,
        decoration: InputDecoration(hintText: hint, hintStyle: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.4)), border: InputBorder.none, prefixIcon: Icon(icon, size: 20, color: theme.colorScheme.primary), suffixIcon: suffix, contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16)),
      ),
    );
  }

  Widget _socialButton(String label, IconData icon, Color color, ThemeData theme) {
    return Container(
      height: 50,
      decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)]),
      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(icon, color: color, size: 24), const SizedBox(width: 8), Text(label, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: theme.colorScheme.onSurface))]),
    );
  }
}
`, 'utf8');
console.log('CREATED: login_screen.dart');
