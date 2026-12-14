import 'package:material_ui/material_ui.dart';
import 'package:lastri_app/core/constants/app_strings.dart';
import 'package:lastri_app/core/theme/app_dimensions.dart';

class AddCategorySheet extends StatefulWidget {
  final Future<void> Function(String name, bool requiresAssetUnit) onSubmit;

  const AddCategorySheet({
    super.key,
    required this.onSubmit,
  });

  @override
  State<AddCategorySheet> createState() => _AddCategorySheetState();
}

class _AddCategorySheetState extends State<AddCategorySheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  bool _requiresAssetUnit = false;
  bool _isSaving = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    if (!(_formKey.currentState?.validate() ?? false) || _isSaving) return;
    setState(() => _isSaving = true);
    await widget.onSubmit(_nameController.text.trim(), _requiresAssetUnit);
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
                AppStrings.addCategorySheetTitle,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppDimensions.spaceLg),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: AppStrings.categoryNameLabel,
                  hintText: AppStrings.categoryNameHint,
                ),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? AppStrings.categoryNameRequiredError
                    : null,
              ),
              const SizedBox(height: AppDimensions.spaceMd),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  AppStrings.requiresAssetUnitTitle,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                subtitle: Text(
                  AppStrings.requiresAssetUnitSubtitle,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                value: _requiresAssetUnit,
                onChanged: (value) =>
                    setState(() => _requiresAssetUnit = value),
              ),
              const SizedBox(height: AppDimensions.spaceLg),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(AppDimensions.minTapTarget),
                ),
                onPressed: _isSaving ? null : _handleSave,
                child: const Text(AppStrings.saveCategoryButton),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
