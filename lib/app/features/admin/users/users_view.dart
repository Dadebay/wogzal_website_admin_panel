import 'package:flutter/material.dart';
import 'package:sanly_sahypa/app/product/constants/color_constants.dart';

class UsersView extends StatefulWidget {
  const UsersView({super.key});
  @override
  State<UsersView> createState() => _UsersViewState();
}

class _UsersViewState extends State<UsersView> {
  final _searchCtrl = TextEditingController();
  int _roleFilter = 0; // 0=all

  static const _users = [
    _UserData('USR-001', 'Merdan Durdyýew', 'merdan@mail.tm', '+99312345678', 'admin', 'active', 14, '7 Maý 2026'),
    _UserData('USR-002', 'Aýna Meredowa', 'ayna@mail.tm', '+99312345679', 'operator', 'active', 47, '6 Maý 2026'),
    _UserData('USR-003', 'Serdar Berdiýew', 'serdar@mail.tm', '+99312345680', 'cashier', 'active', 123, '5 Maý 2026'),
    _UserData('USR-004', 'Ogulgerek Aşyrowa', 'ogul@mail.tm', '+99312345681', 'cashier', 'inactive', 56, '1 Maý 2026'),
    _UserData('USR-005', 'Gurban Söýünow', 'gurban@mail.tm', '+99312345682', 'operator', 'active', 89, '4 Maý 2026'),
    _UserData('USR-006', 'Leýli Annaýewa', 'leyli@mail.tm', '+99312345683', 'cashier', 'active', 201, '3 Maý 2026'),
    _UserData('USR-007', 'Hojageldi Ataýew', 'hoja@mail.tm', '+99312345684', 'operator', 'active', 77, '2 Maý 2026'),
    _UserData('USR-008', 'Maral Hojamyradowa', 'maral@mail.tm', '+99312345685', 'cashier', 'active', 134, '30 Apr 2026'),
    _UserData('USR-009', 'Ýunus Baýramow', 'yunus@mail.tm', '+99312345686', 'cashier', 'inactive', 18, '29 Apr 2026'),
    _UserData('USR-010', 'Näzik Rejepowa', 'nazik@mail.tm', '+99312345687', 'operator', 'active', 95, '28 Apr 2026'),
    _UserData('USR-011', 'Batyr Geldiýew', 'batyr@mail.tm', '+99312345688', 'cashier', 'active', 62, '27 Apr 2026'),
    _UserData('USR-012', 'Dürdäne Hallyýewa', 'durdane@mail.tm', '+99312345689', 'admin', 'active', 31, '26 Apr 2026'),
  ];

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<_UserData> get _filtered {
    var list = _users.toList();
    if (_roleFilter == 1) list = list.where((u) => u.role == 'admin').toList();
    if (_roleFilter == 2) list = list.where((u) => u.role == 'operator').toList();
    if (_roleFilter == 3) list = list.where((u) => u.role == 'cashier').toList();
    final q = _searchCtrl.text.toLowerCase();
    if (q.isNotEmpty) list = list.where((u) => u.name.toLowerCase().contains(q) || u.email.toLowerCase().contains(q)).toList();
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filtered;
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // summary chips
        Row(children: [
          _StatChip(label: 'Jemi', value: '12', color: const Color(0xff1946bb)),
          const SizedBox(width: 12),
          _StatChip(label: 'Işjeň', value: '10', color: const Color(0xff3ead2c)),
          const SizedBox(width: 12),
          _StatChip(label: 'Admin', value: '2', color: const Color(0xffbf7ef3)),
          const SizedBox(width: 12),
          _StatChip(label: 'Operator', value: '4', color: const Color(0xff187bff)),
          const Spacer(),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.person_add_rounded, size: 18),
            label: const Text('Ulanyjy goş', style: TextStyle(fontFamily: 'Gilroy', fontWeight: FontWeight.w600)),
            style: ElevatedButton.styleFrom(
                backgroundColor: ColorConstants.kPrimaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0),
          ),
        ]),
        const SizedBox(height: 16),
        Row(children: [
          Expanded(
              child: TextField(
            controller: _searchCtrl,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Ulanyjy gözle...',
              hintStyle: const TextStyle(fontFamily: 'Gilroy', fontSize: 14),
              prefixIcon: const Icon(Icons.search_rounded, size: 20),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey[200]!)),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey[200]!)),
            ),
          )),
          const SizedBox(width: 12),
          ...(['Hemmesi', 'Admin', 'Operator', 'Kassa'].asMap().entries.map((e) => Padding(
                padding: const EdgeInsets.only(left: 8),
                child: FilterChip(
                  label: Text(e.value, style: TextStyle(fontFamily: 'Gilroy', fontWeight: FontWeight.w600, color: _roleFilter == e.key ? Colors.white : const Color(0xff0d1e5e))),
                  selected: _roleFilter == e.key,
                  onSelected: (_) => setState(() => _roleFilter = e.key),
                  selectedColor: const Color(0xff1946bb),
                  backgroundColor: Colors.white,
                  side: BorderSide(color: _roleFilter == e.key ? Colors.transparent : Colors.grey[300]!),
                  checkmarkColor: Colors.white,
                ),
              ))),
        ]),
        const SizedBox(height: 16),
        Expanded(
            child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: const Color(0xff1946bb).withOpacity(0.06), blurRadius: 16, offset: const Offset(0, 4))],
          ),
          child: Column(children: [
            // header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              decoration: BoxDecoration(
                color: const Color(0xfff8faff),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
              ),
              child: const Row(children: [
                SizedBox(width: 100, child: Text('ID', style: _hStyle)),
                SizedBox(width: 200, child: Text('At-Familiýa', style: _hStyle)),
                SizedBox(width: 220, child: Text('E-poçta', style: _hStyle)),
                SizedBox(width: 150, child: Text('Telefon', style: _hStyle)),
                SizedBox(width: 100, child: Text('Rol', style: _hStyle)),
                SizedBox(width: 80, child: Text('Ýagdaý', style: _hStyle)),
                SizedBox(width: 80, child: Text('Bilet', style: _hStyle)),
                Expanded(child: Text('Soňky giriş', style: _hStyle)),
              ]),
            ),
            Expanded(
                child: ListView.separated(
              itemCount: filtered.length,
              separatorBuilder: (_, __) => Divider(height: 1, color: Colors.grey[100]),
              itemBuilder: (ctx, i) => _UserRow(user: filtered[i]),
            )),
          ]),
        )),
      ]),
    );
  }

  static const _hStyle = TextStyle(fontFamily: 'Gilroy', fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xff8892b0));
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.label, required this.value, required this.color});
  final String label, value;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(color: color.withOpacity(0.08), borderRadius: BorderRadius.circular(10)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Text(value, style: TextStyle(fontFamily: 'Gilroy', fontSize: 18, fontWeight: FontWeight.w900, color: color)),
          const SizedBox(width: 8),
          Text(label, style: TextStyle(fontFamily: 'Gilroy', fontSize: 12, fontWeight: FontWeight.w600, color: color.withOpacity(0.7))),
        ]),
      );
}

class _UserRow extends StatefulWidget {
  const _UserRow({required this.user});
  final _UserData user;
  @override
  State<_UserRow> createState() => _UserRowState();
}

class _UserRowState extends State<_UserRow> {
  bool _hovered = false;
  @override
  Widget build(BuildContext context) {
    final u = widget.user;
    final roleColor = u.role == 'admin'
        ? const Color(0xffbf7ef3)
        : u.role == 'operator'
            ? const Color(0xff187bff)
            : const Color(0xff3ead2c);
    final roleLabel = u.role == 'admin'
        ? 'Admin'
        : u.role == 'operator'
            ? 'Operator'
            : 'Kassa';
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        color: _hovered ? const Color(0xfff0f4ff) : Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(children: [
          SizedBox(width: 100, child: Text(u.id, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xff1946bb)))),
          SizedBox(
              width: 200,
              child: Row(children: [
                CircleAvatar(
                    radius: 16,
                    backgroundColor: const Color(0xff1946bb).withOpacity(0.1),
                    child: Text(u.name[0], style: const TextStyle(fontFamily: 'Gilroy', fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xff1946bb)))),
                const SizedBox(width: 10),
                Expanded(child: Text(u.name, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 13, fontWeight: FontWeight.w600), overflow: TextOverflow.ellipsis)),
              ])),
          SizedBox(width: 220, child: Text(u.email, style: TextStyle(fontFamily: 'Gilroy', fontSize: 12, color: Colors.grey[600]))),
          SizedBox(width: 150, child: Text(u.phone, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 12))),
          SizedBox(
              width: 100,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: roleColor.withOpacity(0.10), borderRadius: BorderRadius.circular(20)),
                child: Text(roleLabel, style: TextStyle(fontFamily: 'Gilroy', fontSize: 11, fontWeight: FontWeight.w700, color: roleColor)),
              )),
          SizedBox(
              width: 80,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: u.status == 'active' ? const Color(0xffdcffce) : const Color(0xffffe0e0), borderRadius: BorderRadius.circular(20)),
                child: Text(u.status == 'active' ? 'Işjeň' : 'Işjeň däl',
                    style: TextStyle(fontFamily: 'Gilroy', fontSize: 11, fontWeight: FontWeight.w700, color: u.status == 'active' ? const Color(0xff3ead2c) : const Color(0xffcc3333))),
              )),
          SizedBox(width: 80, child: Text(u.ticketsSold.toString(), style: const TextStyle(fontFamily: 'Gilroy', fontSize: 13, fontWeight: FontWeight.w600))),
          Expanded(child: Text(u.lastLogin, style: TextStyle(fontFamily: 'Gilroy', fontSize: 12, color: Colors.grey[500]))),
        ]),
      ),
    );
  }
}

class _UserData {
  const _UserData(this.id, this.name, this.email, this.phone, this.role, this.status, this.ticketsSold, this.lastLogin);
  final String id, name, email, phone, role, status, lastLogin;
  final int ticketsSold;
}
