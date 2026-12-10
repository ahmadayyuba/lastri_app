import 'package:material_ui/material_ui.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../core/theme/app_theme_extension.dart';

class LoginFormCard extends StatefulWidget {
  final Future<void> Function(String email, String password, UserRole role)
      onSubmit;

  const LoginFormCard({
    super.key,
    required this.onSubmit,
  });

  @override
  State<LoginFormCard> createState() => _LoginFormCardState();
}

class _LoginFormCardState extends State<LoginFormCard> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isSubmitting = false;
  UserRole _selectedRole = UserRole.superAdmin;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false) || _isSubmitting) return;
    setState(() => _isSubmitting = true);
    try {
      await widget.onSubmit(
        _emailController.text.trim(),
        _passwordController.text,
        _selectedRole,
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colorScheme;
    final semantic = context.appColors;

    return Container(
      padding: const EdgeInsets.all(AppDimensions.spaceXl),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
        boxShadow: [
          BoxShadow(
            color: semantic.shadow,
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.emailLabel,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppDimensions.spaceSm),
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                hintText: AppStrings.emailHint,
                prefixIcon: Icon(Icons.person_outline_rounded),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return AppStrings.emailRequiredError;
                }
                if (!value.contains('@')) {
                  return AppStrings.emailInvalidError;
                }
                return null;
              },
            ),
            const SizedBox(height: AppDimensions.spaceLg),
            Text(
              AppStrings.passwordLabel,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppDimensions.spaceSm),
            TextFormField(
              controller: _passwordController,
              obscureText: _obscurePassword,
              decoration: InputDecoration(
                hintText: AppStrings.passwordHint,
                prefixIcon: const Icon(Icons.lock_outline_rounded),
                suffixIcon: IconButton(
                  tooltip: _obscurePassword
                      ? 'Tampilkan kata sandi'
                      : 'Sembunyikan kata sandi',
                  onPressed: () {
                    setState(() => _obscurePassword = !_obscurePassword);
                  },
                  icon: Icon(
                    _obscurePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return AppStrings.passwordRequiredError;
                }
                return null;
              },
            ),
            const SizedBox(height: AppDimensions.spaceLg),
            Text(
              'Pratinjau peran akun',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: AppDimensions.spaceSm),
            Row(
              children: UserRole.values.map((role) {
                final selected = _selectedRole == role;
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: role == UserRole.superAdmin
                          ? AppDimensions.spaceXs
                          : 0,
                      left:
                          role == UserRole.pelapor ? AppDimensions.spaceXs : 0,
                    ),
                    child: InkWell(
                      onTap: () => setState(() => _selectedRole = role),
                      borderRadius:
                          BorderRadius.circular(AppDimensions.radiusMd),
                      child: Container(
                        constraints: const BoxConstraints(
                          minHeight: AppDimensions.minTapTarget,
                        ),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: selected
                              ? colors.secondary
                              : semantic.surfaceSubtle,
                          borderRadius:
                              BorderRadius.circular(AppDimensions.radiusMd),
                        ),
                        child: Text(
                          role.label,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: selected
                                ? colors.onSecondary
                                : colors.onSurface,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: AppDimensions.spaceXl),
            ElevatedButton(
              onPressed: _isSubmitting ? null : _submit,
              child: const Text(AppStrings.loginButton),
            ),
          ],
        ),
      ),
    );
  }
}