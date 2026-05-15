import 'package:flutter/material.dart';
import '../constants/colors.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _pushNotifications = true;
  bool _requestSounds = true;
  bool _messageSounds = true;
  bool _locationAlways = false;
  bool _darkMode = false;

  String _language = 'English';

  static const _languages = ['English', 'Français', 'العربية'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: Column(
        children: [
          _header(context),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _sectionLabel('Notifications'),
                _card([
                  _toggle(
                    icon: Icons.notifications_outlined,
                    label: 'Push Notifications',
                    subtitle: 'Receive alerts for new requests',
                    value: _pushNotifications,
                    onChanged: (v) => setState(() => _pushNotifications = v),
                  ),
                  _divider(),
                  _toggle(
                    icon: Icons.volume_up_outlined,
                    label: 'Request Sounds',
                    subtitle: 'Play sound for incoming requests',
                    value: _requestSounds,
                    onChanged: (v) => setState(() => _requestSounds = v),
                  ),
                  _divider(),
                  _toggle(
                    icon: Icons.chat_bubble_outline_rounded,
                    label: 'Message Sounds',
                    subtitle: 'Play sound for new messages',
                    value: _messageSounds,
                    onChanged: (v) => setState(() => _messageSounds = v),
                  ),
                ]),
                const SizedBox(height: 20),
                _sectionLabel('Privacy & Location'),
                _card([
                  _toggle(
                    icon: Icons.location_on_outlined,
                    label: 'Background Location',
                    subtitle: 'Allow location access when app is closed',
                    value: _locationAlways,
                    onChanged: (v) => setState(() => _locationAlways = v),
                  ),
                ]),
                const SizedBox(height: 20),
                _sectionLabel('Appearance'),
                _card([
                  _toggle(
                    icon: Icons.dark_mode_outlined,
                    label: 'Dark Mode',
                    subtitle: 'Switch to dark theme',
                    value: _darkMode,
                    onChanged: (v) => setState(() => _darkMode = v),
                  ),
                  _divider(),
                  _languageRow(),
                ]),
                const SizedBox(height: 20),
                _sectionLabel('Account'),
                _card([
                  _actionRow(
                    icon: Icons.lock_outline_rounded,
                    label: 'Change Password',
                    onTap: () {},
                  ),
                  _divider(),
                  _actionRow(
                    icon: Icons.delete_outline_rounded,
                    label: 'Delete Account',
                    color: const Color(0xFFEF4444),
                    onTap: () => _confirmDelete(context),
                  ),
                ]),
                const SizedBox(height: 32),
                const Center(
                  child: Text(
                    'Ndipanik v1.0.0',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF9CA3AF),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 8,
        bottom: 12,
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded,
                size: 18, color: Color(0xFF111111)),
            onPressed: () => Navigator.pop(context),
          ),
          const Expanded(
            child: Text(
              'Settings',
              style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF111111)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 10),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: Color(0xFF6B7280),
          letterSpacing: 0.4,
        ),
      ),
    );
  }

  Widget _card(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _toggle({
    required IconData icon,
    required String label,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFFEF9EC),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primaryMustard, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF111111))),
                const SizedBox(height: 2),
                Text(subtitle,
                    style: const TextStyle(
                        fontSize: 12, color: Color(0xFF9CA3AF))),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: AppColors.primaryMustard,
            activeTrackColor: AppColors.primaryMustard.withValues(alpha: 0.4),
          ),
        ],
      ),
    );
  }

  Widget _languageRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFFEF9EC),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.language_outlined,
                color: AppColors.primaryMustard, size: 20),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Text('Language',
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF111111))),
          ),
          GestureDetector(
            onTap: () => _pickLanguage(),
            child: Row(
              children: [
                Text(_language,
                    style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.primaryMustard,
                        fontWeight: FontWeight.w600)),
                const SizedBox(width: 4),
                const Icon(Icons.chevron_right_rounded,
                    color: Color(0xFF9CA3AF), size: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionRow({
    required IconData icon,
    required String label,
    Color? color,
    required VoidCallback onTap,
  }) {
    final c = color ?? const Color(0xFF111111);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color != null
                    ? const Color(0xFFFEF2F2)
                    : const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: c, size: 20),
            ),
            const SizedBox(width: 14),
            Text(label,
                style: TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w600, color: c)),
            const Spacer(),
            Icon(Icons.chevron_right_rounded,
                color: color != null ? c : const Color(0xFF9CA3AF),
                size: 20),
          ],
        ),
      ),
    );
  }

  Widget _divider() {
    return const Divider(
        height: 1, thickness: 1, indent: 70, color: Color(0xFFF3F4F6));
  }

  void _pickLanguage() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFE5E7EB),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const Text('Select Language',
                style:
                    TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            ..._languages.map((lang) => ListTile(
                  title: Text(lang),
                  trailing: _language == lang
                      ? const Icon(Icons.check_rounded,
                          color: AppColors.primaryMustard)
                      : null,
                  onTap: () {
                    setState(() => _language = lang);
                    Navigator.pop(ctx);
                  },
                )),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Delete Account',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
        content: const Text(
          'This action is permanent. All your data will be deleted and cannot be recovered.',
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
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Delete',
                style: TextStyle(
                    color: Color(0xFFEF4444),
                    fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}
