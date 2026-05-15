import 'dart:async';
import 'package:flutter/material.dart';
import '../widgets/map_preview.dart';
import 'request_model.dart';

class IncomingRequestSheet extends StatefulWidget {
  final RequestModel request;
  const IncomingRequestSheet({super.key, required this.request});

  @override
  State<IncomingRequestSheet> createState() => _IncomingRequestSheetState();
}

class _IncomingRequestSheetState extends State<IncomingRequestSheet> {
  static const _mustard = Color(0xFFF6B01E);
  static const _black = Color(0xFF111111);
  static const _textGrey = Color(0xFF6B7280);

  late int _offerPrice;
  int _secondsLeft = 10;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    final req = widget.request;
    _offerPrice = ((req.minPrice + req.maxPrice) / 2).round();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      if (_secondsLeft > 0) {
        setState(() => _secondsLeft--);
      } else {
        t.cancel();
        Navigator.pop(context);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final req = widget.request;
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 10),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          _header(req),
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _clientRow(req),
                const SizedBox(height: 14),
                _priceRangeBox(req),
                const SizedBox(height: 14),
                const MapPreview(height: 100),
                const SizedBox(height: 10),
                _infoRow(req),
                const SizedBox(height: 14),
                _sliderSection(req),
                const SizedBox(height: 14),
                _actionButtons(),
                const SizedBox(height: 10),
                _countdown(),
                SizedBox(
                    height: MediaQuery.of(context).padding.bottom + 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Dark header ────────────────────────────────────────────────────────────

  Widget _header(RequestModel req) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: const BoxDecoration(
        color: Color(0xFF1A1208),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: _mustard.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.car_repair, color: _mustard, size: 20),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                req.serviceType,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700),
              ),
              const Text(
                'Incoming request near you',
                style: TextStyle(color: Colors.white54, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── Client row ─────────────────────────────────────────────────────────────

  Widget _clientRow(RequestModel req) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: const Color(0xFF374151),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              req.clientInitials,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w800),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              req.clientName,
              style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: _black),
            ),
            Text(
              '${req.distanceKm} km away · ${req.driveMinutes} min drive',
              style: const TextStyle(fontSize: 12, color: _textGrey),
            ),
          ],
        ),
      ],
    );
  }

  // ── Price range box ────────────────────────────────────────────────────────

  Widget _priceRangeBox(RequestModel req) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _mustard.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'SYSTEM PRICE RANGE',
            style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: _textGrey,
                letterSpacing: 0.8),
          ),
          const SizedBox(height: 3),
          Text(
            '${req.minPrice} DA  →  ${req.maxPrice} DA',
            style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: _mustard),
          ),
        ],
      ),
    );
  }

  // ── Info row ───────────────────────────────────────────────────────────────

  Widget _infoRow(RequestModel req) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _chip(Icons.location_on_outlined, '${req.distanceKm} km'),
        _chip(Icons.access_time_rounded, '${req.driveMinutes} min'),
        _chip(Icons.star_rounded, '${req.rating}', color: _mustard),
      ],
    );
  }

  Widget _chip(IconData icon, String label, {Color color = _textGrey}) {
    return Row(
      children: [
        Icon(icon, size: 15, color: color),
        const SizedBox(width: 4),
        Text(label,
            style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: _black)),
      ],
    );
  }

  // ── Slider section ─────────────────────────────────────────────────────────

  Widget _sliderSection(RequestModel req) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Your offer',
                style: TextStyle(
                    fontSize: 14,
                    color: _textGrey,
                    fontWeight: FontWeight.w500)),
            Text('$_offerPrice DA',
                style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: _mustard)),
          ],
        ),
        const SizedBox(height: 6),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: _mustard,
            inactiveTrackColor: Colors.grey.shade200,
            thumbColor: Colors.white,
            thumbShape:
                const RoundSliderThumbShape(enabledThumbRadius: 13, elevation: 3),
            overlayColor: _mustard.withValues(alpha: 0.15),
            trackHeight: 4,
          ),
          child: Slider(
            value: _offerPrice.toDouble(),
            min: req.minPrice.toDouble(),
            max: req.maxPrice.toDouble(),
            onChanged: (v) => setState(() => _offerPrice = v.round()),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${req.minPrice} DA',
                  style: const TextStyle(fontSize: 11, color: _textGrey)),
              Text('${req.maxPrice} DA',
                  style: const TextStyle(fontSize: 11, color: _textGrey)),
            ],
          ),
        ),
      ],
    );
  }

  // ── Action buttons ─────────────────────────────────────────────────────────

  Widget _actionButtons() {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: SizedBox(
            height: 52,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: _mustard,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Send Offer · $_offerPrice DA',
                style: const TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 2,
          child: SizedBox(
            height: 52,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey.shade200,
                foregroundColor: Colors.black87,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
              onPressed: () => Navigator.pop(context),
              child: const Text('Reject',
                  style: TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w600)),
            ),
          ),
        ),
      ],
    );
  }

  // ── Countdown ──────────────────────────────────────────────────────────────

  Widget _countdown() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Auto-expires in',
            style: TextStyle(fontSize: 12, color: _textGrey)),
        const SizedBox(width: 6),
        Container(
          width: 8,
          height: 8,
          decoration: const BoxDecoration(
              color: Colors.red, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(
          '00:${_secondsLeft.toString().padLeft(2, '0')}',
          style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Colors.red),
        ),
      ],
    );
  }
}
