import 'package:material_ui/material_ui.dart';
import 'package:lastri_app/core/constants/app_strings.dart';
import 'package:lastri_app/core/theme/app_dimensions.dart';
import 'package:lastri_app/core/widgets/app_state_view.dart';
import 'package:lastri_app/features/auth/domain/auth_repository.dart';
import 'package:lastri_app/features/auth/domain/user_entity.dart';
import 'package:lastri_app/features/management/presentation/widgets/add_category_sheet.dart';
import 'package:lastri_app/features/management/presentation/widgets/add_reporter_sheet.dart';
import 'package:lastri_app/features/management/presentation/widgets/category_management_tile.dart';
import 'package:lastri_app/features/management/presentation/widgets/reporter_account_tile.dart';
import 'package:lastri_app/features/management/presentation/widgets/sticky_note_card.dart';
import 'package:lastri_app/features/reports/domain/report_category_entity.dart';
import 'package:lastri_app/features/reports/domain/report_repository.dart';

class ManagementPage extends StatefulWidget {
  final AuthRepository authRepository;
  final ReportRepository reportRepository;

  const ManagementPage({
    super.key,
    required this.authRepository,
    required this.reportRepository,
  });

  @override
  State<ManagementPage> createState() => _ManagementPageState();
}

class _ManagementPageState extends State<ManagementPage> {
  late Future<(List<ReportCategoryEntity>, List<UserEntity>)> _dataFuture;

  @override
  void initState() {
    super.initState();
    _dataFuture = _loadData();
  }

  Future<(List<ReportCategoryEntity>, List<UserEntity>)> _loadData() async {
    final categories = await widget.reportRepository.getAllCategories();
    final reporters = await widget.authRepository.getReporters();
    return (categories, reporters);
  }

  void _reload() {
    setState(() {
      _dataFuture = _loadData();
    });
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void _openAddCategorySheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => AddCategorySheet(
        onSubmit: (name, requiresUnit) async {
          await widget.reportRepository.addCategory(
            name: name,
            requiresAssetUnit: requiresUnit,
          );
          if (!mounted) return;
          _reload();
          _showSnackBar(AppStrings.categoryAddedSuccess);
        },
      ),
    );
  }

  void _openAddReporterSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => AddReporterSheet(
        onSubmit: (fullName, email) async {
          await widget.authRepository.addReporter(
            fullName: fullName,
            email: email,
          );
          if (!mounted) return;
          _reload();
          _showSnackBar(AppStrings.reporterAddedSuccess);
        },
      ),
    );
  }

  Future<void> _toggleCategory(String categoryId) async {
    await widget.reportRepository.toggleCategoryStatus(categoryId);
    if (!mounted) return;
    _reload();
    _showSnackBar(AppStrings.categoryStatusUpdatedSuccess);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<(List<ReportCategoryEntity>, List<UserEntity>)>(
      future: _dataFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return AppStateView.loading();
        }
        if (snapshot.hasError) {
          return AppStateView.error(
            message: AppStrings.managementLoadError,
            onRetry: _reload,
          );
        }

        final (categories, reporters) = snapshot.data ?? ([], []);
        final Widget? emptyReporters = reporters.isEmpty
            ? AppStateView.empty(
                title: AppStrings.emptyReportersTitle,
                message: AppStrings.emptyReportersMessage,
                actionLabel: AppStrings.addReporterButton,
                onAction: _openAddReporterSheet,
              )
            : null;

        return ListView(
          padding: const EdgeInsets.fromLTRB(
            AppDimensions.spaceXl,
            AppDimensions.spaceMd,
            AppDimensions.spaceXl,
            AppDimensions.bottomDockClearance,
          ),
          children: [
            Text(
              AppStrings.managementPageTitle,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: AppDimensions.spaceXs),
            Text(
              AppStrings.managementPageSubtitle,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: AppDimensions.spaceLg),
            const StickyNoteCard(),
            const SizedBox(height: AppDimensions.spaceXl),
            _SectionHeader(
              title: AppStrings.categoryManagementSectionTitle,
              actionLabel: AppStrings.addCategoryButton,
              onAction: _openAddCategorySheet,
            ),
            const SizedBox(height: AppDimensions.spaceSm),
            ...categories.map(
              (category) => Padding(
                padding: const EdgeInsets.only(bottom: AppDimensions.spaceSm),
                child: CategoryManagementTile(
                  category: category,
                  onToggle: (_) => _toggleCategory(category.id),
                ),
              ),
            ),
            const SizedBox(height: AppDimensions.spaceLg),
            _SectionHeader(
              title: AppStrings.reporterSectionTitle,
              actionLabel: AppStrings.addReporterButton,
              onAction: _openAddReporterSheet,
            ),
            const SizedBox(height: AppDimensions.spaceSm),
            ?emptyReporters,
            ...reporters.map(
              (reporter) => Padding(
                padding: const EdgeInsets.only(bottom: AppDimensions.spaceSm),
                child: ReporterAccountTile(reporter: reporter),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String actionLabel;
  final VoidCallback onAction;

  const _SectionHeader({
    required this.title,
    required this.actionLabel,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        TextButton.icon(
          style: TextButton.styleFrom(
            minimumSize: const Size(0, AppDimensions.minTapTarget),
          ),
          onPressed: onAction,
          icon: const Icon(Icons.add_rounded, size: AppDimensions.spaceLg),
          label: Text(actionLabel),
        ),
      ],
    );
  }
}
