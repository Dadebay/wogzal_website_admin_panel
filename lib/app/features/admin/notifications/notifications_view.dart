import 'package:flutter/material.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  static const _notifications = [
    _NotifData('T-003 seferi teknik arıza nedeniyle iptal edildi', 'Sefer ýatyryldy', 'critical', '07.05.2026 09:14'),
    _NotifData('T-007 Mary istasyonunda 14 dk gecikmeli', 'Sefer gijikmesi', 'warning', '07.05.2026 10:32'),
    _NotifData('Türkmenabat kassa 3 bağlantısı kesildi', 'Kassa ýalňyşlygy', 'info', '07.05.2026 11:05'),
    _NotifData('Gece yedeklemesi başarıyla tamamlandı', 'Ulgam habary', 'success', '07.05.2026 03:00'),
    _NotifData('1247 bilet satışı günlük rekoru kırdı', 'Üstünlik', 'success', '06.05.2026 23:59'),
    _NotifData('Täze ulanyjy hasaby döredildi: USR-007', 'Ulanyjy', 'info', '06.05.2026 16:22'),
    _NotifData('T-019 seferine bagaj agramı ýetdi', 'Bagaj duýduryşy', 'warning', '06.05.2026 13:45'),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Filter row
          Row(
            children: [
              for (final f in ['Hemmesi', 'Kritik', 'Duýduryş', 'Üstünlik'])
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: _FilterBtn(label: f, selected: f == 'Hemmesi'),
                ),
              const Spacer(),
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.done_all_rounded, size: 16),
                label: const Text('Hemmesini okat', style: TextStyle(fontFamily: 'Gilroy')),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Expanded(
            child: ListView.separated(
              itemCount: _notifications.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (ctx, i) => _NotifCard(notif: _notifications[i], isUnread: i < 3),
            ),
          ),
        ],
      ),
    );
  }
}

class _NotifData {
  const _NotifData(this.message, this.title, this.level, this.time);
  final String message, title, level, time;
}

class _NotifCard extends StatelessWidget {
  const _NotifCard({required this.notif, required this.isUnread});
  final _NotifData notif;
  final bool isUnread;

  Color get _color {
    switch (notif.level) {
      case 'critical':
        return Colors.red;
      case 'warning':
        return const Color(0xffffc107);
      case 'info':
        return const Color(0xff187bff);
      case 'success':
        return const Color(0xff3ead2c);
      default:
        return Colors.grey;
    }
  }

  IconData get _icon {
    switch (notif.level) {
      case 'critical':
        return Icons.cancel_rounded;
      case 'warning':
        return Icons.warning_amber_rounded;
      case 'info':
        return Icons.info_outline_rounded;
      case 'success':
        return Icons.check_circle_outline_rounded;
      default:
        return Icons.notifications_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isUnread ? _color.withOpacity(0.04) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isUnread ? _color.withOpacity(0.25) : const Color(0xffe8ecf4),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: _color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(_icon, color: _color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      notif.title,
                      style: TextStyle(
                        fontFamily: 'Gilroy',
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: _color,
                      ),
                    ),
                    if (isUnread) ...[
                      const SizedBox(width: 8),
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(color: _color, shape: BoxShape.circle),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  notif.message,
                  style: const TextStyle(
                    fontFamily: 'Gilroy',
                    fontSize: 13,
                    color: Color(0xff555f7e),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            notif.time,
            style: const TextStyle(
              fontFamily: 'Gilroy',
              fontSize: 11,
              color: Color(0xff8892b0),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterBtn extends StatelessWidget {
  const _FilterBtn({required this.label, this.selected = false});
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: selected ? const Color(0xff1946bb) : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: selected ? Colors.transparent : const Color(0xffe8ecf4)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: 'Gilroy',
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: selected ? Colors.white : const Color(0xff8892b0),
        ),
      ),
    );
  }
}
