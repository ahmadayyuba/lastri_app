import 'package:material_ui/material_ui.dart';
import 'package:lastri_app/core/constants/app_strings.dart';
import 'package:lastri_app/core/theme/app_dimensions.dart';

class AddReporterSheet extends StatefulWidget {
  final Future<void> Function(String fullName, String email) onSubmit;

  const AddReporterSheet({
    super.key,
    required this.onSubmit,
  });

  @override
  State<AddReporterSheet> createState() => _AddReporterSheetState();
}

class _AddReporterSheetState extends State<AddReporterSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  bool _isSaving = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    if (!(_formKey.currentState?.validate() ?? false) || _isSaving) return;
    setState(() => _isSaving = true);
    await widget.onSubmit(
      _nameController.text.trim(),
      _emailController.text.trim(),
    );
    if (!mounted) return;
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppDimensions.spaceXl,
          AppDimensions.spaceXl,
          AppDimensions.spaceXl,
          AppDimensions.spaceXl + bottomInset,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                AppStrings.addReporterSheetTitle,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppDimensions.spaceLg),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: AppStrings.reporterNameLabel,
                  hintText: AppStrings.reporterNameHint,
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? AppStrings.reporterNameRequiredError
                    : null,
              ),
              const SizedBox(height: AppDimensions.spaceMd),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: AppStrings.emailLabel,
                  hintText: AppStrings.emailHint,
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return AppStrings.emailRequiredError;
                  }
                  if (!v.contains('@')) return AppStrings.emailInvalidError;
                  return null;
                },
              ),
              const SizedBox(height: AppDimensions.spaceLg),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(AppDimensions.minTapTarget),
                ),
                onPressed: _isSaving ? null : _handleSave,
                child: const Text(AppStrings.saveReporterButton),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
