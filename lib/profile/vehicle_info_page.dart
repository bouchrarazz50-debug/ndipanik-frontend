import 'package:flutter/material.dart';

class VehicleInfoPage extends StatelessWidget {
  const VehicleInfoPage({super.key});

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
        title: const Text('Vehicle',
            style: TextStyle(
                fontSize: 17, fontWeight: FontWeight.w700, color: _black)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
              child: Column(
                children: [
                  // Active vehicle card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: _mustard,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text('ACTIVE VEHICLE',
                                  style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 1,
                                      color: Colors.white70)),
                              SizedBox(height: 4),
                              Text('Peugeot Partner',
                                  style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w900,
                                      color: Colors.white)),
                              SizedBox(height: 2),
                              Text('White · 2019',
                                  style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.white70)),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1C1C1E),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text('123-456-07',
                                  style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.white)),
                            ),
                            const SizedBox(height: 10),
                            const Icon(Icons.directions_bus_rounded,
                                color: Colors.white70, size: 36),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  _field(label: 'Brand', value: 'Peugeot',
                      icon: Icons.directions_car_outlined),
                  const SizedBox(height: 12),
                  _field(label: 'Model', value: 'Partner',
                      icon: Icons.directions_car_outlined),
                  const SizedBox(height: 12),
                  _field(label: 'Color', value: 'White',
                      icon: Icons.color_lens_outlined),
                  const SizedBox(height: 12),
                  _field(label: 'Year', value: '2019',
                      icon: Icons.calendar_today_outlined),
                  const SizedBox(height: 12),
                  _field(label: 'Plate number', value: '123-456-07',
                      icon: Icons.tag_rounded),

                  const SizedBox(height: 20),

                  // Photo upload buttons
                  Row(
                    children: [
                      Expanded(child: _uploadBtn('Front photo')),
                      const SizedBox(width: 12),
                      Expanded(child: _uploadBtn('Back photo')),
                    ],
                  ),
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

  Widget _uploadBtn(String label) {
    return Container(
      height: 64,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 1.5),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 6,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.upload_rounded, color: _textGrey, size: 22),
          const SizedBox(height: 4),
          Text(label,
              style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: _textGrey)),
        ],
      ),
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
