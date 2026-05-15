import 'package:flutter/material.dart';

class PersonalInfoPage extends StatelessWidget {
  const PersonalInfoPage({super.key});

  static const _mustard = Color(0xFFF6B01E);
  static const _black = Color(0xFF111111);
  static const _textGrey = Color(0xFF6B7280);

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
        title: const Text('Personal information',
            style: TextStyle(
                fontSize: 17, fontWeight: FontWeight.w700, color: _black)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
              child: Column(
                children: [
                  // Avatar with camera button
                  Stack(
                    children: [
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: _mustard,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                                color: _mustard.withValues(alpha: 0.35),
                                blurRadius: 16,
                                offset: const Offset(0, 4)),
                          ],
                        ),
                        alignment: Alignment.center,
                        child: const Text('MC',
                            style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                color: Colors.white)),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            color: const Color(0xFF1C1C1E),
                            shape: BoxShape.circle,
                            border:
                                Border.all(color: Colors.white, width: 2),
                          ),
                          child: const Icon(Icons.camera_alt_rounded,
                              color: Colors.white, size: 12),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  _field(label: 'First name', value: 'Mohamed',
                      icon: Icons.person_outline_rounded),
                  const SizedBox(height: 12),
                  _field(label: 'Last name', value: 'Chaalal',
                      icon: Icons.person_outline_rounded),
                  const SizedBox(height: 12),
                  _field(label: 'Email',
                      value: 'mohamed.chaalal@gmail.com',
                      icon: Icons.email_outlined),
                  const SizedBox(height: 12),
                  _field(label: 'Phone',
                      value: '+213 06 55 12 34 56',
                      icon: Icons.phone_outlined),
                  const SizedBox(height: 12),
                  _field(label: 'Date of birth', value: '18/04/1991',
                      icon: Icons.calendar_today_outlined),
                  const SizedBox(height: 12),
                  _field(label: 'Address',
                      value: 'Bab Ezzouar, Algiers',
                      icon: Icons.location_on_outlined),
                ],
              ),
            ),
          ),
          _saveBtn(context),
        ],
      ),
    );
  }

  Widget _field({
    required String label,
    required String value,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: _black)),
        const SizedBox(height: 6),
        Container(
          padding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 6,
                  offset: const Offset(0, 2)),
            ],
          ),
          child: Row(
            children: [
              Icon(icon, size: 18, color: _textGrey),
              const SizedBox(width: 10),
              Expanded(
                child: Text(value,
                    style:
                        const TextStyle(fontSize: 14, color: _black)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _saveBtn(BuildContext context) {
    return Container(
      color: const Color(0xFFF5F5F7),
      padding: EdgeInsets.fromLTRB(
          16, 12, 16, MediaQuery.of(context).padding.bottom + 16),
      child: SizedBox(
        width: double.infinity,
        height: 54,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: _mustard,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28)),
            elevation: 0,
          ),
          onPressed: () => Navigator.pop(context),
          child: const Text('Save changes',
              style: TextStyle(
                  fontSize: 16, fontWeight: FontWeight.w700)),
        ),
      ),
    );
  }
}
