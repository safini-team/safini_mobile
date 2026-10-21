import 'package:dartz/dartz.dart' show Either;
import 'package:flutter/material.dart';
import 'package:safini/core/art/safini_art.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_spacing.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/error/failures.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/parent/data/app_data.dart';
import 'package:safini/features/parent/domain/models/catalog_app_model.dart';
import 'package:safini/features/parent/domain/repositories/i_parent_app_usage_repository.dart';
import 'package:safini/features/parent/presentation/cubit/parent_apps_cubit.dart';
import 'package:safini/features/parent/presentation/screens/apps/parent_limits_view.dart';
import 'package:safini/features/parent/presentation/widgets/apps/app_limit_sheet.dart';

/// Fallback when authorized iPhone inventory is unavailable. The catalog is
/// explicitly labeled and never presented as a list of installed apps.
class IosAppCatalogView extends StatefulWidget {
  const IosAppCatalogView({
    super.key,
    required this.childId,
    required this.childName,
    required this.repository,
    this.inventoryNotice,
  });

  final String childId;
  final String childName;
  final IParentAppUsageRepository repository;
  final String? inventoryNotice;

  @override
  State<IosAppCatalogView> createState() => _IosAppCatalogViewState();
}

class _IosAppCatalogViewState extends State<IosAppCatalogView> {
  late Future<Either<Failure, List<CatalogAppModel>>> _request = widget
      .repository
      .fetchCatalog();
  String _query = '';

  @override
  Widget build(BuildContext context) => FutureBuilder(
    future: _request,
    builder: (context, snapshot) {
      if (snapshot.connectionState != ConnectionState.done) {
        return const Center(child: CircularProgressIndicator());
      }
      final result = snapshot.data;
      if (snapshot.hasError || result == null) return _retry();
      return result.fold((_) => _retry(), _catalog);
    },
  );

  Widget _retry() => Center(
    child: Padding(
      padding: const EdgeInsets.all(AppSpacing.gutter),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(S.of(context).genericErrorRetry, style: AppText.bodyRegular),
          const SizedBox(height: 12),
          DsPrimaryButton.secondary(
            label: S.of(context).tryAgain,
            onTap: () => setState(() {
              _request = widget.repository.fetchCatalog();
            }),
          ),
        ],
      ),
    ),
  );

  Widget _catalog(List<CatalogAppModel> apps) {
    final s = S.of(context);
    final seen = <String>{};
    final filtered =
        apps
            .where((app) => app.appSlug.isNotEmpty && seen.add(app.appSlug))
            .where(
              (app) => '${app.displayName} ${app.appSlug}'
                  .toLowerCase()
                  .contains(_query.trim().toLowerCase()),
            )
            .toList()
          ..sort(
            (a, b) => a.displayName.toLowerCase().compareTo(
              b.displayName.toLowerCase(),
            ),
          );
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.gutter),
      children: [
        if (widget.inventoryNotice != null) ...[
          Text(
            widget.inventoryNotice!,
            key: const ValueKey('ios-inventory-unavailable'),
            style: AppText.bodyRegular,
          ),
          const SizedBox(height: 16),
        ],
        Text(s.iosAppCatalogBody(widget.childName), style: AppText.bodyRegular),
        const SizedBox(height: 16),
        TextField(
          key: const ValueKey('ios-app-catalog-search'),
          onChanged: (value) => setState(() => _query = value),
          decoration: InputDecoration(
            hintText: s.iosAppCatalogSearchHint,
            prefixIcon: const Icon(Icons.search_rounded),
          ),
        ),
        const SizedBox(height: 16),
        if (filtered.isEmpty)
          Text(s.iosAppCatalogNoMatch, style: AppText.meta)
        else
          DsGroup(
            children: [
              for (final app in filtered)
                DsRow(
                  key: ValueKey('ios-app-catalog-${app.appSlug}'),
                  title: app.displayName.isEmpty
                      ? app.appSlug
                      : app.displayName,
                  leading: SafiniArtImage.emoji(
                    AppData.getEmojiForApp(app.displayName),
                    size: 30,
                    fallback: SafiniArt.phone,
                  ),
                  trailing: const Icon(
                    Icons.chevron_right_rounded,
                    color: AppColors.textTertiary,
                  ),
                  onTap: () => _select(app),
                ),
            ],
          ),
      ],
    );
  }

  Future<void> _select(CatalogAppModel app) async {
    final cubit = context.read<ParentAppsCubit>();
    if (cubit.childId != widget.childId) return;
    final existing = cubit.ruleForSlug(app.appSlug);
    final name = existing?.displayName.isNotEmpty == true
        ? existing!.displayName
        : app.displayName;
    await showAppLimitSheet(
      context,
      cubit: cubit,
      expectedChildId: widget.childId,
      childName: widget.childName,
      isNew: existing == null,
      app: LimitsApp(
        usageAvailable: false,
        slug: app.appSlug,
        name: name,
        emoji: AppData.getEmojiForApp(name),
        usedMinutes: 0,
        limitMinutes:
            existing?.dailyLimitMinutes ?? app.defaultDailyLimitMinutes,
        isBlocked: existing?.isBlocked ?? false,
        isLimited: existing?.isLimited ?? app.defaultIsLimited,
        canRedeem: existing?.canRedeem ?? app.defaultCanRedeem,
        redeemCoinCost: existing?.redeemCoinCost ?? app.defaultRedeemCoinCost,
        redeemRewardMinutes:
            existing?.redeemRewardMinutes ?? app.defaultRedeemRewardMinutes,
        iconUrl: existing?.iconUrl ?? app.iconUrl,
      ),
    );
    if (mounted) setState(() {});
  }
}
