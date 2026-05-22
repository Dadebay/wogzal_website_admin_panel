import 'package:flutter/material.dart';
import 'package:sanly_sahypa/app/product/constants/color_constants.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  bool _emailNotif = true;
  bool _smsNotif = false;
  bool _trainDelay = true;
  bool _systemAlerts = true;
  bool _darkMode = false;
  String _language = 'tk';

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left column
          Expanded(
            child: Column(
              children: [
                _SettingsSection(
                  title: 'Bildiriş Sazlamalary',
                  icon: Icons.notifications_rounded,
                  children: [
                    _SwitchRow(
                      label: 'E-poçta bildirişleri',
                      subtitle: 'Möhüm habarlar e-poçta bilen iberiler',
                      value: _emailNotif,
                      onChanged: (v) => setState(() => _emailNotif = v),
                    ),
                    _SwitchRow(
                      label: 'SMS bildirişleri',
                      subtitle: 'Telefon belgä SMS ibermek',
                      value: _smsNotif,
                      onChanged: (v) => setState(() => _smsNotif = v),
                    ),
                    _SwitchRow(
                      label: 'Sefer gijikmesi',
                      subtitle: 'Tren gijikeende duýduryş al',
                      value: _trainDelay,
                      onChanged: (v) => setState(() => _trainDelay = v),
                    ),
                    _SwitchRow(
                      label: 'Ulgam ýalňyşlyklary',
                      subtitle: 'Tehniki meseleler barada habar al',
                      value: _systemAlerts,
                      onChanged: (v) => setState(() => _systemAlerts = v),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                _SettingsSection(
                  title: 'Görünüş',
                  icon: Icons.palette_rounded,
                  children: [
                    _SwitchRow(
                      label: 'Garaňky tema',
                      subtitle: 'Gözüñize ýaramly garaňky reňk',
                      value: _darkMode,
                      onChanged: (v) => setState(() => _darkMode = v),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Dil', style: TextStyle(fontFamily: 'Gilroy', fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xff0d1e5e))),
                                Text('Panel dilini saýlaň', style: TextStyle(fontFamily: 'Gilroy', fontSize: 12, color: Color(0xff8892b0))),
                              ],
                            ),
                          ),
                          DropdownButton<String>(
                            value: _language,
                            underline: const SizedBox.shrink(),
                            style: const TextStyle(fontFamily: 'Gilroy', fontSize: 14, color: Color(0xff0d1e5e)),
                            items: const [
                              DropdownMenuItem(value: 'tk', child: Text('Türkmen')),
                              DropdownMenuItem(value: 'ru', child: Text('Русский')),
                              DropdownMenuItem(value: 'en', child: Text('English')),
                            ],
                            onChanged: (v) => setState(() => _language = v!),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 24),

          // Right column
          Expanded(
            child: Column(
              children: [
                _SettingsSection(
                  title: 'Howpsuzlyk',
                  icon: Icons.security_rounded,
                  children: [
                    _ActionRow(
                      label: 'Açar sözüni üýtget',
                      subtitle: 'Yzygiderli açar sözüni täzele',
                      icon: Icons.lock_reset_rounded,
                      onTap: () {},
                    ),
                    _ActionRow(
                      label: 'Iki basgançakly tassyklama',
                      subtitle: 'Hasabyñyzy gorüñ',
                      icon: Icons.verified_user_rounded,
                      onTap: () {},
                    ),
                    _ActionRow(
                      label: 'Giriş taryhy',
                      subtitle: 'Ähli oturymlar we enjamlar',
                      icon: Icons.history_rounded,
                      onTap: () {},
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                _SettingsSection(
                  title: 'Maglumat & Ätiýaçlyk nusgasy',
                  icon: Icons.backup_rounded,
                  children: [
                    _ActionRow(
                      label: 'Ähli maglumatlary eksport et',
                      subtitle: 'Excel ýa-da CSV görnüşinde',
                      icon: Icons.download_rounded,
                      onTap: () {},
                    ),
                    _ActionRow(
                      label: 'Ätiýaçlyk nusgasy al',
                      subtitle: 'Ulgam maglumatlaryny ýatda sakla',
                      icon: Icons.save_alt_rounded,
                      onTap: () {},
                    ),
                    _ActionRow(
                      label: 'API şahadatnamasy',
                      subtitle: 'Üçünji tarap integrasiýasy',
                      icon: Icons.key_rounded,
                      onTap: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  const _SettingsSection({required this.title, required this.icon, required this.children});
  final String title;
  final IconData icon;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: const Color(0xff1946bb).withOpacity(0.06), blurRadius: 16, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(icon, color: ColorConstants.kPrimaryColor, size: 20),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: const TextStyle(fontFamily: 'Gilroy', fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xff0d1e5e)),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: Color(0xffe8ecf4)),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: children.expand((w) => [w, const Divider(height: 20, color: Color(0xffe8ecf4))]).toList()..removeLast(),
            ),
          ),
        ],
      ),
    );
  }
}

class _SwitchRow extends StatelessWidget {
  const _SwitchRow({required this.label, required this.subtitle, required this.value, required this.onChanged});
  final String label, subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xff0d1e5e))),
              Text(subtitle, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 12, color: Color(0xff8892b0))),
            ],
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: ColorConstants.kPrimaryColor,
        ),
      ],
    );
  }
}

class _ActionRow extends StatelessWidget {
  const _ActionRow({required this.label, required this.subtitle, required this.icon, required this.onTap});
  final String label, subtitle;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: ColorConstants.kPrimaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: ColorConstants.kPrimaryColor, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xff0d1e5e))),
                Text(subtitle, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 12, color: Color(0xff8892b0))),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: Color(0xff8892b0)),
        ],
      ),
    );
  }
}
