import 'package:material_ui/material_ui.dart';
import 'package:lastri_app/core/constants/app_strings.dart';
import 'package:lastri_app/core/theme/app_dimensions.dart';
import 'package:lastri_app/core/theme/app_theme_extension.dart';
import 'package:lastri_app/core/widgets/app_state_view.dart';
import 'package:lastri_app/features/auth/domain/user_entity.dart';
import 'package:lastri_app/features/monitoring/domain/asset_unit_entity.dart';
import 'package:lastri_app/features/reports/domain/report_category_entity.dart';
import 'package:lastri_app/features/reports/domain/report_entity.dart';
import 'package:lastri_app/features/reports/domain/report_repository.dart';
import 'package:lastri_app/features/reports/presentation/widgets/category_chip_row.dart';
import 'package:lastri_app/features/reports/presentation/widgets/photo_upload_box.dart';
import 'package:lastri_app/features/reports/presentation/widgets/unit_selector_grid.dart';

class CreateReportPage extends StatefulWidget {
  final UserEntity currentUser;
  final List<AssetUnitEntity> assets;
  final ReportRepository reportRepository;
  final VoidCallback onReportSubmitted;

  const CreateReportPage({
    super.key,
    required this.currentUser,
    required this.assets,
    required this.reportRepository,
    required this.onReportSubmitted,
  });

  @override
  State<CreateReportPage> createState() => _CreateReportPageState();
}

class _CreateReportPageState extends State<CreateReportPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _costController = TextEditingController();
  final _noteController = TextEditingController();

  List<ReportCategoryEntity> _categories = [];
  ReportCategoryEntity? _selectedCategory;
  AssetUnitEntity? _selectedAsset;
  String? _photoLabel;
  bool _isLoading = true;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _costController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _loadCategories() async {
    final result = await widget.reportRepository.getActiveCategories();
    if (!mounted) return;
    setState(() {
      _categories = result;
      _selectedCategory = result.isNotEmpty ? result.first : null;
      _selectedAsset = widget.assets.isNotEmpty ? widget.assets.first : null;
      _isLoading = false;
    });
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false) ||
        _selectedCategory == null ||
        _isSubmitting) {
      return;
    }

    setState(() => _isSubmitting = true);
    final requiresUnit = _selectedCategory!.requiresAssetUnit;
    final parsedCost = int.tryParse(
          _costController.text.replaceAll(RegExp(r'[^0-9]'), ''),
        ) ??
        0;

    final report = ReportEntity(
      id: 'rep-${DateTime.now().millisecondsSinceEpoch}',
      categoryId: _selectedCategory!.id,
      categoryName: _selectedCategory!.name,
      assetUnitId: requiresUnit ? _selectedAsset?.id : null,
      assetUnitName: requiresUnit ? _selectedAsset?.name : null,
      reporterId: widget.currentUser.id,
      reporterName: widget.currentUser.fullName,
      title: _titleController.text.trim(),
      note: _noteController.text.trim().isEmpty
          ? null
          : _noteController.text.trim(),
      costAmount: parsedCost,
      photoPath: _photoLabel,
      reportedAt: DateTime.now(),
    );

    await widget.reportRepository.submitReport(report);
    if (!mounted) return;

    _titleController.clear();
    _costController.clear();
    _noteController.clear();
    setState(() {
      _photoLabel = null;
      _isSubmitting = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text(AppStrings.reportSubmittedSuccess)),
    );
    widget.onReportSubmitted();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) return AppStateView.loading();

    final colors = context.colorScheme;
    final showUnitSelector = _selectedCategory?.requiresAssetUnit ?? false;

    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppDimensions.spaceXl,
          AppDimensions.spaceMd,
          AppDimensions.spaceXl,
          AppDimensions.bottomDockClearance,
        ),
        children: [
          Text(
            AppStrings.reportFormTitle,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: AppDimensions.spaceXs),
          Text(
            AppStrings.reportFormSubtitle,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: AppDimensions.spaceLg),
          Text(
            AppStrings.selectCategoryLabel,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: AppDimensions.spaceSm),
          CategoryChipRow(
            categories: _categories,
            selectedCategory: _selectedCategory,
            onSelected: (cat) => setState(() => _selectedCategory = cat),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: showUnitSelector
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: AppDimensions.spaceLg),
                      Text(
                        AppStrings.selectAssetLabel,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppDimensions.spaceSm),
                      UnitSelectorGrid(
                        assets: widget.assets,
                        selectedAsset: _selectedAsset,
                        onSelected: (unit) =>
                            setState(() => _selectedAsset = unit),
                      ),
                    ],
                  )
                : const SizedBox.shrink(),
          ),
          const SizedBox(height: AppDimensions.spaceLg),
          Container(
            padding: const EdgeInsets.all(AppDimensions.spaceLg),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(AppDimensions.radiusCard),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.reportTitleLabel,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: AppDimensions.spaceSm),
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    hintText: AppStrings.reportTitleHint,
                  ),
                  validator: (value) => (value == null || value.trim().isEmpty)
                      ? AppStrings.reportTitleRequiredError
                      : null,
                ),
                const SizedBox(height: AppDimensions.spaceLg),
                Text(
                  AppStrings.reportCostLabel,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: AppDimensions.spaceSm),
                TextFormField(
                  controller: _costController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    hintText: AppStrings.reportCostHint,
                    prefixText: 'Rp ',
                  ),
                ),
                const SizedBox(height: AppDimensions.spaceLg),
                Text(
                  AppStrings.reportNoteLabel,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: AppDimensions.spaceSm),
                TextFormField(
                  controller: _noteController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    hintText: AppStrings.reportNoteHint,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppDimensions.spaceLg),
          PhotoUploadBox(
            selectedPhotoLabel: _photoLabel,
            onPickPhoto: () => setState(
              () => _photoLabel = 'lampiran_bukti_${DateTime.now().minute}.jpg',
            ),
            onClearPhoto: () => setState(() => _photoLabel = null),
          ),
          const SizedBox(height: AppDimensions.spaceXl),
          ElevatedButton(
            onPressed: _isSubmitting ? null : _submit,
            child: const Text(AppStrings.submitReportButton),
          ),
        ],
      ),
    );
  }
}