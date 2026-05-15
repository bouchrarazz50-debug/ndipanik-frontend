import 'package:flutter/material.dart';
import 'request_model.dart';

class RatingScreen extends StatefulWidget {
  final RequestModel request;
  final int offerPrice;

  const RatingScreen({
    super.key,
    required this.request,
    required this.offerPrice,
  });

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  static const _mustard = Color(0xFFF6B01E);
  static const _black = Color(0xFF111111);
  static const _textGrey = Color(0xFF6B7280);

  int _stars = 0;
  final _reviewController = TextEditingController();
  final Set<String> _selectedChips = {};
  bool _submitted = false;

  static const _chips = [
    'Friendly',
    'On time',
    'Easy to find',
    'Paid promptly',
  ];

  static const _ratingLabels = [
    '',
    'Poor',
    'Fair',
    'Good',
    'Great',
    'Excellent',
  ];

  @override
  void dispose() {
    _reviewController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_stars == 0) return;
    setState(() => _submitted = true);
    Future.delayed(const Duration(milliseconds: 1800), () {
      if (mounted) {
        Navigator.popUntil(context, (route) => route.isFirst);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
        title: const Text(
          'Rate your client',
          style: TextStyle(
              fontSize: 17, fontWeight: FontWeight.w700, color: _black),
        ),
        centerTitle: true,
      ),
      body: _submitted ? _successState() : _ratingForm(),
    );
  }

  Widget _successState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: _mustard,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: _mustard.withValues(alpha: 0.35),
                  blurRadius: 24,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: const Icon(Icons.check_rounded,
                color: Colors.white, size: 40),
          ),
          const SizedBox(height: 24),
          const Text(
            'Thank you!',
            style: TextStyle(
                fontSize: 24, fontWeight: FontWeight.w800, color: _black),
          ),
          const SizedBox(height: 8),
          const Text(
            'Your review has been submitted.',
            style: TextStyle(fontSize: 14, color: _textGrey),
          ),
        ],
      ),
    );
  }

  Widget _ratingForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // Completed label
          const Text(
            'SERVICE COMPLETED',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 2,
              color: _textGrey,
            ),
          ),
          const SizedBox(height: 24),

          // Client avatar + info card
          Container(
            padding: const EdgeInsets.all(20),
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
            child: Column(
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
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    widget.request.clientInitials,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  widget.request.clientName,
                  style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: _black),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.request.serviceType,
                  style:
                      const TextStyle(fontSize: 13, color: _textGrey),
                ),
                const SizedBox(height: 4),
                Text(
                  '${widget.offerPrice} DA',
                  style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: _mustard),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Star rating card
          Container(
            padding: const EdgeInsets.all(20),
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
            child: Column(
              children: [
                const Text(
                  'How was your experience?',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: _black),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (i) {
                    final filled = i < _stars;
                    return GestureDetector(
                      onTap: () => setState(() => _stars = i + 1),
                      child: Padding(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 6),
                        child: Icon(
                          filled ? Icons.star_rounded : Icons.star_outline_rounded,
                          color: filled ? _mustard : const Color(0xFFD1D5DB),
                          size: 40,
                        ),
                      ),
                    );
                  }),
                ),
                if (_stars > 0) ...[
                  const SizedBox(height: 10),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: Text(
                      _ratingLabels[_stars],
                      key: ValueKey(_stars),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: _mustard,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Quick chips
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _chips.map((chip) {
              final selected = _selectedChips.contains(chip);
              return GestureDetector(
                onTap: () => setState(() {
                  if (selected) {
                    _selectedChips.remove(chip);
                  } else {
                    _selectedChips.add(chip);
                  }
                }),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 9),
                  decoration: BoxDecoration(
                    color: selected ? _mustard : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: selected ? _mustard : const Color(0xFFE5E7EB),
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    chip,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: selected ? Colors.white : _textGrey,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 16),

          // Optional review field
          Container(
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
            child: TextField(
              controller: _reviewController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Add a note (optional)…',
                hintStyle: TextStyle(fontSize: 14, color: _textGrey),
                contentPadding: EdgeInsets.all(16),
                border: InputBorder.none,
              ),
            ),
          ),

          const SizedBox(height: 28),

          // Submit button
          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: _stars > 0 ? _mustard : const Color(0xFFD1D5DB),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28)),
                elevation: 0,
              ),
              onPressed: _stars > 0 ? _submit : null,
              child: const Text(
                'Submit Review',
                style:
                    TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
            ),
          ),
          const SizedBox(height: 28),
        ],
      ),
    );
  }
}
