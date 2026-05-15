import 'dart:async';
import 'package:flutter/material.dart';
import '../profile/profile_screen.dart';
import '../state/provider_state.dart';
import 'request_model.dart';
import 'set_price_screen.dart';

class RequestsScreen extends StatefulWidget {
  const RequestsScreen({super.key});

  @override
  State<RequestsScreen> createState() => _RequestsScreenState();
}

class _RequestsScreenState extends State<RequestsScreen> {
  static const _mustard = Color(0xFFF6B01E);
  static const _black = Color(0xFF111111);
  static const _textGrey = Color(0xFF6B7280);

  int _tabIndex = 0;
  int _navIndex = 1;

  static const _allRequests = [
    RequestModel(
      id: '1',
      serviceType: 'Tow Truck',
      clientName: 'John Doe',
      clientInitials: 'JD',
      distanceKm: 1.4,
      driveMinutes: 5,
      minPrice: 1500,
      maxPrice: 2500,
      rating: 4.8,
      timeAgo: '2 mins ago',
    ),
    RequestModel(
      id: '2',
      serviceType: 'Battery & Tire',
      clientName: 'Amine Rouibah',
      clientInitials: 'AR',
      distanceKm: 2.1,
      driveMinutes: 8,
      minPrice: 800,
      maxPrice: 1400,
      rating: 4.5,
      timeAgo: '7 mins ago',
    ),
    RequestModel(
      id: '3',
      serviceType: 'Motorcycle',
      clientName: 'Sarah Mansour',
      clientInitials: 'SM',
      distanceKm: 0.8,
      driveMinutes: 3,
      minPrice: 1200,
      maxPrice: 2000,
      rating: 4.9,
      timeAgo: '12 mins ago',
    ),
  ];

  List<RequestModel> get _visibleRequests {
    if (ProviderState.selectedServices.isEmpty) return _allRequests;
    return _allRequests.where((r) {
      final id = ProviderState.idFor(r.serviceType);
      return ProviderState.selectedServices.contains(id);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final requests = _visibleRequests;
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: Column(
        children: [
          _topSection(context, requests.length),
          Expanded(child: _tabContent(requests)),
        ],
      ),
      bottomNavigationBar: _bottomNav(),
    );
  }

  // ── Top section ────────────────────────────────────────────────────────────

  Widget _topSection(BuildContext context, int count) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 16,
        left: 20,
        right: 20,
        bottom: 14,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Requests',
            style: TextStyle(
                fontSize: 24, fontWeight: FontWeight.w800, color: _black),
          ),
          const SizedBox(height: 2),
          Text(
            '$count active near you',
            style: const TextStyle(fontSize: 13, color: _textGrey),
          ),
          const SizedBox(height: 14),
          _tabBar(),
        ],
      ),
    );
  }

  Widget _tabBar() {
    const tabs = ['Active', 'Accepted', 'History'];
    return Row(
      children: List.generate(tabs.length, (i) {
        final selected = i == _tabIndex;
        return GestureDetector(
          onTap: () => setState(() => _tabIndex = i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.only(right: 8),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
            decoration: BoxDecoration(
              color: selected ? _mustard : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                  color: selected ? _mustard : Colors.grey.shade300),
            ),
            child: Text(
              tabs[i],
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: selected ? Colors.white : _textGrey,
              ),
            ),
          ),
        );
      }),
    );
  }

  // ── Tab content ────────────────────────────────────────────────────────────

  Widget _tabContent(List<RequestModel> requests) {
    if (_tabIndex != 0) {
      return Center(
        child: Text(
          _tabIndex == 1 ? 'No accepted requests yet' : 'No history yet',
          style: const TextStyle(color: _textGrey, fontSize: 15),
        ),
      );
    }
    if (requests.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: const Color(0xFFF3F4F6),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.inbox_outlined,
                  color: _textGrey, size: 30),
            ),
            const SizedBox(height: 14),
            const Text('No matching requests',
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: _black)),
            const SizedBox(height: 6),
            const Text('Requests matching your services\nwill appear here',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: _textGrey)),
          ],
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: requests.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, i) => _RequestCard(
        request: requests[i],
        onSetPrice: () => Navigator.push(
          context,
          MaterialPageRoute(
              builder: (_) => SetPriceScreen(request: requests[i])),
        ),
      ),
    );
  }

  // ── Bottom nav ─────────────────────────────────────────────────────────────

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
        currentIndex: _navIndex,
        onTap: (i) {
          if (i == 0) {
            Navigator.pop(context);
          } else if (i == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
            );
          } else {
            setState(() => _navIndex = i);
          }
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

// ── Request card ───────────────────────────────────────────────────────────

class _RequestCard extends StatefulWidget {
  final RequestModel request;
  final VoidCallback onSetPrice;

  const _RequestCard({required this.request, required this.onSetPrice});

  @override
  State<_RequestCard> createState() => _RequestCardState();
}

class _RequestCardState extends State<_RequestCard> {
  static const _mustard = Color(0xFFF6B01E);
  static const _black = Color(0xFF111111);
  static const _textGrey = Color(0xFF6B7280);
  static const _softRed = Color(0xFFEF4444);
  static const _softRedBg = Color(0xFFFEF2F2);

  static const _expirySeconds = 90;
  int _remaining = _expirySeconds;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_remaining > 0) {
        setState(() => _remaining--);
      } else {
        _timer?.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _formattedTime {
    final m = (_remaining ~/ 60).toString().padLeft(2, '0');
    final s = (_remaining % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final expired = _remaining == 0;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // ── Info row ────────────────────────────────────────────────────────
          Row(
            children: [
              // Service PNG icon
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(8),
                child: Image.asset(
                  ProviderState.iconFor(widget.request.serviceType),
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.directions_car_outlined,
                    color: _textGrey,
                    size: 22,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.request.serviceType,
                      style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: _black),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${widget.request.clientName} · ${widget.request.distanceKm} km · ${widget.request.driveMinutes} min',
                      style:
                          const TextStyle(fontSize: 12, color: _textGrey),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${widget.request.minPrice}–${widget.request.maxPrice}',
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: _black),
                  ),
                  const Text(
                    'DA RANGE',
                    style: TextStyle(
                        fontSize: 9,
                        color: _textGrey,
                        letterSpacing: 0.3),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.request.timeAgo,
                    style: const TextStyle(fontSize: 11, color: _textGrey),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 10),
          const Divider(height: 1, thickness: 1, color: Color(0xFFF3F4F6)),
          const SizedBox(height: 10),

          // ── Expiry row (soft red) ────────────────────────────────────────────
          Row(
            children: [
              Icon(
                Icons.timer_outlined,
                size: 14,
                color: _softRed,
              ),
              const SizedBox(width: 5),
              const Text(
                'EXPIRES IN',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: _softRed,
                  letterSpacing: 0.4,
                ),
              ),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: _softRedBg,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  expired ? 'Expired' : _formattedTime,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: _softRed,
                    fontFeatures: [FontFeature.tabularFigures()],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // ── Button ────────────────────────────────────────────────────────────
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    expired ? const Color(0xFFD1D5DB) : _mustard,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
              onPressed: expired ? null : widget.onSetPrice,
              child: Text(
                expired ? 'Request Expired' : 'Set My Price  →',
                style: const TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
