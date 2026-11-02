import 'package:dartz/dartz.dart' show Either;
import 'package:flutter/material.dart';
import 'package:safini/core/art/safini_art.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safini/core/app_icons/app_icon_tile.dart';
import 'package:safini/core/app_icons/ios_app_metadata_cache.dart';
import 'package:safini/core/theme/app_colors.dart';
import 'package:safini/core/theme/app_spacing.dart';
import 'package:safini/core/theme/app_typography.dart';
import 'package:safini/core/translation/generated/l10n.dart';
import 'package:safini/core/utils/error/failures.dart';
import 'package:safini/core/utils/widgets/ds/ds.dart';
import 'package:safini/features/parent/data/app_data.dart';
import 'package:safini/features/models/domain/models/installed_app.dart';
import 'package:safini/features/models/domain/models/ios_app_inventory.dart';
import 'package:safini/features/parent/domain/models/catalog_app_model.dart';
import 'package:safini/features/parent/domain/repositories/i_parent_app_usage_repository.dart';
import 'package:safini/features/parent/presentation/cubit/parent_apps_cubit.dart';
import 'package:safini/features/parent/presentation/screens/apps/parent_limits_view.dart';
import 'package:safini/features/parent/presentation/widgets/apps/app_limit_sheet.dart';

/// What an iPhone parent picks from when the iPhone cannot list its apps,
/// which is every phone outside the EU. The kid then links each picked app
/// once in Safini on the iPhone; this is never shown as the installed list.
class IosAppCatalogView extends StatefulWidget {
  const IosAppCatalogView({
    super.key,
    required this.childId,
    required this.childName,
    required this.repository,
    this.metadata,
    this.learnedApps = const [],
  });

  final String childId;
  final String childName;
  final IParentAppUsageRepository repository;

  /// Apps Safini's shield met on the kid's iPhone, with their real names.
  /// Listed first; the curated catalog follows for apps not opened yet.
  final List<InstalledApp> learnedApps;

  /// Public App Store names and icons; defaults to the shared cache.
  final IosAppMetadataCache? metadata;

  @override
  State<IosAppCatalogView> createState() => _IosAppCatalogViewState();
}

class _IosAppCatalogViewState extends State<IosAppCatalogView> {
  late Future<Either<Failure, List<CatalogAppModel>>> _request = widget
      .repository
      .fetchCatalog();
  String _query = '';
  Map<String, String> _icons = const {};
  bool _iconsRequested = false;

  /// App Store artwork by slug. A failed lookup keeps the emoji tiles.
  Future<void> _loadIcons(List<CatalogAppModel> apps) async {
    final metadata = widget.metadata ?? IosAppMetadataCache.shared;
    final decorated = await metadata.enrich(
      IosAppInventory(
        apps: [
          for (final app in apps)
            if (app.iosBundleId ?? metadata.bundleForRule(app.appSlug)
                case final String bundle)
              InstalledApp(
                packageName: bundle,
                appName: app.displayName,
                appSlug: app.appSlug,
              ),
        ],
      ),
    );
    if (!mounted) return;
    setState(() {
      _icons = {
        for (final app in decorated.apps)
          if (app.appSlug != null && app.iconUrl != null)
            app.appSlug!: app.iconUrl!,
      };
    });
  }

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

  Widget _catalog(List<CatalogAppModel> catalog) {
    final s = S.of(context);
    final byBundle = {
      for (final app in catalog)
        if (app.iosBundleId != null) app.iosBundleId!: app,
    };
    final onPhone = <CatalogAppModel>[
      for (final app in widget.learnedApps)
        if (!app.alwaysAllowed && (app.appSlug ?? '').isNotEmpty)
          byBundle[app.packageName] ??
              CatalogAppModel(
                appSlug: app.appSlug!,
                displayName: app.appName,
                iosBundleId: app.packageName,
              ),
    ];
    final apps = [...onPhone, ...catalog];
    if (!_iconsRequested) {
      _iconsRequested = true;
      _loadIcons(apps);
    }
    final seen = <String>{};
    List<CatalogAppModel> matching(List<CatalogAppModel> source) =>
        source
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
    final learned = matching(onPhone);
    final filtered = matching(catalog);
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.gutter),
      children: [
        Text(
          s.iosCatalogIntro(widget.childName),
          key: const ValueKey('ios-app-catalog-intro'),
          style: AppText.bodyRegular,
        ),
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
        if (learned.isNotEmpty) ...[
          Text(
            s.iosLearnedAppsTitle(widget.childName),
            key: const ValueKey('ios-learned-apps-title'),
            style: AppText.section,
          ),
          const SizedBox(height: 4),
          Text(s.iosLearnedAppsHint, style: AppText.meta),
          const SizedBox(height: 8),
          DsGroup(children: [for (final app in learned) _row(app)]),
          const SizedBox(height: 20),
          if (filtered.isNotEmpty) ...[
            Text(s.iosMoreAppsTitle, style: AppText.section),
            const SizedBox(height: 8),
          ],
        ],
        if (filtered.isEmpty && learned.isEmpty)
          Text(s.iosAppCatalogNoMatch, style: AppText.meta)
        else if (filtered.isNotEmpty)
          DsGroup(children: [for (final app in filtered) _row(app)]),
      ],
    );
  }

  Widget _row(CatalogAppModel app) => DsRow(
                  key: ValueKey('ios-app-catalog-${app.appSlug}'),
                  title: app.displayName.isEmpty
                      ? app.appSlug
                      : app.displayName,
                  leading: _icons.containsKey(app.appSlug)
                      ? AppIconTile(
                          emoji: AppData.getEmojiForApp(app.displayName),
                          iconUrl: _icons[app.appSlug],
                          size: 30,
                        )
                      : SafiniArtImage.emoji(
                          AppData.getEmojiForApp(app.displayName),
                          size: 30,
                          fallback: SafiniArt.phone,
                        ),
                  trailing: const Icon(
                    Icons.chevron_right_rounded,
                    color: AppColors.textTertiary,
                  ),
    onTap: () => _select(app),
  );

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
        iconUrl: existing?.iconUrl ?? app.iconUrl ?? _icons[app.appSlug],
      ),
    );
    if (mounted) setState(() {});
  }
}
