import 'dart:async';
import 'package:flutter/material.dart';
import 'navigation_screen.dart';
import 'request_model.dart';

class WaitingScreen extends StatefulWidget {
  final RequestModel request;
  final int offerPrice;

  const WaitingScreen({
    super.key,
    required this.request,
    required this.offerPrice,
  });

  @override
  State<WaitingScreen> createState() => _WaitingScreenState();
}

class _WaitingScreenState extends State<WaitingScreen>
    with TickerProviderStateMixin {
  static const _mustard = Color(0xFFF6B01E);
  static const _black = Color(0xFF111111);
  static const _textGrey = Color(0xFF6B7280);
  static const _expirySeconds = 60;

  int _remaining = _expirySeconds;
  Timer? _timer;
  bool _expired = false;
  bool _dialogShown = false;

  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_remaining > 1) {
        setState(() => _remaining--);
      } else {
        _timer?.cancel();
        if (mounted && !_dialogShown) {
          setState(() {
            _remaining = 0;
            _expired = true;
          });
          _showExpiredModal();
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  String get _formattedTime {
    final m = _remaining ~/ 60;
    final s = (_remaining % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  void _showAcceptedModal() {
    if (_dialogShown) return;
    _dialogShown = true;
    _timer?.cancel();
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withValues(alpha: 0.55),
      builder: (_) => _ResponseModal(
        icon: Icons.check_rounded,
        iconColor: const Color(0xFF10B981),
        title: 'Offer accepted!',
        body: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: const TextStyle(fontSize: 14, color: _textGrey, height: 1.5),
            children: [
              TextSpan(
                text: widget.request.clientName,
                style: const TextStyle(fontWeight: FontWeight.w700, color: _black),
              ),
              const TextSpan(text: ' accepted your offer of '),
              TextSpan(
                text: '${widget.offerPrice} DA',
                style: const TextStyle(fontWeight: FontWeight.w700, color: _black),
              ),
            ],
          ),
        ),
        stats: [
          _StatItem('DISTANCE', '${widget.request.distanceKm} km'),
          _StatItem('ETA', '${widget.request.driveMinutes} min'),
          _StatItem('PRICE', '${widget.offerPrice} DA'),
        ],
        primaryLabel: 'Start Navigation',
        onPrimary: () {
          Navigator.pop(context); // dismiss dialog
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => NavigationScreen(
                request: widget.request,
                offerPrice: widget.offerPrice,
              ),
            ),
          );
        },
      ),
    );
  }

  void _showDeclinedModal() {
    if (_dialogShown) return;
    _dialogShown = true;
    _timer?.cancel();
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withValues(alpha: 0.55),
      builder: (_) => _ResponseModal(
        icon: Icons.close_rounded,
        iconColor: const Color(0xFFEF4444),
        title: 'Offer declined',
        body: Text(
          'Client declined your offer.',
          style: const TextStyle(fontSize: 14, color: _textGrey, height: 1.5),
          textAlign: TextAlign.center,
        ),
        primaryLabel: 'Back to Requests',
        onPrimary: () {
          Navigator.pop(context); // dismiss dialog
          Navigator.pop(context); // pop waiting screen
        },
      ),
    );
  }

  void _showExpiredModal() {
    if (_dialogShown) return;
    _dialogShown = true;
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withValues(alpha: 0.55),
      builder: (_) => _ResponseModal(
        icon: Icons.timer_off_outlined,
        iconColor: _textGrey,
        title: 'Offer expired',
        body: Text(
          'Client did not respond in time.',
          style: const TextStyle(fontSize: 14, color: _textGrey, height: 1.5),
          textAlign: TextAlign.center,
        ),
        primaryLabel: 'Back to Requests',
        onPrimary: () {
          Navigator.pop(context); // dismiss dialog
          Navigator.pop(context); // pop waiting screen
        },
      ),
    );
  }

  void _cancelOffer() {
    if (_dialogShown) return;
    _dialogShown = true;
    _timer?.cancel();
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withValues(alpha: 0.55),
      builder: (_) => _ResponseModal(
        icon: Icons.cancel_outlined,
        iconColor: _textGrey,
        title: 'Offer cancelled',
        body: Text(
          'You cancelled this offer.',
          style: const TextStyle(fontSize: 14, color: _textGrey, height: 1.5),
          textAlign: TextAlign.center,
        ),
        primaryLabel: 'Back to Requests',
        onPrimary: () {
          Navigator.pop(context); // dismiss dialog
          Navigator.pop(context); // pop waiting screen
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              'OFFER SENT',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 2,
                color: _textGrey,
              ),
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimatedBuilder(
                    animation: _pulseController,
                    builder: (_, child) {
                      final glowAlpha = 0.25 + _pulseController.value * 0.20;
                      return Container(
                        width: 112,
                        height: 112,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _expired ? _textGrey : _mustard,
                          boxShadow: [
                            BoxShadow(
                              color: (_expired ? _textGrey : _mustard)
                                  .withValues(alpha: glowAlpha),
                              blurRadius: 48,
                              spreadRadius: 12,
                            ),
                          ],
                        ),
                        child: Icon(
                          _expired
                              ? Icons.timer_off_outlined
                              : Icons.access_time_rounded,
                          color: Colors.white,
                          size: 52,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 32),
                  Text(
                    _expired
                        ? 'Offer expired'
                        : 'Waiting for client response',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: _black,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  if (!_expired) ...[
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: const TextStyle(
                            fontSize: 14, color: _textGrey, height: 1.5),
                        children: [
                          const TextSpan(text: 'We sent your offer of '),
                          TextSpan(
                            text: '${widget.offerPrice} DA',
                            style: const TextStyle(
                                fontWeight: FontWeight.w700, color: _black),
                          ),
                          const TextSpan(text: ' to '),
                          TextSpan(
                            text: widget.request.clientName,
                            style: const TextStyle(
                                fontWeight: FontWeight.w700, color: _black),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 22, vertical: 13),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(50),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.07),
                            blurRadius: 16,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              value: _remaining / _expirySeconds,
                              strokeWidth: 2.5,
                              color: _mustard,
                              backgroundColor: Colors.grey.shade200,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            _formattedTime,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: _black,
                              fontFeatures: [FontFeature.tabularFigures()],
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            'EXPIRES',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 1.2,
                              color: _textGrey,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 32),
                    _demoSection(),
                  ] else ...[
                    const Text(
                      'Client did not respond in time.',
                      style: TextStyle(fontSize: 14, color: _textGrey),
                    ),
                  ],
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: _textGrey,
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: Color(0xFFE5E7EB)),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(26)),
                  ),
                  onPressed: _cancelOffer,
                  child: const Text(
                    'Cancel offer',
                    style:
                        TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _demoSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 32),
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFE5E7EB),
          width: 1,
          style: BorderStyle.solid,
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.science_outlined,
                  size: 11, color: Color(0xFFD1D5DB)),
              const SizedBox(width: 4),
              const Text(
                'DEMO CONTROLS · Simulates client response',
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.8,
                  color: Color(0xFFD1D5DB),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _demoBtn(
                  'Simulate Accepted', const Color(0xFF10B981), _showAcceptedModal),
              const SizedBox(width: 8),
              _demoBtn(
                  'Simulate Declined', const Color(0xFFEF4444), _showDeclinedModal),
            ],
          ),
        ],
      ),
    );
  }

  Widget _demoBtn(String label, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.30), width: 1),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: color.withValues(alpha: 0.55),
          ),
        ),
      ),
    );
  }
}

// ── Shared response modal ──────────────────────────────────────────────────────

class _StatItem {
  final String label;
  final String value;
  const _StatItem(this.label, this.value);
}

class _ResponseModal extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final Widget body;
  final List<_StatItem>? stats;
  final String primaryLabel;
  final VoidCallback onPrimary;

  const _ResponseModal({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.body,
    this.stats,
    required this.primaryLabel,
    required this.onPrimary,
  });

  static const _mustard = Color(0xFFF6B01E);
  static const _black = Color(0xFF111111);
  static const _textGrey = Color(0xFF6B7280);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 28),
      child: Container(
        padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 30,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: iconColor,
                boxShadow: [
                  BoxShadow(
                    color: iconColor.withValues(alpha: 0.30),
                    blurRadius: 20,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Icon(icon, color: Colors.white, size: 36),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: _black,
              ),
            ),
            const SizedBox(height: 8),
            body,
            if (stats != null) ...[
              const SizedBox(height: 24),
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF9FAFB),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    for (int i = 0; i < stats!.length; i++) ...[
                      if (i > 0)
                        Container(
                            width: 1,
                            height: 30,
                            color: const Color(0xFFE5E7EB)),
                      _statWidget(stats![i]),
                    ],
                  ],
                ),
              ),
            ],
            const SizedBox(height: 24),
            SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _mustard,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25)),
                    elevation: 0,
                  ),
                  onPressed: onPrimary,
                  child: Text(primaryLabel,
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w700)),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _statWidget(_StatItem item) {
    return Column(
      children: [
        Text(item.label,
            style: const TextStyle(
                fontSize: 10,
                color: _textGrey,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.5)),
        const SizedBox(height: 4),
        Text(item.value,
            style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: _black)),
      ],
    );
  }
}
