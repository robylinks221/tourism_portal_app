import '../widgets/platform_brand_logo.dart';
import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../services/session_navigation.dart';
import '../widgets/current_user_avatar.dart';
import 'admin_catalog_page.dart';
import 'admin_advertisements_page.dart';
import 'admin_awards_hub_page.dart';
import 'admin_countries_page.dart';
import 'admin_onboarding_slides_page.dart';
import 'admin_provider_verification_page.dart';
import 'admin_settings_page.dart';
import 'admin_manage_users_page.dart';

const _forest = Color(0xFF165B5D);
const _deep = Color(0xFF103F42);
const _orange = Color(0xFFF46627);
const _canvas = Color(0xFFF4EEE1);
const _muted = Color(0xFF718082);

class AdminHomePage extends StatelessWidget {
  const AdminHomePage({super.key});

  void _comingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature is not available yet.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _open(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final columns = width >= 760 ? 3 : 2;
    return Scaffold(
      backgroundColor: const Color(0xFFF4EEE1),
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 20,
        title: const Row(
          children: [
            PlatformBrandLogo(size: 34),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Tourist Guide',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            onPressed: () => _comingSoon(context, 'Notifications'),
            icon: const Icon(Icons.notifications_none_rounded),
          ),
          IconButton(
            tooltip: 'Sign out',
            onPressed: () => signOutAndShowLogin(context),
            icon: const Icon(Icons.logout_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 36),
          children: [
            _WelcomeHeader(
              name:
                  (AuthService.instance.currentUser?.name
                          ?.trim()
                          .split(RegExp(r'\s+'))
                          .firstWhere(
                            (part) => part.isNotEmpty,
                            orElse: () => 'Administrator',
                          ) ??
                      'Administrator'),
            ),
            const SizedBox(height: 25),
            const _SectionHeading(
              title: 'Priority workspace',
              subtitle: 'The tasks that need your attention',
            ),
            const SizedBox(height: 12),
            _FeatureBanner(
              icon: Icons.verified_user_outlined,
              title: 'Provider verification',
              description:
                  'Review guide and tour operator profiles before awarding verification status.',
              button: 'Review profiles',
              onTap:
                  () => _open(context, const AdminProviderVerificationPage()),
            ),
            const SizedBox(height: 26),
            const _SectionHeading(
              title: 'Content & destinations',
              subtitle: 'Manage what travellers discover',
            ),
            const SizedBox(height: 12),
            _ActionGrid(
              columns: columns,
              actions: [
                _Action(
                  Icons.public_rounded,
                  'Countries',
                  'Country hubs & images',
                  () => _open(context, const AdminCountriesPage()),
                ),
                _Action(
                  Icons.landscape_outlined,
                  'Tourism Catalog',
                  'Activities & destinations',
                  () => _open(context, const AdminCatalogPage()),
                ),
                _Action(
                  Icons.view_carousel_outlined,
                  'First Page Slides',
                  'Welcome screens',
                  () => _open(context, const AdminOnboardingSlidesPage()),
                ),
              ],
            ),
            const SizedBox(height: 26),
            const _SectionHeading(
              title: 'Campaigns & recognition',
              subtitle: 'Promotions and tourism awards',
            ),
            const SizedBox(height: 12),
            _ActionGrid(
              columns: columns,
              actions: [
                _Action(
                  Icons.campaign_outlined,
                  'Advertisements',
                  'Posters, schedules & reach',
                  () => _open(context, const AdminAdvertisementsPage()),
                  accent: true,
                ),
                _Action(
                  Icons.workspace_premium_outlined,
                  'Guide Awards',
                  'Awards & judging',
                  () => _open(context, const AdminAwardsHubPage()),
                ),
              ],
            ),
            const SizedBox(height: 26),
            const _SectionHeading(
              title: 'Platform administration',
              subtitle: 'Account and platform controls',
            ),
            const SizedBox(height: 12),
            _ActionGrid(
              columns: columns,
              actions: [
                _Action(
                  Icons.manage_accounts_outlined,
                  'Manage Users',
                  'Account administration',
                  () => _open(context, const AdminManageUsersPage()),
                ),
                _Action(
                  Icons.settings_outlined,
                  'Settings',
                  'Platform controls',
                  () => _open(context, const AdminSettingsPage()),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'TOURIST GUIDE  •  ADMIN WORKSPACE',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10,
                letterSpacing: 1.5,
                color: _muted,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _PremiumAdminNavigation(
        onSelected: (index) {
          switch (index) {
            case 0:
              break;
            case 1:
              _open(context, const AdminCatalogPage());
              break;
            case 2:
              _open(context, const AdminProviderVerificationPage());
              break;
            case 3:
              _open(context, const AdminAdvertisementsPage());
              break;
          }
        },
      ),
    );
  }
}

class _WelcomeHeader extends StatelessWidget {
  const _WelcomeHeader({required this.name});
  final String name;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(22),
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        colors: [_deep, _forest],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(22),
      boxShadow: [
        BoxShadow(
          color: _deep.withValues(alpha: .13),
          blurRadius: 18,
          offset: const Offset(0, 8),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const CurrentUserAvatar(
              radius: 23,
              backgroundColor: Colors.white,
              foregroundColor: _forest,
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ADMIN WORKSPACE',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: .65),
                      fontSize: 10,
                      letterSpacing: 1.7,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Welcome, $name',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 17),
        Text(
          'Your control centre for destinations, providers, promotions and tourism experiences.',
          style: TextStyle(
            color: Colors.white.withValues(alpha: .81),
            height: 1.5,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: .11),
            borderRadius: BorderRadius.circular(30),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.shield_outlined, size: 14, color: Colors.white),
              SizedBox(width: 7),
              Text(
                'Administrator access',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title, required this.subtitle});
  final String title, subtitle;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: const TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.w800,
          color: _deep,
          letterSpacing: -.4,
        ),
      ),
      const SizedBox(height: 3),
      Text(subtitle, style: const TextStyle(fontSize: 12, color: _muted)),
    ],
  );
}

class _FeatureBanner extends StatelessWidget {
  const _FeatureBanner({
    required this.icon,
    required this.title,
    required this.description,
    required this.button,
    required this.onTap,
  });
  final IconData icon;
  final String title, description, button;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: _forest.withValues(alpha: .09)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: _forest.withValues(alpha: .08),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Icon(icon, color: _forest, size: 23),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: _deep,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        description,
                        style: const TextStyle(
                          color: _muted,
                          fontSize: 12,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Text(
                  button,
                  style: const TextStyle(
                    color: _forest,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(width: 5),
                const Icon(
                  Icons.arrow_forward_rounded,
                  color: _forest,
                  size: 17,
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

class _Action {
  const _Action(
    this.icon,
    this.title,
    this.subtitle,
    this.onTap, {
    this.accent = false,
    this.enabled = true,
  });
  final IconData icon;
  final String title, subtitle;
  final VoidCallback onTap;
  final bool accent, enabled;
}

class _ActionGrid extends StatelessWidget {
  const _ActionGrid({required this.columns, required this.actions});
  final int columns;
  final List<_Action> actions;
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final gap = 11.0;
      final cardWidth = (constraints.maxWidth - (columns - 1) * gap) / columns;
      return Wrap(
        spacing: gap,
        runSpacing: gap,
        children: [
          for (final action in actions)
            SizedBox(width: cardWidth, child: _ActionTile(action: action)),
        ],
      );
    },
  );
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({required this.action});
  final _Action action;
  @override
  Widget build(BuildContext context) => Material(
    color: action.enabled ? Colors.white : const Color(0xFFF8F7F4),
    borderRadius: BorderRadius.circular(18),
    child: InkWell(
      onTap: action.onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        constraints: const BoxConstraints(minHeight: 145),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: _forest.withValues(alpha: .075)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: (action.accent ? _orange : _forest).withValues(
                  alpha: .10,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                action.icon,
                color: action.accent ? _orange : _forest,
                size: 22,
              ),
            ),
            const SizedBox(height: 13),
            Text(
              action.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: _deep,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              action.subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 11, color: _muted, height: 1.3),
            ),
          ],
        ),
      ),
    ),
  );
}

/// A floating, safe-area-aware navigation dock for the admin workspace.
/// Uses the published primary palette rather than a fixed brand colour.
class _PremiumAdminNavigation extends StatelessWidget {
  const _PremiumAdminNavigation({required this.onSelected});
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final surface = dark ? Theme.of(context).colorScheme.surface : Colors.white;
    final muted = dark ? Colors.white70 : const Color(0xFF7D8B8A);
    final bottom = MediaQuery.paddingOf(context).bottom;
    return Container(
      color: Colors.transparent,
      padding: EdgeInsets.fromLTRB(16, 7, 16, bottom > 0 ? bottom + 7 : 15),
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            decoration: BoxDecoration(
              color: surface,
              borderRadius: BorderRadius.circular(25),
              border: Border.all(color: primary.withValues(alpha: .09)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: dark ? .22 : .09),
                  blurRadius: 26,
                  offset: const Offset(0, 9),
                ),
                BoxShadow(
                  color: primary.withValues(alpha: .045),
                  blurRadius: 12,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                _AdminDockItem(
                  index: 0,
                  label: 'Home',
                  icon: Icons.grid_view_rounded,
                  active: true,
                  primary: primary,
                  muted: muted,
                  onTap: onSelected,
                ),
                _AdminDockItem(
                  index: 1,
                  label: 'Catalog',
                  icon: Icons.explore_outlined,
                  active: false,
                  primary: primary,
                  muted: muted,
                  onTap: onSelected,
                ),
                _AdminDockItem(
                  index: 2,
                  label: 'Approvals',
                  icon: Icons.verified_user_outlined,
                  active: false,
                  primary: primary,
                  muted: muted,
                  onTap: onSelected,
                ),
                _AdminDockItem(
                  index: 3,
                  label: 'Adverts',
                  icon: Icons.campaign_outlined,
                  active: false,
                  primary: primary,
                  muted: muted,
                  onTap: onSelected,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AdminDockItem extends StatelessWidget {
  const _AdminDockItem({
    required this.index,
    required this.label,
    required this.icon,
    required this.active,
    required this.primary,
    required this.muted,
    required this.onTap,
  });
  final int index;
  final String label;
  final IconData icon;
  final bool active;
  final Color primary;
  final Color muted;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Semantics(
        button: true,
        selected: active,
        label: label,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => onTap(index),
            borderRadius: BorderRadius.circular(18),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOutCubic,
              padding: const EdgeInsets.symmetric(vertical: 9),
              decoration: BoxDecoration(
                color:
                    active
                        ? primary.withValues(alpha: .10)
                        : Colors.transparent,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 23, color: active ? primary : muted),
                  const SizedBox(height: 5),
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: active ? FontWeight.w800 : FontWeight.w600,
                      color: active ? primary : muted,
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
