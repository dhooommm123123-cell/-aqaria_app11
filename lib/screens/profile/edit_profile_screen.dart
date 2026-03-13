import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/theme/app_colors.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(text: '\u0623\u062d\u0645\u062f \u0627\u0644\u0639\u062a\u064a\u0628\u064a');
  final _emailController = TextEditingController(text: 'ahmed@aqari.com');
  final _phoneController = TextEditingController(text: '+966 50 123 4567');
  final _bioController = TextEditingController(text: '\u0648\u0643\u064a\u0644 \u0639\u0642\u0627\u0631\u064a \u0645\u0639\u062a\u0645\u062f \u0641\u064a \u0627\u0644\u0631\u064a\u0627\u0636\u060c \u062e\u0628\u0631\u0629 \u0623\u0643\u062b\u0631 \u0645\u0646 10 \u0633\u0646\u0648\u0627\u062a \u0641\u064a \u0627\u0644\u0633\u0648\u0642 \u0627\u0644\u0639\u0642\u0627\u0631\u064a \u0627\u0644\u0633\u0639\u0648\u062f\u064a.');
  final _cityController = TextEditingController(text: '\u0627\u0644\u0631\u064a\u0627\u0636');

  String? _avatarUrl = 'https://i.pravatar.cc/150?img=11';
  bool _saving = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _bioController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery, maxWidth: 512);
    if (picked != null) {
      setState(() {
        _avatarUrl = picked.path;
      });
    }
  }

  void _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    await Future.delayed(const Duration(milliseconds: 800));
    setState(() => _saving = false);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('\u062a\u0645 \u062d\u0641\u0638 \u0627\u0644\u062a\u063a\u064a\u064a\u0631\u0627\u062a \u0628\u0646\u062c\u0627\u062d', textAlign: TextAlign.center),
          behavior: SnackBarBehavior.floating,
          backgroundColor: const Color(0xFF10B981),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          margin: const EdgeInsets.all(16),
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Column(
        children: [
          // ===== HEADER =====
          Container(
            color: theme.scaffoldBackgroundColor.withOpacity(0.75),
            padding: EdgeInsets.fromLTRB(16, MediaQuery.of(context).padding.top + 12, 16, 12),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.arrow_forward_ios, size: 18, color: theme.colorScheme.onSurface),
                  ),
                ),
                const SizedBox(width: 12),
                Text('\u062a\u0639\u062f\u064a\u0644 \u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u0634\u062e\u0635\u064a', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                const Spacer(),
              ],
            ),
          ),

          // ===== CONTENT =====
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    // ===== AVATAR =====
                    _buildAvatarSection(theme),
                    const SizedBox(height: 28),

                    // ===== FORM FIELDS =====
                    _buildFieldCard(theme, children: [
                      _buildTextField(
                        theme,
                        controller: _nameController,
                        label: '\u0627\u0644\u0627\u0633\u0645 \u0627\u0644\u0643\u0627\u0645\u0644',
                        icon: Iconsax.user,
                        validator: (v) => v == null || v.trim().isEmpty ? '\u0627\u062f\u062e\u0644 \u0627\u0644\u0627\u0633\u0645' : null,
                      ),
                      _divider(theme),
                      _buildTextField(
                        theme,
                        controller: _emailController,
                        label: '\u0627\u0644\u0628\u0631\u064a\u062f \u0627\u0644\u0625\u0644\u0643\u062a\u0631\u0648\u0646\u064a',
                        icon: Iconsax.sms,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      _divider(theme),
                      _buildTextField(
                        theme,
                        controller: _phoneController,
                        label: '\u0631\u0642\u0645 \u0627\u0644\u062c\u0648\u0627\u0644',
                        icon: Iconsax.call,
                        keyboardType: TextInputType.phone,
                      ),
                      _divider(theme),
                      _buildTextField(
                        theme,
                        controller: _cityController,
                        label: '\u0627\u0644\u0645\u062f\u064a\u0646\u0629',
                        icon: Iconsax.location,
                      ),
                    ]),

                    const SizedBox(height: 20),

                    // ===== BIO =====
                    _buildFieldCard(theme, children: [
                      _buildTextField(
                        theme,
                        controller: _bioController,
                        label: '\u0646\u0628\u0630\u0629 \u062a\u0639\u0631\u064a\u0641\u064a\u0629',
                        icon: Iconsax.document_text,
                        maxLines: 4,
                        hint: '\u0627\u0643\u062a\u0628 \u0646\u0628\u0630\u0629 \u0628\u0633\u064a\u0637\u0629 \u0639\u0646 \u0646\u0641\u0633\u0643...',
                      ),
                    ]),

                    const SizedBox(height: 20),

                    // ===== SOCIAL LINKS =====
                    _buildSectionTitle(theme, '\u0631\u0648\u0627\u0628\u0637 \u0627\u0644\u062a\u0648\u0627\u0635\u0644'),
                    const SizedBox(height: 10),
                    _buildFieldCard(theme, children: [
                      _buildTextField(
                        theme,
                        controller: TextEditingController(text: '@ahmed_aqari'),
                        label: '\u062a\u0648\u064a\u062a\u0631 (X)',
                        icon: Iconsax.link,
                      ),
                      _divider(theme),
                      _buildTextField(
                        theme,
                        controller: TextEditingController(text: 'ahmed.aqari'),
                        label: '\u0627\u0646\u0633\u062a\u063a\u0631\u0627\u0645',
                        icon: Iconsax.instagram,
                      ),
                      _divider(theme),
                      _buildTextField(
                        theme,
                        controller: TextEditingController(),
                        label: '\u0633\u0646\u0627\u0628 \u0634\u0627\u062a',
                        icon: Iconsax.camera,
                        hint: '\u0627\u0633\u0645 \u0627\u0644\u0645\u0633\u062a\u062e\u062f\u0645',
                      ),
                    ]),

                    const SizedBox(height: 32),

                    // ===== SAVE BUTTON =====
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        onPressed: _saving ? null : _save,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          elevation: 0,
                        ),
                        child: _saving
                            ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5))
                            : const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Iconsax.tick_circle, size: 20),
                                  SizedBox(width: 8),
                                  Text('\u062d\u0641\u0638 \u0627\u0644\u062a\u063a\u064a\u064a\u0631\u0627\u062a', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                                ],
                              ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // ===== DELETE ACCOUNT =====
                    TextButton.icon(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            title: const Text('\u062d\u0630\u0641 \u0627\u0644\u062d\u0633\u0627\u0628', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w700)),
                            content: const Text('\u0647\u0644 \u0623\u0646\u062a \u0645\u062a\u0623\u0643\u062f \u0645\u0646 \u062d\u0630\u0641 \u062d\u0633\u0627\u0628\u0643\u061f \u0647\u0630\u0627 \u0627\u0644\u0625\u062c\u0631\u0627\u0621 \u0644\u0627 \u064a\u0645\u0643\u0646 \u0627\u0644\u062a\u0631\u0627\u062c\u0639 \u0639\u0646\u0647.', textAlign: TextAlign.center),
                            actionsAlignment: MainAxisAlignment.center,
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx),
                                child: const Text('\u0625\u0644\u063a\u0627\u0621'),
                              ),
                              TextButton(
                                onPressed: () => Navigator.pop(ctx),
                                child: const Text('\u062d\u0630\u0641', style: TextStyle(color: AppColors.error)),
                              ),
                            ],
                          ),
                        );
                      },
                      icon: const Icon(Iconsax.trash, size: 18, color: AppColors.error),
                      label: const Text('\u062d\u0630\u0641 \u0627\u0644\u062d\u0633\u0627\u0628', style: TextStyle(color: AppColors.error, fontWeight: FontWeight.w500)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===== AVATAR SECTION =====
  Widget _buildAvatarSection(ThemeData theme) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppColors.primaryGradient,
                boxShadow: [
                  BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 8)),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(3),
                child: Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: _avatarUrl != null
                      ? Image.network(
                          _avatarUrl!,
                          fit: BoxFit.cover,
                          width: 104, height: 104,
                          errorBuilder: (_, __, ___) => Icon(Iconsax.user, size: 44, color: theme.colorScheme.onSurface.withOpacity(0.3)),
                        )
                      : Icon(Iconsax.user, size: 44, color: theme.colorScheme.onSurface.withOpacity(0.3)),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              child: GestureDetector(
                onTap: _pickImage,
                child: Container(
                  width: 38, height: 38,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: theme.scaffoldBackgroundColor, width: 3),
                    boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 8)],
                  ),
                  child: const Icon(Iconsax.camera, color: Colors.white, size: 18),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          _nameController.text,
          style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        Text(
          _emailController.text,
          style: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.5), fontSize: 14),
        ),
      ],
    );
  }

  // ===== FIELD CARD =====
  Widget _buildFieldCard(ThemeData theme, {required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(children: children),
    );
  }

  Widget _divider(ThemeData theme) {
    return Divider(height: 1, thickness: 0.5, color: theme.colorScheme.onSurface.withOpacity(0.06), indent: 56, endIndent: 16);
  }

  // ===== TEXT FIELD =====
  Widget _buildTextField(
    ThemeData theme, {
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    int maxLines = 1,
    String? hint,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        crossAxisAlignment: maxLines > 1 ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.only(top: maxLines > 1 ? 12 : 0),
            child: Container(
              width: 36, height: 36,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 18, color: AppColors.primary),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextFormField(
              controller: controller,
              keyboardType: keyboardType,
              maxLines: maxLines,
              validator: validator,
              textDirection: TextDirection.rtl,
              style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
              decoration: InputDecoration(
                labelText: label,
                hintText: hint,
                labelStyle: TextStyle(fontSize: 13, color: theme.colorScheme.onSurface.withOpacity(0.4)),
                hintStyle: TextStyle(fontSize: 13, color: theme.colorScheme.onSurface.withOpacity(0.3)),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(ThemeData theme, String title) {
    return Align(
      alignment: Alignment.centerRight,
      child: Text(title, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700, color: theme.colorScheme.onSurface.withOpacity(0.5))),
    );
  }
}
