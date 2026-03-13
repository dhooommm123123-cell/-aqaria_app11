const fs = require('fs');
const path = require('path');

const base = 'C:\\Users\\prns-\\Desktop\\aqari_app\\lib';
const authDir = path.join(base, 'screens', 'auth');
fs.mkdirSync(authDir, { recursive: true });

// File 6: login_screen.dart
fs.writeFileSync(path.join(authDir, 'login_screen.dart'), `import 'package:flutter/material.dart';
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
                decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(24), boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10))]),
                child: const Center(child: Text('\u0639', style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.w800))),
              ),
              const SizedBox(height: 20),
              Text('\u0639\u0642\u0627\u0631\u064a', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              Text('\u0645\u0631\u062d\u0628\u0627\u064b \u0628\u0643 \u0641\u064a \u0645\u0646\u0635\u0629 \u0627\u0644\u0639\u0642\u0627\u0631\u0627\u062a \u0627\u0644\u0623\u0648\u0644\u0649', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withOpacity(0.6))),
              const SizedBox(height: 36),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10)]),
                child: Row(children: [
                  _roleTab('\u0639\u0645\u064a\u0644', Iconsax.user, 0, theme),
                  _roleTab('\u0648\u0643\u064a\u0644 \u0639\u0642\u0627\u0631\u064a', Iconsax.building_4, 1, theme),
                ]),
              ),
              const SizedBox(height: 28),
              _buildTextField(controller: _emailController, hint: '\u0627\u0644\u0628\u0631\u064a\u062f \u0627\u0644\u0625\u0644\u0643\u062a\u0631\u0648\u0646\u064a', icon: Iconsax.sms, theme: theme),
              const SizedBox(height: 14),
              _buildTextField(controller: _passwordController, hint: '\u0643\u0644\u0645\u0629 \u0627\u0644\u0645\u0631\u0648\u0631', icon: Iconsax.lock, theme: theme, obscure: _obscurePassword, suffix: IconButton(icon: Icon(_obscurePassword ? Iconsax.eye_slash : Iconsax.eye, size: 20), onPressed: () => setState(() => _obscurePassword = !_obscurePassword))),
              const SizedBox(height: 10),
              Align(alignment: Alignment.centerLeft, child: TextButton(onPressed: () {}, child: Text('\u0646\u0633\u064a\u062a \u0643\u0644\u0645\u0629 \u0627\u0644\u0645\u0631\u0648\u0631\u061F', style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.w600, fontSize: 13)))),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity, height: 52,
                child: ElevatedButton(
                  onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainScreen())),
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                  child: const Text('\u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062f\u062e\u0648\u0644', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
                ),
              ),
              const SizedBox(height: 20),
              Row(children: [
                Expanded(child: Divider(color: theme.dividerColor)),
                Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Text('\u0623\u0648', style: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.5), fontSize: 13))),
                Expanded(child: Divider(color: theme.dividerColor)),
              ]),
              const SizedBox(height: 20),
              Row(children: [
                Expanded(child: _socialButton('\u062c\u0648\u062c\u0644', Icons.g_mobiledata, const Color(0xFFEA4335), theme)),
                const SizedBox(width: 12),
                Expanded(child: _socialButton('\u0622\u0628\u0644', Icons.apple, Colors.black, theme)),
              ]),
              const SizedBox(height: 30),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text('\u0644\u064a\u0633 \u0644\u062f\u064a\u0643 \u062d\u0633\u0627\u0628\u061F', style: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.6))),
                TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen())), child: Text('\u0633\u062c\u0644 \u0627\u0644\u0622\u0646', style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.w700))),
              ]),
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
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(icon, size: 18, color: isActive ? Colors.white : theme.colorScheme.onSurface.withOpacity(0.5)),
            const SizedBox(width: 6),
            Text(label, style: TextStyle(color: isActive ? Colors.white : theme.colorScheme.onSurface.withOpacity(0.5), fontWeight: isActive ? FontWeight.w700 : FontWeight.w500, fontSize: 13)),
          ]),
        ),
      ),
    );
  }

  Widget _buildTextField({required TextEditingController controller, required String hint, required IconData icon, required ThemeData theme, bool obscure = false, Widget? suffix}) {
    return Container(
      decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)]),
      child: TextField(controller: controller, obscureText: obscure, decoration: InputDecoration(hintText: hint, hintStyle: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.4)), border: InputBorder.none, prefixIcon: Icon(icon, size: 20, color: theme.colorScheme.primary), suffixIcon: suffix, contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16))),
    );
  }

  Widget _socialButton(String label, IconData icon, Color color, ThemeData theme) {
    return Container(
      height: 50,
      decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)]),
      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(width: 8),
        Text(label, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: theme.colorScheme.onSurface)),
      ]),
    );
  }
}
`, 'utf8');

console.log('OK: login_screen.dart');

// File 7: register_screen.dart
fs.writeFileSync(path.join(authDir, 'register_screen.dart'), `import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/theme/app_colors.dart';
import '../main_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  int _selectedRole = 0;
  bool _acceptTerms = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('\u0625\u0646\u0634\u0627\u0621 \u062d\u0633\u0627\u0628 \u062c\u062f\u064a\u062f'),
        leading: IconButton(icon: const Icon(Iconsax.arrow_right_3), onPressed: () => Navigator.pop(context)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Text('\u0623\u0646\u0634\u0626 \u062d\u0633\u0627\u0628\u0643', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              Text('\u0627\u062e\u062a\u0631 \u0646\u0648\u0639 \u062d\u0633\u0627\u0628\u0643 \u0648\u0623\u0643\u0645\u0644 \u0628\u064a\u0627\u0646\u0627\u062a\u0643', style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withOpacity(0.6))),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10)]),
                child: Row(children: [_roleTab('\u0639\u0645\u064a\u0644', Iconsax.user, 0, theme), _roleTab('\u0648\u0643\u064a\u0644 \u0639\u0642\u0627\u0631\u064a', Iconsax.building_4, 1, theme)]),
              ),
              const SizedBox(height: 24),
              _buildField(_nameController, '\u0627\u0644\u0627\u0633\u0645 \u0627\u0644\u0643\u0627\u0645\u0644', Iconsax.user, theme),
              const SizedBox(height: 14),
              _buildField(_emailController, '\u0627\u0644\u0628\u0631\u064a\u062f \u0627\u0644\u0625\u0644\u0643\u062a\u0631\u0648\u0646\u064a', Iconsax.sms, theme),
              const SizedBox(height: 14),
              _buildField(_phoneController, '\u0631\u0642\u0645 \u0627\u0644\u062c\u0648\u0627\u0644', Iconsax.call, theme, keyboard: TextInputType.phone),
              const SizedBox(height: 14),
              Container(
                decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)]),
                child: TextField(controller: _passwordController, obscureText: _obscurePassword, decoration: InputDecoration(hintText: '\u0643\u0644\u0645\u0629 \u0627\u0644\u0645\u0631\u0648\u0631', hintStyle: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.4)), border: InputBorder.none, prefixIcon: Icon(Iconsax.lock, size: 20, color: theme.colorScheme.primary), suffixIcon: IconButton(icon: Icon(_obscurePassword ? Iconsax.eye_slash : Iconsax.eye, size: 20), onPressed: () => setState(() => _obscurePassword = !_obscurePassword)), contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16))),
              ),
              if (_selectedRole == 1) ...[
                const SizedBox(height: 14),
                _buildField(TextEditingController(), '\u0631\u0642\u0645 \u0627\u0644\u0631\u062e\u0635\u0629 \u0627\u0644\u0639\u0642\u0627\u0631\u064a\u0629', Iconsax.document_text, theme),
                const SizedBox(height: 14),
                _buildField(TextEditingController(), '\u0627\u0633\u0645 \u0627\u0644\u0645\u0643\u062a\u0628 / \u0627\u0644\u0634\u0631\u0643\u0629', Iconsax.building, theme),
              ],
              const SizedBox(height: 20),
              Row(children: [
                Checkbox(value: _acceptTerms, onChanged: (v) => setState(() => _acceptTerms = v ?? false), activeColor: AppColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4))),
                Flexible(child: Text.rich(TextSpan(text: '\u0623\u0648\u0627\u0641\u0642 \u0639\u0644\u0649 ', style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurface.withOpacity(0.6)), children: [TextSpan(text: '\u0627\u0644\u0634\u0631\u0648\u0637 \u0648\u0627\u0644\u0623\u062d\u0643\u0627\u0645', style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.w600)), const TextSpan(text: ' \u0648 '), TextSpan(text: '\u0633\u064a\u0627\u0633\u0629 \u0627\u0644\u062e\u0635\u0648\u0635\u064a\u0629', style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.w600))]))),
              ]),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity, height: 52,
                child: ElevatedButton(
                  onPressed: _acceptTerms ? () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainScreen())) : null,
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, disabledBackgroundColor: AppColors.primary.withOpacity(0.3), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                  child: Text(_selectedRole == 0 ? '\u0625\u0646\u0634\u0627\u0621 \u062d\u0633\u0627\u0628 \u0639\u0645\u064a\u0644' : '\u0625\u0646\u0634\u0627\u0621 \u062d\u0633\u0627\u0628 \u0648\u0643\u064a\u0644', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
                ),
              ),
              const SizedBox(height: 20),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text('\u0644\u062f\u064a\u0643 \u062d\u0633\u0627\u0628 \u0628\u0627\u0644\u0641\u0639\u0644\u061F', style: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.6))),
                TextButton(onPressed: () => Navigator.pop(context), child: Text('\u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062f\u062e\u0648\u0644', style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.w700))),
              ]),
              const SizedBox(height: 30),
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
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(icon, size: 18, color: isActive ? Colors.white : theme.colorScheme.onSurface.withOpacity(0.5)),
            const SizedBox(width: 6),
            Text(label, style: TextStyle(color: isActive ? Colors.white : theme.colorScheme.onSurface.withOpacity(0.5), fontWeight: isActive ? FontWeight.w700 : FontWeight.w500, fontSize: 13)),
          ]),
        ),
      ),
    );
  }

  Widget _buildField(TextEditingController ctrl, String hint, IconData icon, ThemeData theme, {TextInputType? keyboard}) {
    return Container(
      decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)]),
      child: TextField(controller: ctrl, keyboardType: keyboard, decoration: InputDecoration(hintText: hint, hintStyle: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.4)), border: InputBorder.none, prefixIcon: Icon(icon, size: 20, color: theme.colorScheme.primary), contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16))),
    );
  }
}
`, 'utf8');

console.log('OK: register_screen.dart');
console.log('Script 3 complete: auth screens written');
