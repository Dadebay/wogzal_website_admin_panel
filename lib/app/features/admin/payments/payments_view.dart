import 'package:flutter/material.dart';
import 'package:sanly_sahypa/app/product/constants/color_constants.dart';

class PaymentsView extends StatelessWidget {
  const PaymentsView({super.key});

  static const _payments = [
    _PayData('PAY-9921', 'Merdan Durdyýew', 120, 'card', 'success', '07.05 09:14'),
    _PayData('PAY-9920', 'Aýna Meredowa', 85, 'cash', 'success', '07.05 08:55'),
    _PayData('PAY-9919', 'Serdar Berdiýew', 200, 'card', 'success', '07.05 08:30'),
    _PayData('PAY-9918', 'Gurban Söýünow', 180, 'card', 'failed', '07.05 07:12'),
    _PayData('PAY-9917', 'Leýli Annaýewa', 120, 'online', 'success', '06.05 22:40'),
    _PayData('PAY-9916', 'Döwlet Myradow', 200, 'online', 'refunded', '06.05 18:00'),
    _PayData('PAY-9915', 'Mähri Hojamyradowa', 240, 'card', 'success', '06.05 14:22'),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          // Payment method stats
          Row(
            children: const [
              _PayStat(label: 'Kartly töleg', value: '68%', icon: Icons.credit_card_rounded, color: Color(0xff1946bb)),
              SizedBox(width: 16),
              _PayStat(label: 'Onlaýn', value: '24%', icon: Icons.language_rounded, color: Color(0xff187bff)),
              SizedBox(width: 16),
              _PayStat(label: 'Nagt', value: '8%', icon: Icons.payments_rounded, color: Color(0xff3ead2c)),
            ],
          ),

          const SizedBox(height: 20),

          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: const Color(0xff1946bb).withOpacity(0.06), blurRadius: 16, offset: const Offset(0, 4)),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                    decoration: const BoxDecoration(
                      color: Color(0xfff0f4ff),
                      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                    ),
                    child: const Row(
                      children: [
                        _PH('Töleg ID', flex: 2),
                        _PH('Ýolagçy', flex: 3),
                        _PH('Möçber', flex: 2),
                        _PH('Usul', flex: 2),
                        _PH('Sene', flex: 2),
                        _PH('Ýagdaý', flex: 2),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView.separated(
                      itemCount: _payments.length,
                      separatorBuilder: (_, __) => const Divider(height: 1, color: Color(0xffe8ecf4)),
                      itemBuilder: (ctx, i) => _PaymentRow(pay: _payments[i]),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PayData {
  const _PayData(this.id, this.name, this.amount, this.method, this.status, this.date);
  final String id, name, method, status, date;
  final int amount;
}

class _PayStat extends StatelessWidget {
  const _PayStat({required this.label, required this.value, required this.icon, required this.color});
  final String label, value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: color.withOpacity(0.1), blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: TextStyle(fontFamily: 'Gilroy', fontSize: 24, fontWeight: FontWeight.w700, color: color)),
                Text(label, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 12, color: Color(0xff8892b0))),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PH extends StatelessWidget {
  const _PH(this.text, {required this.flex});
  final String text;
  final int flex;

  @override
  Widget build(BuildContext context) => Expanded(
        flex: flex,
        child: Text(text, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xff8892b0))),
      );
}

class _PaymentRow extends StatelessWidget {
  const _PaymentRow({required this.pay});
  final _PayData pay;

  Color get _color {
    switch (pay.status) {
      case 'success':
        return const Color(0xff3ead2c);
      case 'failed':
        return Colors.red;
      case 'refunded':
        return const Color(0xffffc107);
      default:
        return Colors.grey;
    }
  }

  String get _label {
    switch (pay.status) {
      case 'success':
        return 'Üstünlikli';
      case 'failed':
        return 'Ýalňyşlyk';
      case 'refunded':
        return 'Yzyna gaýt.';
      default:
        return '';
    }
  }

  IconData get _methodIcon {
    switch (pay.method) {
      case 'card':
        return Icons.credit_card_rounded;
      case 'online':
        return Icons.language_rounded;
      case 'cash':
        return Icons.payments_rounded;
      default:
        return Icons.payment_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          Expanded(flex: 2, child: Text(pay.id, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 13, fontWeight: FontWeight.w700, color: ColorConstants.kPrimaryColor))),
          Expanded(flex: 3, child: Text(pay.name, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xff0d1e5e)))),
          Expanded(flex: 2, child: Text('${pay.amount} TMT', style: const TextStyle(fontFamily: 'Gilroy', fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xff0d1e5e)))),
          Expanded(
            flex: 2,
            child: Row(
              children: [
                Icon(_methodIcon, size: 16, color: const Color(0xff8892b0)),
                const SizedBox(width: 6),
                Text(
                    pay.method == 'card'
                        ? 'Kart'
                        : pay.method == 'online'
                            ? 'Onlaýn'
                            : 'Nagt',
                    style: const TextStyle(fontFamily: 'Gilroy', fontSize: 13, color: Color(0xff555f7e))),
              ],
            ),
          ),
          Expanded(flex: 2, child: Text(pay.date, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 13, color: Color(0xff555f7e)))),
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: _color.withOpacity(0.12), borderRadius: BorderRadius.circular(8)),
              child: Text(_label, style: TextStyle(fontFamily: 'Gilroy', fontSize: 12, fontWeight: FontWeight.w700, color: _color), textAlign: TextAlign.center),
            ),
          ),
        ],
      ),
    );
  }
}
