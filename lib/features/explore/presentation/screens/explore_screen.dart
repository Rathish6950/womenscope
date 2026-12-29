import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/localization/app_locale.dart';
import '../../../../core/responsive/responsive.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/ws_card.dart';
import '../../../../core/widgets/ws_icon_badge.dart';
import '../../../../core/widgets/ws_responsive_container.dart';
import '../../../indian_laws/presentation/screens/indian_laws_screen.dart';
import '../../../legal_rights/data/legal_rights_data.dart';
import '../../../legal_rights/presentation/screens/legal_right_detail_screen.dart';

class ExploreScreen extends ConsumerStatefulWidget {
  const ExploreScreen({super.key});

  @override
  ConsumerState<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends ConsumerState<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final language = ref.watch(appLocaleProvider);
    final isTamil = language == AppLanguage.tamil;
    final theme = Theme.of(context);
    final columns = Responsive.gridColumnCount(context);

    final normalized = _query.trim().toLowerCase();
    final filtered = normalized.isEmpty
        ? LegalRightsData.categories
        : LegalRightsData.categories
            .where(
              (c) =>
                  c.title.toLowerCase().contains(normalized) ||
                  c.tamilTitle.toLowerCase().contains(normalized) ||
                  c.summary.toLowerCase().contains(normalized),
            )
            .toList();

    return SingleChildScrollView(
      child: WsResponsiveContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              isTamil ? 'சட்ட உரிமைகள்' : 'Legal Rights Categories',
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: AppSpacing.xxs),
            Text(
              isTamil
                  ? 'ஒவ்வொரு தலைப்பையும் தட்டி எளிய விளக்கத்தைப் பார்க்கவும்.'
                  : 'Tap any topic to read a simple, clear summary of your rights.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: AppSpacing.md),
            SearchBar(
              controller: _searchController,
              hintText: isTamil
                  ? 'உரிமைகளைத் தேடுங்கள்...'
                  : 'Search legal categories...',
              leading: const Icon(Icons.search_rounded),
              trailing: _query.isNotEmpty
                  ? [
                      IconButton(
                        tooltip: 'Clear search',
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                      ),
                    ]
                  : null,
              elevation: const WidgetStatePropertyAll(0),
              onChanged: (value) => setState(() => _query = value),
            ),
            const SizedBox(height: AppSpacing.md),
            WsCard(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const IndianLawsScreen(),
                ),
              ),
              child: Row(
                children: [
                  const WsIconBadge(icon: Icons.account_balance_rounded),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isTamil
                              ? 'இந்திய சட்டங்கள் & பிரிவுகள்'
                              : 'Indian Laws & Legal Provisions',
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppSpacing.xxs),
                        Text(
                          isTamil
                              ? 'அரசியலமைப்பு, PWDVA, POSH, BNS, BNSS'
                              : 'Constitution, PWDVA 2005, POSH 2013, BNS & BNSS 2023',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            if (filtered.isEmpty)
              WsCard(
                child: Text(
                  'No categories match "$_query".',
                  style: theme.textTheme.bodyMedium,
                ),
              )
            else
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filtered.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: AppSpacing.sm,
                  mainAxisSpacing: AppSpacing.sm,
                  mainAxisExtent: 122,
                ),
                itemBuilder: (context, index) {
                  final category = filtered[index];
                  return WsCard(
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) =>
                            LegalRightDetailScreen(category: category),
                      ),
                    ),
                    child: Row(
                      children: [
                        WsIconBadge(icon: category.icon),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isTamil ? category.tamilTitle : category.title,
                                style: theme.textTheme.titleMedium,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: AppSpacing.xxs),
                              Text(
                                category.summary,
                                style: theme.textTheme.bodyMedium,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right_rounded),
                      ],
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
