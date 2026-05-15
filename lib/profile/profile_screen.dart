import 'package:flutter/material.dart';
import 'personal_info_page.dart';
import 'vehicle_info_page.dart';
import 'help_center_page.dart';
import 'wallet_screen.dart';
import 'transaction_history_screen.dart';
import 'service_area_screen.dart';
import 'privacy_security_screen.dart';
import 'about_ndipanik_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const _mustard = Color(0xFFF6B01E);
  static const _black = Color(0xFF111111);
  static const _textGrey = Color(0xFF6B7280);
  static const _bg = Color(0xFFF5F5F7);

  bool _notificationsOn = true;
  String _language = 'EN';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: CustomScrollView(
        slivers: [
          // ── App bar ────────────────────────────────────────────────────
          SliverAppBar(
            pinned: true,
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            automaticallyImplyLeading: false,
            title: const Text(
              'Profile',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: _black,
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.settings_outlined,
                    color: _black, size: 22),
                onPressed: () {},
              ),
            ],
          ),

          SliverToBoxAdapter(
            child: Column(
              children: [
                const SizedBox(height: 16),
                _profileCard(),
                const SizedBox(height: 12),
                _verifiedRow(),
                const SizedBox(height: 20),
                _sectionLabel('ACCOUNT'),
                const SizedBox(height: 8),
                _accountSection(),
                const SizedBox(height: 20),
                _sectionLabel('EARNINGS'),
                const SizedBox(height: 8),
                _earningsSection(),
                const SizedBox(height: 20),
                _sectionLabel('PREFERENCES'),
                const SizedBox(height: 8),
                _preferencesSection(),
                const SizedBox(height: 20),
                _sectionLabel('SUPPORT'),
                const SizedBox(height: 8),
                _supportSection(),
                const SizedBox(height: 20),
                _logoutRow(),
                const SizedBox(height: 20),
                const Text(
                  'Ndipanik · v1.0.0',
                  style: TextStyle(fontSize: 12, color: Color(0xFFD1D5DB)),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _bottomNav(),
    );
  }

  // ── Profile card ──────────────────────────────────────────────────────────

  Widget _profileCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _mustard,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Avatar with edit icon
              Stack(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.10),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      'MC',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: _black,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A1A1A),
                        shape: BoxShape.circle,
                        border: Border.all(color: _mustard, width: 1.5),
                      ),
                      child: const Icon(Icons.edit_rounded,
                          color: Colors.white, size: 10),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 14),
              // Name + type
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text(
                          'Mohamed Chaalal',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: _black,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          width: 16,
                          height: 16,
                          decoration: const BoxDecoration(
                            color: Color(0xFF10B981),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.check_rounded,
                              color: Colors.white, size: 10),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    const Text(
                      'Provider · Car dépannage',
                      style: TextStyle(
                        fontSize: 12,
                        color: _black,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.star_rounded,
                              color: _black, size: 13),
                          SizedBox(width: 4),
                          Text(
                            '4.8 · 312 jobs',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: _black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Stats
          Row(
            children: [
              _statCell('312', 'JOBS'),
              _statDivider(),
              _statCell('4.8', 'RATING'),
              _statDivider(),
              _statCell('98%', 'ACCEPT'),
              _statDivider(),
              _statCell('2y', 'MEMBER'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statCell(String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(value,
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: _black)),
          const SizedBox(height: 2),
          Text(label,
              style: const TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                  color: _black,
                  letterSpacing: 0.4)),
        ],
      ),
    );
  }

  Widget _statDivider() => Container(
      width: 1, height: 28, color: Colors.black.withValues(alpha: 0.15));

  // ── Verified row ──────────────────────────────────────────────────────────

  Widget _verifiedRow() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: const Color(0xFFECFDF5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.verified_rounded,
                color: Color(0xFF10B981), size: 18),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Account verified',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: _black)),
                Text('All documents approved',
                    style: TextStyle(fontSize: 12, color: _textGrey)),
              ],
            ),
          ),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFECFDF5),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'Active',
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF10B981)),
            ),
          ),
        ],
      ),
    );
  }

  // ── Section label ─────────────────────────────────────────────────────────

  Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.8,
            color: _textGrey,
          ),
        ),
      ),
    );
  }

  // ── Account section ───────────────────────────────────────────────────────

  Widget _accountSection() {
    return _card([
      _row(
        icon: Icons.person_outline_rounded,
        label: 'Personal information',
        sub: 'Name, date of birth, phone',
        onTap: () => _push(const PersonalInfoPage()),
      ),
      _divider(),
      _row(
        icon: Icons.directions_car_outlined,
        label: 'Vehicle',
        sub: 'Peugeot Partner · 123-456-07',
        onTap: () => _push(const VehicleInfoPage()),
      ),
      _divider(),
      _rowWithBadge(
        icon: Icons.badge_outlined,
        label: 'Documents',
        sub: 'License · Registration',
        badge: 'Verified',
        badgeColor: const Color(0xFF10B981),
        badgeBg: const Color(0xFFECFDF5),
      ),
    ]);
  }

  // ── Earnings section ──────────────────────────────────────────────────────

  Widget _earningsSection() {
    return _card([
      _rowWithBadge(
        icon: Icons.account_balance_wallet_outlined,
        label: 'Wallet',
        sub: 'Available · 12,400 DA',
        badge: 'Withdraw',
        badgeColor: _mustard,
        badgeBg: Colors.transparent,
        onTap: () => _push(const WalletScreen()),
      ),
      _divider(),
      _row(
        icon: Icons.receipt_long_outlined,
        label: 'Transaction history',
        sub: '',
        onTap: () => _push(const TransactionHistoryScreen()),
      ),
    ]);
  }

  // ── Preferences section ───────────────────────────────────────────────────

  Widget _preferencesSection() {
    return _card([
      _row(
        icon: Icons.location_on_outlined,
        label: 'Service area',
        sub: 'Bab Ezzouar · 15 km radius',
        onTap: () => _push(const ServiceAreaScreen()),
      ),
      _divider(),
      _rowWithToggle(
        icon: Icons.notifications_outlined,
        label: 'Notifications',
        sub: _notificationsOn ? 'On · All requests' : 'Off',
        value: _notificationsOn,
        onChanged: (v) => setState(() => _notificationsOn = v),
      ),
      _divider(),
      _languageRow(),
      _divider(),
      _row(
        icon: Icons.lock_outline_rounded,
        label: 'Privacy & security',
        sub: 'Password · Permissions',
        onTap: () => _push(const PrivacySecurityScreen()),
      ),
    ]);
  }

  // ── Support section ───────────────────────────────────────────────────────

  Widget _supportSection() {
    return _card([
      _row(
        icon: Icons.help_outline_rounded,
        label: 'Help center',
        sub: 'FAQs and live chat',
        onTap: () => _push(const HelpCenterPage()),
      ),
      _divider(),
      _row(
        icon: Icons.info_outline_rounded,
        label: 'About Ndipanik',
        sub: 'Version 1.0.0',
        onTap: () => _push(const AboutNdipanikScreen()),
      ),
    ]);
  }

  // ── Logout ────────────────────────────────────────────────────────────────

  Widget _logoutRow() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2)),
        ],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => _confirmLogout(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF2F2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.logout_rounded,
                    color: Color(0xFFEF4444), size: 18),
              ),
              const SizedBox(width: 12),
              const Text(
                'Log out',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFFEF4444),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _confirmLogout() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Log out',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
        content: const Text(
          'Are you sure you want to log out?',
          style: TextStyle(
              color: Color(0xFF6B7280), fontSize: 14, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel',
                style: TextStyle(color: Color(0xFF6B7280))),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.popUntil(context, (route) => route.isFirst);
            },
            child: const Text('Log out',
                style: TextStyle(
                    color: Color(0xFFEF4444),
                    fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  // ── Shared helpers ────────────────────────────────────────────────────────

  Widget _card(List<Widget> children) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _row({
    required IconData icon,
    required String label,
    required String sub,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            _iconBox(icon),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: _black)),
                  if (sub.isNotEmpty) ...[
                    const SizedBox(height: 1),
                    Text(sub,
                        style: const TextStyle(
                            fontSize: 12, color: _textGrey)),
                  ],
                ],
              ),
            ),
            if (onTap != null)
              const Icon(Icons.chevron_right_rounded,
                  color: _textGrey, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _rowWithBadge({
    required IconData icon,
    required String label,
    required String sub,
    required String badge,
    required Color badgeColor,
    required Color badgeBg,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            _iconBox(icon),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: _black)),
                  if (sub.isNotEmpty) ...[
                    const SizedBox(height: 1),
                    Text(sub,
                        style: const TextStyle(
                            fontSize: 12, color: _textGrey)),
                  ],
                ],
              ),
            ),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: badgeBg,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                badge,
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: badgeColor),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _rowWithToggle({
    required IconData icon,
    required String label,
    required String sub,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          _iconBox(icon),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: _black)),
                Text(sub,
                    style: const TextStyle(
                        fontSize: 12, color: _textGrey)),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeTrackColor: _mustard,
            activeThumbColor: Colors.white,
          ),
        ],
      ),
    );
  }

  Widget _languageRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          _iconBox(Icons.language_rounded),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Language',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: _black)),
                Text('English',
                    style: TextStyle(fontSize: 12, color: _textGrey)),
              ],
            ),
          ),
          Row(
            children: ['EN', 'FR', 'AR'].map((lang) {
              final selected = lang == _language;
              return GestureDetector(
                onTap: () => setState(() => _language = lang),
                child: Container(
                  margin: const EdgeInsets.only(left: 4),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: selected ? _mustard : Colors.transparent,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    lang,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: selected ? Colors.white : _textGrey,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _iconBox(IconData icon) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, color: _mustard, size: 18),
    );
  }

  Widget _divider() => const Divider(
      height: 1, thickness: 1, indent: 62, color: Color(0xFFF3F4F6));

  void _push(Widget page) => Navigator.push(
      context, MaterialPageRoute(builder: (_) => page));

  // ── Bottom nav ────────────────────────────────────────────────────────────

  Widget _bottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.07),
            blurRadius: 12,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: 2,
        onTap: (i) {
          if (i != 2) Navigator.pop(context);
        },
        backgroundColor: Colors.white,
        selectedItemColor: _mustard,
        unselectedItemColor: _textGrey,
        selectedLabelStyle:
            const TextStyle(fontWeight: FontWeight.w600, fontSize: 11),
        unselectedLabelStyle: const TextStyle(fontSize: 11),
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long_outlined), label: 'Requests'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline_rounded), label: 'Profile'),
        ],
      ),
    );
  }
}
