import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sanly_sahypa/app/features/website/widgets/website_navbar.dart';

class ScheduleView extends StatefulWidget {
  const ScheduleView({super.key});
  @override
  State<ScheduleView> createState() => _ScheduleViewState();
}

class _ScheduleViewState extends State<ScheduleView>
    with SingleTickerProviderStateMixin {
  late TabController _tab;
  final _tabs = ['Ir\u00e4ki gatnawlar', 'Uzak ara', 'Halkara'];

  static const _trains = [
    _TrainRow('001', 'A\u015fgabat', 'Mary', '06:00', '09:40', '3s 40m', '42 TMT', 'ok'),
    _TrainRow('003', 'A\u015fgabat', 'T\u00fcrkmenabat', '08:15', '14:30', '6s 15m', '78 TMT', 'ok'),
    _TrainRow('007', 'A\u015fgabat', 'Balkanabat', '10:00', '17:20', '7s 20m', '85 TMT', 'ok'),
    _TrainRow('011', 'Mary', 'Da\u015foguz', '12:30', '20:10', '7s 40m', '92 TMT', 'az'),
    _TrainRow('015', 'T\u00fcrkmenabat', 'A\u015fgabat', '07:00', '13:15', '6s 15m', '78 TMT', 'ok'),
    _TrainRow('019', 'A\u015fgabat', 'T\u00fcrkmenba\u015fy', '22:00', '07:30', '9s 30m', '110 TMT', 'az'),
    _TrainRow('023', 'Balkanabat', 'Mary', '09:00', '15:45', '6s 45m', '65 TMT', 'ok'),
  ];

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: _tabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff0f4ff),
      body: Column(
        children: [
          const WebsiteNavbar(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Hero header
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(80, 48, 80, 0),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xff0d1e5e), Color(0xff1946bb)],
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () => Get.back(),
                              child: const Icon(Icons.arrow_back_ios_new_rounded,
                                  color: Colors.white70, size: 16),
                            ),
                            const SizedBox(width: 8),
                            Text('Ba\u015fla\u00fdja',
                                style: TextStyle(
                                    color: Colors.white.withOpacity(0.7),
                                    fontFamily: 'Gilroy',
                                    fontSize: 13)),
                          ],
                        ),
                        const SizedBox(height: 16),
                        const Text('Gatnaw Tertibi',
                            style: TextStyle(
                              fontFamily: 'Gilroy',
                              fontSize: 38,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                            )),
                        const SizedBox(height: 8),
                        Text('T\u00fcrkmenistany\u00f1 demiry\u00f6l gatnaw tertibi',
                            style: TextStyle(
                                color: Colors.white.withOpacity(0.72),
                                fontFamily: 'Gilroy',
                                fontSize: 15)),
                        const SizedBox(height: 24),
                        TabBar(
                          controller: _tab,
                          isScrollable: true,
                          indicatorColor: const Color(0xffFFD700),
                          indicatorWeight: 3,
                          labelColor: Colors.white,
                          unselectedLabelColor: Colors.white60,
                          labelStyle: const TextStyle(
                              fontFamily: 'Gilroy',
                              fontWeight: FontWeight.w700,
                              fontSize: 14),
                          tabs: _tabs.map((t) => Tab(text: t)).toList(),
                        ),
                      ],
                    ),
                  ),

                  // Content
                  Padding(
                    padding: const EdgeInsets.all(80),
                    child: Column(
                      children: [
                        // Filter row
                        Row(
                          children: [
                            _FilterChip(label: 'Bar\u00fdsy', selected: true),
                            const SizedBox(width: 8),
                            _FilterChip(label: 'Ir\u00e4ki', selected: false),
                            const SizedBox(width: 8),
                            _FilterChip(label: 'Gijeki', selected: false),
                            const Spacer(),
                            Text('${_trains.length} gatnaw tapyldy',
                                style: const TextStyle(
                                    fontFamily: 'Gilroy',
                                    color: Color(0xff7a8399),
                                    fontSize: 13)),
                          ],
                        ),
                        const SizedBox(height: 24),
                        // Table header
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 12),
                          decoration: BoxDecoration(
                            color: const Color(0xff1946bb).withOpacity(0.08),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Row(
                            children: [
                              Expanded(flex: 1, child: _Th('Ses')),
                              Expanded(flex: 2, child: _Th('Ugur')),
                              Expanded(flex: 2, child: _Th('Ugru\u015f')),
                              Expanded(flex: 2, child: _Th('Bary\u015f')),
                              Expanded(flex: 2, child: _Th('Dowam')),
                              Expanded(flex: 2, child: _Th('Baha')),
                              Expanded(flex: 2, child: _Th('Bilet')),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        ..._trains.map((t) => _TrainCard(train: t)),
                      ],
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

class _TrainRow {
  const _TrainRow(this.no, this.from, this.to, this.dep, this.arr, this.dur,
      this.price, this.avail);
  final String no, from, to, dep, arr, dur, price, avail;
}

class _Th extends StatelessWidget {
  const _Th(this.text);
  final String text;
  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: const TextStyle(
            fontFamily: 'Gilroy',
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: Color(0xff1946bb),
            letterSpacing: 0.5));
  }
}

class _TrainCard extends StatefulWidget {
  const _TrainCard({required this.train});
  final _TrainRow train;
  @override
  State<_TrainCard> createState() => _TrainCardState();
}

class _TrainCardState extends State<_TrainCard> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    final t = widget.train;
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        decoration: BoxDecoration(
          color: _h ? const Color(0xffeef3ff) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
              color: _h
                  ? const Color(0xff1946bb).withOpacity(0.30)
                  : Colors.transparent),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(_h ? 0.08 : 0.04),
              blurRadius: 16,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xff1946bb).withOpacity(0.08),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(t.no,
                    style: const TextStyle(
                        fontFamily: 'Gilroy',
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                        color: Color(0xff1946bb))),
              ),
            ),
            Expanded(
              flex: 2,
              child: Row(
                children: [
                  const Icon(Icons.train_rounded,
                      size: 16, color: Color(0xff7a8399)),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text('${t.from} \u2192 ${t.to}',
                        style: const TextStyle(
                            fontFamily: 'Gilroy',
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                            color: Color(0xff0d1e5e))),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 2,
              child: Text(t.dep,
                  style: const TextStyle(
                      fontFamily: 'Gilroy',
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: Color(0xff0d1e5e))),
            ),
            Expanded(
              flex: 2,
              child: Text(t.arr,
                  style: const TextStyle(
                      fontFamily: 'Gilroy',
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: Color(0xff0d1e5e))),
            ),
            Expanded(
              flex: 2,
              child: Row(
                children: [
                  const Icon(Icons.schedule_rounded,
                      size: 14, color: Color(0xff7a8399)),
                  const SizedBox(width: 4),
                  Text(t.dur,
                      style: const TextStyle(
                          fontFamily: 'Gilroy',
                          fontSize: 13,
                          color: Color(0xff555f7e))),
                ],
              ),
            ),
            Expanded(
              flex: 2,
              child: Text(t.price,
                  style: const TextStyle(
                      fontFamily: 'Gilroy',
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                      color: Color(0xff1946bb))),
            ),
            Expanded(
              flex: 2,
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: t.avail == 'ok'
                          ? const Color(0xffe8f8ee)
                          : const Color(0xfffff3e0),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      t.avail == 'ok' ? 'Bar' : 'Az',
                      style: TextStyle(
                          fontFamily: 'Gilroy',
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: t.avail == 'ok'
                              ? const Color(0xff00875a)
                              : const Color(0xffD97706)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, required this.selected});
  final String label;
  final bool selected;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
      decoration: BoxDecoration(
        color: selected ? const Color(0xff1946bb) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: selected
              ? const Color(0xff1946bb)
              : const Color(0xffe0e6f0),
        ),
      ),
      child: Text(label,
          style: TextStyle(
              fontFamily: 'Gilroy',
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: selected ? Colors.white : const Color(0xff555f7e))),
    );
  }
}
