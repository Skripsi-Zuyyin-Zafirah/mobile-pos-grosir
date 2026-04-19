import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/primary_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // We could use a CustomPainter for the bg-pattern, but we'll stick to a simple color for now.
      backgroundColor: AppColors.surface,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400), // max-w-md
            child: Container(
              padding: const EdgeInsets.all(32.0),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(32),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.onSurface.withOpacity(0.04),
                    blurRadius: 24,
                    offset: const Offset(0, 4),
                  ),
                ],
                border: Border.all(
                  color: AppColors.outlineVariant.withOpacity(0.1),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(Icons.inventory_2, color: AppColors.onPrimary, size: 32),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Grosir Pro Ledger',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.5,
                        ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Manajemen Presisi untuk Ekosistem Grosir',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.onSurfaceVariant,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Form
                  const CustomTextField(
                    label: 'Nama Pengguna',
                    placeholder: 'Masukkan nama pengguna Anda',
                    prefixIcon: Icons.person_outline,
                  ),
                  const SizedBox(height: 24),
                  CustomTextField(
                    label: 'Kata Sandi',
                    placeholder: '••••••••',
                    prefixIcon: Icons.lock_outline,
                    obscureText: true,
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.visibility_outlined, color: AppColors.onSurfaceVariant),
                      onPressed: () {},
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Role Notification
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.info_outline, color: AppColors.primary, size: 16),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Text(
                            'Akses akan diverifikasi secara otomatis untuk peran Pembeli, Kasir, atau Admin setelah autentikasi yang aman.',
                            style: TextStyle(
                              fontSize: 11,
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),

                  PrimaryButton(
                    onPressed: () {
                      // Navigate to dashboard
                      Navigator.pushReplacementNamed(context, '/dashboard');
                    },
                    label: 'Masuk ke Aplikasi',
                    icon: Icons.arrow_forward,
                  ),
                  const SizedBox(height: 16),

                  // Footer
                  TextButton(
                    onPressed: () {},
                    child: RichText(
                      text: const TextSpan(
                        text: 'Baru di Grosir Pro? ',
                        style: TextStyle(color: AppColors.onSurfaceVariant, fontWeight: FontWeight.w500),
                        children: [
                          TextSpan(
                            text: 'Daftar sebagai Pembeli',
                            style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
