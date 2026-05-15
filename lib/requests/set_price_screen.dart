import 'package:flutter/material.dart';
import '../widgets/map_preview.dart';
import 'request_model.dart';
import 'waiting_screen.dart';

class SetPriceScreen extends StatefulWidget {
  final RequestModel request;
  const SetPriceScreen({super.key, required this.request});

  @override
  State<SetPriceScreen> createState() => _SetPriceScreenState();
}

class _SetPriceScreenState extends State<SetPriceScreen> {
  static const _mustard = Color(0xFFF6B01E);
  static const _black = Color(0xFF111111);
  static const _textGrey = Color(0xFF6B7280);

  late int _offerPrice;

  // Mock location names (frontend-only)
  static const _startLocation = 'Bab Ezzouar';
  static const _endLocations = {
    '1': 'Bir Mourad Raïs',
    '2': 'Kouba',
    '3': 'Hussein Dey',
  };

  String get _endLocation =>
      _endLocations[widget.request.id] ?? 'Client Location';

  @override
  void initState() {
    super.initState();
    final req = widget.request;
    _offerPrice = ((req.minPrice + req.maxPrice) / 2).round();
  }

  @override
  Widget build(BuildContext context) {
    final req = widget.request;
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              size: 18, color: _black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Set Your Price',
          style: TextStyle(
              fontSize: 17, fontWeight: FontWeight.w700, color: _black),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _clientHeader(req),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
              child: Column(
                children: [
                  _mapSection(),
                  const SizedBox(height: 14),
                  _routeSection(),
                  const SizedBox(height: 14),
                  _distanceRow(req),
                  const SizedBox(height: 14),
                  _priceRangeSection(req),
                  const SizedBox(height: 14),
                  _offerCard(req),
                  const SizedBox(height: 24),
                  _buttons(),
                  const SizedBox(height: 28),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Client header ──────────────────────────────────────────────────────────

  Widget _clientHeader(RequestModel req) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: const Color(0xFFE5E7EB),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(Icons.person_rounded,
                color: Color(0xFF9CA3AF), size: 30),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                req.clientName,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: _black,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.star_rounded, color: _mustard, size: 16),
                  const SizedBox(width: 3),
                  Text(
                    '${req.rating}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: _black,
                    ),
                  ),
                ],
              ),
            ],
          ),
          ],
        ),
      ),
    );
  }

  // ── Map ────────────────────────────────────────────────────────────────────

  Widget _mapSection() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: const MapPreview(height: 190, borderRadius: 16),
    );
  }

  // ── Route section ──────────────────────────────────────────────────────────

  Widget _routeSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Text('Start',
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: _black)),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          color: _mustard,
                          shape: BoxShape.circle,
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 2,
                          color: _mustard,
                        ),
                      ),
                      Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          color: _mustard,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Text('Destination',
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: _black)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _startLocation,
                style: const TextStyle(fontSize: 13, color: _textGrey),
              ),
              Text(
                _endLocation,
                style: const TextStyle(fontSize: 13, color: _textGrey),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── Distance + ETA ─────────────────────────────────────────────────────────

  Widget _distanceRow(RequestModel req) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: const BoxDecoration(
              color: _mustard,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            'Distance: ${req.distanceKm} km',
            style: const TextStyle(
                fontSize: 14, fontWeight: FontWeight.w600, color: _black),
          ),
          const Spacer(),
          const Icon(Icons.access_time_rounded, size: 16, color: _textGrey),
          const SizedBox(width: 6),
          Text(
            '${req.driveMinutes} min',
            style: const TextStyle(
                fontSize: 14, fontWeight: FontWeight.w600, color: _black),
          ),
        ],
      ),
    );
  }

  // ── Price range ────────────────────────────────────────────────────────────

  Widget _priceRangeSection(RequestModel req) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'System price range',
            style: TextStyle(fontSize: 12, color: _textGrey),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Text(
                '${req.minPrice} DA',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: _black,
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Icon(Icons.arrow_forward_rounded,
                    color: _mustard, size: 20),
              ),
              Text(
                '${req.maxPrice} DA',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: _black,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── Offer card ─────────────────────────────────────────────────────────────

  Widget _offerCard(RequestModel req) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                'YOUR OFFER',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: _textGrey,
                  letterSpacing: 0.5,
                ),
              ),
              const Spacer(),
              Text(
                '$_offerPrice',
                style: const TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.w900,
                  color: _black,
                  height: 1,
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(bottom: 6, left: 4),
                child: Text(
                  'DA',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: _textGrey,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: _mustard,
              inactiveTrackColor: const Color(0xFFE5E7EB),
              thumbColor: Colors.white,
              thumbShape: const RoundSliderThumbShape(
                  enabledThumbRadius: 13, elevation: 4),
              overlayColor: _mustard.withValues(alpha: 0.12),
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
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${req.minPrice} DA',
                    style:
                        const TextStyle(fontSize: 12, color: _textGrey)),
                Text('${req.maxPrice} DA',
                    style:
                        const TextStyle(fontSize: 12, color: _textGrey)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Buttons ────────────────────────────────────────────────────────────────

  Widget _buttons() {
    return Row(
      children: [
        Expanded(
          flex: 5,
          child: SizedBox(
            height: 54,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: _mustard,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28)),
                elevation: 0,
                shadowColor: Colors.transparent,
              ),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => WaitingScreen(
                    request: widget.request,
                    offerPrice: _offerPrice,
                  ),
                ),
              ),
              child: Text(
                'Send Offer · $_offerPrice DA',
                style: const TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 3,
          child: SizedBox(
            height: 54,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFFEF4444),
                side: const BorderSide(color: Color(0xFFEF4444), width: 1.5),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28)),
              ),
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Cancel',
                style: TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
