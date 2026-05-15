import 'package:flutter/material.dart';

class HelpCenterPage extends StatefulWidget {
  const HelpCenterPage({super.key});

  @override
  State<HelpCenterPage> createState() => _HelpCenterPageState();
}

class _HelpCenterPageState extends State<HelpCenterPage> {
  static const _mustard = Color(0xFFF6B01E);
  static const _black = Color(0xFF111111);
  static const _textGrey = Color(0xFF6B7280);

  int? _expanded;

  static const _faqs = [
    _Faq(
      'How are jobs assigned to me?',
      'When a client nearby requests assistance, you receive a notification. You can review the details and send a price offer. The client picks the best one.',
    ),
    _Faq('When am I paid?',
        'Payment is collected in cash directly from the client at the end of the job.'),
    _Faq('What if a client refuses to pay?',
        'Contact our support team immediately. We have dispute resolution procedures to protect providers.'),
    _Faq('Can I work part-time?',
        'Yes, you can set your working hours in the Service area settings and go online only when you want to accept jobs.'),
    _Faq('How do I update my documents?',
        'Go to Profile → Documents and upload the updated files. Our team will verify them within 24 hours.'),
  ];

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
        title: const Text('Help center',
            style: TextStyle(
                fontSize: 17, fontWeight: FontWeight.w700, color: _black)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          // Search bar
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2)),
              ],
            ),
            child: Row(
              children: const [
                Icon(Icons.search_rounded, color: _textGrey, size: 20),
                SizedBox(width: 10),
                Text('Search help articles...',
                    style: TextStyle(fontSize: 14, color: _textGrey)),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Quick actions
          Row(
            children: [
              _quickAction(Icons.chat_bubble_outline_rounded, 'Live chat'),
              const SizedBox(width: 10),
              _quickAction(Icons.phone_outlined, 'Call us'),
              const SizedBox(width: 10),
              _quickAction(Icons.email_outlined, 'Email'),
            ],
          ),

          const SizedBox(height: 24),

          const Padding(
            padding: EdgeInsets.only(bottom: 10),
            child: Text('FREQUENTLY ASKED',
                style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.8,
                    color: _textGrey)),
          ),

          // FAQ accordion
          Container(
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
            child: Column(
              children: List.generate(_faqs.length, (i) {
                final isOpen = _expanded == i;
                final isLast = i == _faqs.length - 1;
                return Column(
                  children: [
                    InkWell(
                      onTap: () =>
                          setState(() => _expanded = isOpen ? null : i),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(i == 0 ? 14 : 0),
                        topRight: Radius.circular(i == 0 ? 14 : 0),
                        bottomLeft:
                            Radius.circular(isLast && !isOpen ? 14 : 0),
                        bottomRight:
                            Radius.circular(isLast && !isOpen ? 14 : 0),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 15),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(_faqs[i].question,
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: isOpen ? _mustard : _black)),
                            ),
                            Icon(
                              isOpen
                                  ? Icons.keyboard_arrow_up_rounded
                                  : Icons.keyboard_arrow_down_rounded,
                              color: isOpen ? _mustard : _textGrey,
                              size: 22,
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (isOpen)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                        child: Text(_faqs[i].answer,
                            style: const TextStyle(
                                fontSize: 13,
                                color: _textGrey,
                                height: 1.6)),
                      ),
                    if (!isLast)
                      const Divider(
                          height: 1,
                          thickness: 1,
                          color: Color(0xFFF3F4F6)),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _quickAction(IconData icon, String label) {
    return Expanded(
      child: GestureDetector(
        onTap: () {},
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: const Color(0xFFFEF9EC),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Icon(icon, color: _mustard, size: 22),
              const SizedBox(height: 6),
              Text(label,
                  style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: _black)),
            ],
          ),
        ),
      ),
    );
  }
}

class _Faq {
  final String question;
  final String answer;
  const _Faq(this.question, this.answer);
}
