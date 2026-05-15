import 'package:flutter/material.dart';

class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({super.key});

  @override
  State<TransactionHistoryScreen> createState() =>
      _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  static const _mustard = Color(0xFFF6B01E);
  static const _black = Color(0xFF111111);
  static const _textGrey = Color(0xFF6B7280);

  int _tab = 0;

  static const _groups = [
    _Group('TODAY', [
      _Tx('Flat tire — S. Mansour', '14:32', '+2,000 DA', true),
      _Tx('Battery jump — A. Rouibah', '11:08', '+1,200 DA', true),
    ]),
    _Group('YESTERDAY', [
      _Tx('Tow — J. Doe', '18:44', '+2,500 DA', true),
    ]),
    _Group('MAY 12', [
      _Tx('Tow — K. Bekkar', '16:21', '+2,200 DA', true),
      _Tx('Fuel delivery — L. Ait', '13:05', '+900 DA', true),
    ]),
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
        title: const Text('Transactions',
            style: TextStyle(
                fontSize: 17, fontWeight: FontWeight.w700, color: _black)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 8),
          _tabBar(),
          const SizedBox(height: 8),
          Expanded(child: _list()),
        ],
      ),
    );
  }

  Widget _tabBar() {
    const tabs = ['All', 'Income', 'Withdrawals'];
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: List.generate(tabs.length, (i) {
          final selected = _tab == i;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _tab = i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 9),
                decoration: BoxDecoration(
                  color: selected ? _mustard : Colors.transparent,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Text(
                  tabs[i],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: selected ? Colors.white : _textGrey,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _list() {
    if (_tab == 2) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.payments_outlined, size: 40, color: Color(0xFFD1D5DB)),
            SizedBox(height: 12),
            Text('No withdrawals yet',
                style: TextStyle(fontSize: 15, color: _textGrey)),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: _groups.length,
      itemBuilder: (context, gi) {
        final group = _groups[gi];
        final txs = _tab == 1
            ? group.txs.where((t) => t.isIncome).toList()
            : group.txs;
        if (txs.isEmpty) return const SizedBox.shrink();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(
                group.label,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.6,
                  color: _textGrey,
                ),
              ),
            ),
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
              child: Column(
                children: List.generate(txs.length, (ti) {
                  final tx = txs[ti];
                  return Column(
                    children: [
                      _txRow(tx),
                      if (ti < txs.length - 1)
                        const Divider(
                            height: 1,
                            thickness: 1,
                            indent: 56,
                            color: Color(0xFFF3F4F6)),
                    ],
                  );
                }),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _txRow(_Tx tx) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: tx.isIncome
                  ? const Color(0xFFECFDF5)
                  : const Color(0xFFFEF2F2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              tx.isIncome
                  ? Icons.arrow_downward_rounded
                  : Icons.arrow_upward_rounded,
              color: tx.isIncome
                  ? const Color(0xFF10B981)
                  : const Color(0xFFEF4444),
              size: 16,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(tx.label,
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: _black)),
                Text(tx.time,
                    style: const TextStyle(
                        fontSize: 11, color: _textGrey)),
              ],
            ),
          ),
          Text(
            tx.amount,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: tx.isIncome
                  ? const Color(0xFF10B981)
                  : const Color(0xFFEF4444),
            ),
          ),
        ],
      ),
    );
  }
}

class _Group {
  final String label;
  final List<_Tx> txs;
  const _Group(this.label, this.txs);
}

class _Tx {
  final String label;
  final String time;
  final String amount;
  final bool isIncome;
  const _Tx(this.label, this.time, this.amount, this.isIncome);
}
