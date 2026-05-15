import 'package:flutter/material.dart';

class PrivacySecurityScreen extends StatefulWidget {
  const PrivacySecurityScreen({super.key});

  @override
  State<PrivacySecurityScreen> createState() => _PrivacySecurityScreenState();
}

class _PrivacySecurityScreenState extends State<PrivacySecurityScreen> {
  static const _mustard = Color(0xFFF6B01E);
  static const _black = Color(0xFF111111);
  static const _textGrey = Color(0xFF6B7280);

  bool _biometric = true;
  bool _twoFactor = false;
  bool _profileVisible = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F5F7),
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              size: 18, color: _black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Privacy & security',
            style: TextStyle(
                fontSize: 17, fontWeight: FontWeight.w700, color: _black)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        child: Column(
          children: [
            _sectionLabel('SIGN IN'),
            const SizedBox(height: 8),
            _card([
              _row(
                icon: Icons.lock_outline_rounded,
                label: 'Change password',
                sub: 'Last changed 3 months ago',
                onTap: () {},
              ),
              _divider(),
              _toggleRow(
                icon: Icons.fingerprint_rounded,
                label: 'Biometric login',
                sub: 'Face ID enabled',
                value: _biometric,
                onChanged: (v) => setState(() => _biometric = v),
              ),
              _divider(),
              _toggleRow(
                icon: Icons.security_rounded,
                label: 'Two-factor authentication',
                sub: 'Add an extra layer',
                value: _twoFactor,
                onChanged: (v) => setState(() => _twoFactor = v),
              ),
            ]),

            const SizedBox(height: 20),
            _sectionLabel('SESSIONS'),
            const SizedBox(height: 8),
            _card([
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        _iconBox(Icons.phone_android_rounded),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('iPhone 14 · Algiers',
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: _black)),
                              SizedBox(height: 2),
                              Row(
                                children: [
                                  Icon(Icons.circle,
                                      size: 7, color: Color(0xFF10B981)),
                                  SizedBox(width: 5),
                                  Text('Active now',
                                      style: TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF10B981))),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 9, vertical: 3),
                          decoration: BoxDecoration(
                            color: const Color(0xFFECFDF5),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text('THIS DEVICE',
                              style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.5,
                                  color: Color(0xFF10B981))),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    GestureDetector(
                      onTap: () {},
                      child: const Text(
                        'Sign out from all other devices',
                        style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: _textGrey),
                      ),
                    ),
                  ],
                ),
              ),
            ]),

            const SizedBox(height: 20),
            _sectionLabel('DATA'),
            const SizedBox(height: 8),
            _card([
              _toggleRow(
                icon: Icons.visibility_outlined,
                label: 'Profile visibility to clients',
                sub: 'Full profile',
                value: _profileVisible,
                onChanged: (v) => setState(() => _profileVisible = v),
              ),
              _divider(),
              _row(
                icon: Icons.download_outlined,
                label: 'Download my data',
                sub: 'Get a copy of your data',
                onTap: () {},
              ),
              _divider(),
              _dangerRow(
                icon: Icons.delete_outline_rounded,
                label: 'Delete account',
                onTap: () {},
              ),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _sectionLabel(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(text,
              style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.8,
                  color: _textGrey)),
        ),
      );

  Widget _card(List<Widget> children) => Container(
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

  Widget _row({
    required IconData icon,
    required String label,
    required String sub,
    required VoidCallback onTap,
  }) =>
      InkWell(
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
                    Text(sub,
                        style: const TextStyle(
                            fontSize: 12, color: _textGrey)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded,
                  color: _textGrey, size: 20),
            ],
          ),
        ),
      );

  Widget _toggleRow({
    required IconData icon,
    required String label,
    required String sub,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) =>
      Padding(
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

  Widget _dangerRow({required IconData icon, required String label, required VoidCallback onTap}) =>
      InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF2F2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: const Color(0xFFEF4444), size: 18),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(label,
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFEF4444))),
              ),
              const Icon(Icons.chevron_right_rounded,
                  color: _textGrey, size: 20),
            ],
          ),
        ),
      );

  Widget _iconBox(IconData icon) => Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: const Color(0xFFFEF9EC),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: _mustard, size: 18),
      );

  Widget _divider() => const Divider(
      height: 1, thickness: 1, indent: 62, color: Color(0xFFF3F4F6));
}
