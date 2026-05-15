import 'dart:async';
import 'package:flutter/material.dart';
import '../profile/profile_screen.dart';
import '../requests/request_model.dart';
import '../requests/requests_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  bool _isOnline = true;
  int _currentIndex = 0;
  bool _bannerVisible = false;
  Timer? _bannerTimer;
  late final AnimationController _bannerController;
  late final Animation<Offset> _bannerSlide;

  static const _mockRequest = RequestModel(
    id: 'demo',
    serviceType: 'Tow Request',
    clientName: 'John Doe',
    clientInitials: 'JD',
    distanceKm: 1.4,
    driveMinutes: 5,
    minPrice: 1500,
    maxPrice: 2500,
    rating: 4.8,
    timeAgo: '2 mins ago',
  );

  static const _mustard = Color(0xFFF6B01E);
  static const _lightGrey = Color(0xFFF3F4F6);
  static const _textGrey = Color(0xFF6B7280);
  static const _black = Color(0xFF111111);

  @override
  void initState() {
    super.initState();
    _bannerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 380),
    );
    _bannerSlide = Tween<Offset>(
      begin: const Offset(0, -1.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _bannerController,
      curve: Curves.easeOutCubic,
    ));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) _showBanner();
      });
    });
  }

  void _showBanner() {
    setState(() => _bannerVisible = true);
    _bannerController.forward();
    _bannerTimer = Timer(const Duration(seconds: 6), _dismissBanner);
  }

  void _dismissBanner() {
    _bannerTimer?.cancel();
    _bannerController.reverse().then((_) {
      if (mounted) setState(() => _bannerVisible = false);
    });
  }

  @override
  void dispose() {
    _bannerTimer?.cancel();
    _bannerController.dispose();
    super.dispose();
  }

  // ─── ROOT ────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 18),
                  _header(),
                  const SizedBox(height: 20),
                  _statusCard(),
                  const SizedBox(height: 24),
                  _statsSection(),
                  const SizedBox(height: 24),
                  _activitySection(),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
          if (_bannerVisible)
            Positioned(
              top: MediaQuery.of(context).padding.top + 10,
              left: 16,
              right: 16,
              child: SlideTransition(
                position: _bannerSlide,
                child: _notificationBanner(),
              ),
            ),
        ],
      ),
      bottomNavigationBar: _bottomNav(),
    );
  }

  // ─── NOTIFICATION BANNER ─────────────────────────────────────────────────

  Widget _notificationBanner() {
    return Material(
      color: Colors.transparent,
      child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFF1A1208),
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.35),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              // Bell icon — easy to swap with a custom asset later
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: _mustard.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.notifications_outlined,
                  color: _mustard,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'New request received',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${_mockRequest.serviceType} · ${_mockRequest.distanceKm} km away',
                      style: const TextStyle(
                        color: Color(0xFF9CA3AF),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              // View button → opens SetPriceScreen directly
              GestureDetector(
                onTap: () {
                  _dismissBanner();
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const RequestsScreen(),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: _mustard,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: _mustard.withValues(alpha: 0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Text(
                    'View',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Dismiss X
              GestureDetector(
                onTap: _dismissBanner,
                child: const Icon(
                  Icons.close_rounded,
                  color: Color(0xFF9CA3AF),
                  size: 18,
                ),
              ),
            ],
          ),
        ),
      );

  }

  // ─── HEADER ──────────────────────────────────────────────────────────────

  Widget _header() {
    return Row(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFFE5E7EB),
            border: Border.all(color: _mustard, width: 2),
          ),
          child: const Icon(Icons.person, color: Color(0xFF9CA3AF), size: 28),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Mohamed Chaalal',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: _black,
                ),
              ),
              const SizedBox(height: 3),
              Row(
                children: const [
                  Icon(Icons.location_on, size: 13, color: _textGrey),
                  SizedBox(width: 2),
                  Text(
                    'Location location location',
                    style: TextStyle(fontSize: 12, color: _textGrey),
                  ),
                ],
              ),
            ],
          ),
        ),
        Stack(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: const BoxDecoration(
                color: _mustard,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.notifications_outlined,
                color: Colors.white,
                size: 22,
              ),
            ),
            Positioned(
              right: 8,
              top: 8,
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ─── STATUS CARD ─────────────────────────────────────────────────────────

  Widget _statusCard() {
    final cardColor = _isOnline ? _mustard : Colors.black;
    final shadowColor = _isOnline
        ? _mustard.withValues(alpha: 0.35)
        : Colors.black.withValues(alpha: 0.35);
    final titleColor = _isOnline ? Colors.black : _mustard;
    final subtitleColor = _isOnline
        ? Colors.black87
        : _mustard.withValues(alpha: 0.8);
    final toggleTrackColor = _isOnline
        ? Colors.black.withValues(alpha: 0.18)
        : _mustard.withValues(alpha: 0.25);
    final toggleThumbColor = _isOnline ? Colors.black : _mustard;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: shadowColor,
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _isOnline ? 'You are online' : 'You are offline',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: titleColor,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  _isOnline
                      ? 'Ready to accept requests'
                      : 'You are not accepting requests',
                  style: TextStyle(
                    fontSize: 13,
                    color: subtitleColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => setState(() => _isOnline = !_isOnline),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              width: 66,
              height: 38,
              decoration: BoxDecoration(
                color: toggleTrackColor,
                borderRadius: BorderRadius.circular(19),
              ),
              child: AnimatedAlign(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeInOut,
                alignment:
                    _isOnline ? Alignment.centerRight : Alignment.centerLeft,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 32,
                  height: 32,
                  margin: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: toggleThumbColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── STATS ───────────────────────────────────────────────────────────────

  Widget _statsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Today's stats",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: _black,
          ),
        ),
        const SizedBox(height: 14),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.75,
          children: [
            _statCard(
              imagePath: 'assets/icons/ic_earnings.png',
              value: '00 Da',
              label: "Today's earnings",
            ),
            _statCard(
              imagePath: 'assets/icons/ic_jobs.png',
              value: '6',
              label: 'Jobs completed',
            ),
            _statCard(
              imagePath: 'assets/icons/ic_rating.png',
              value: '4.8',
              label: 'Rating',
            ),
            _statCard(
              imagePath: 'assets/icons/ic_clock.png',
              value: '8.5h',
              label: 'Online time',
            ),
          ],
        ),
      ],
    );
  }

  Widget _statCard({
    required String imagePath,
    required String value,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: _lightGrey,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(imagePath, width: 36, height: 36),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  value,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: _black,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: _textGrey,
              fontWeight: FontWeight.w500,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // ─── ACTIVITY ────────────────────────────────────────────────────────────

  Widget _activitySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              'Recently activity',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: _black,
              ),
            ),
            Text(
              'View all',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: _mustard,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        _activityItem(
          imagePath: 'assets/icons/ic_svc_battery.png',
          title: 'Battery jump start',
          time: '1 hour ago',
          price: '1,200 DA',
        ),
        const SizedBox(height: 12),
        _activityItem(
          imagePath: 'assets/icons/ic_svc_battery.png',
          title: 'Flat tire replacement',
          time: '2 hour ago',
          price: '2,000 DA',
        ),
      ],
    );
  }

  Widget _activityItem({
    required String imagePath,
    required String title,
    required String time,
    required String price,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _lightGrey,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 46,
            height: 46,
            child: Image.asset(
              imagePath,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.build_outlined, color: Color(0xFFF6B01E), size: 32),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: _black,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  time,
                  style: const TextStyle(fontSize: 12, color: _textGrey),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: const [
                  Icon(Icons.check, size: 13, color: Color(0xFF10B981)),
                  SizedBox(width: 3),
                  Text(
                    'Completed',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF10B981),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: _mustard,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  price,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ─── BOTTOM NAV ──────────────────────────────────────────────────────────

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
        currentIndex: _currentIndex,
        onTap: (i) {
          if (i == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const RequestsScreen()),
            );
          } else if (i == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
            );
          } else {
            setState(() => _currentIndex = i);
          }
        },
        backgroundColor: Colors.white,
        selectedItemColor: _mustard,
        unselectedItemColor: _textGrey,
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 11,
        ),
        unselectedLabelStyle: const TextStyle(fontSize: 11),
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            label: 'Requests',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
