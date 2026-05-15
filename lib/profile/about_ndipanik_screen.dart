import 'package:flutter/material.dart';

class AboutNdipanikScreen extends StatelessWidget {
  const AboutNdipanikScreen({super.key});

  static const _black = Color(0xFF111111);
  static const _textGrey = Color(0xFF6B7280);
  static const _mustard = Color(0xFFF6B01E);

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
        title: const Text('About Ndipanik',
            style: TextStyle(
                fontSize: 17, fontWeight: FontWeight.w700, color: _black)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 32),
        child: Column(
          children: [
            // App logo + version
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: _mustard,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                      color: _mustard.withValues(alpha: 0.35),
                      blurRadius: 20,
                      offset: const Offset(0, 6)),
                ],
              ),
              alignment: Alignment.center,
              child: const Text('N',
                  style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.w900,
                      color: Colors.white)),
            ),
            const SizedBox(height: 14),
            const Text('Ndipanik',
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: _black)),
            const SizedBox(height: 4),
            const Text('Roadside assistance, on demand',
                style: TextStyle(fontSize: 13, color: _textGrey)),
            const SizedBox(height: 10),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFFECFDF5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text('v1.0.0 (build 142)',
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF10B981))),
            ),

            const SizedBox(height: 28),

            _card([
              _row('What\'s new', onTap: () {}),
              _divider(),
              _row('Rate Ndipanik', onTap: () {}),
              _divider(),
              _row('Share with a friend', onTap: () {}),
            ]),

            const SizedBox(height: 14),

            _card([
              _row('Terms of service', onTap: () {}),
              _divider(),
              _row('Privacy policy', onTap: () {}),
              _divider(),
              _row('Open-source licenses', onTap: () {}),
              _divider(),
              _rowWithValue('Contact', value: 'hello@ndipanik.dz'),
            ]),

            const SizedBox(height: 32),

            const Text(
              'Made in Algiers · © 2026 Ndipanik SARL\nAll rights reserved',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11, color: Color(0xFFD1D5DB)),
            ),
          ],
        ),
      ),
    );
  }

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

  Widget _row(String label, {required VoidCallback onTap}) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          child: Row(
            children: [
              Expanded(
                child: Text(label,
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: _black)),
              ),
              const Icon(Icons.chevron_right_rounded,
                  color: _textGrey, size: 20),
            ],
          ),
        ),
      );

  Widget _rowWithValue(String label, {required String value}) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        child: Row(
          children: [
            Expanded(
              child: Text(label,
                  style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: _black)),
            ),
            Text(value,
                style: const TextStyle(fontSize: 13, color: _textGrey)),
          ],
        ),
      );

  Widget _divider() => const Divider(
      height: 1, thickness: 1, indent: 16, color: Color(0xFFF3F4F6));
}
