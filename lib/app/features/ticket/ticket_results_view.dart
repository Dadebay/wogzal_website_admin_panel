import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sanly_sahypa/app/core/routes/app_routes.dart';
import 'package:sanly_sahypa/app/features/website/widgets/website_navbar.dart';

class TicketResultsView extends StatelessWidget {
  const TicketResultsView({super.key});

  static const _results = [
    _Train('T-001', 'Aşgabat', 'Mary', '06:00', '09:40', '3s 40m', 42, 15),
    _Train('T-003', 'Aşgabat', 'Mary', '10:30', '14:10', '3s 40m', 42, 8),
    _Train('T-005', 'Aşgabat', 'Mary', '14:00', '17:40', '3s 40m', 42, 22),
    _Train('T-007', 'Aşgabat', 'Mary', '18:15', '21:55', '3s 40m', 45, 5),
  ];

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
                  // Search summary header
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(80, 32, 80, 32),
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
                            Text('Gözleg täzele',
                                style: TextStyle(
                                    color: Colors.white.withOpacity(0.7),
                                    fontFamily: 'Gilroy',
                                    fontSize: 13)),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Aşgabat → Mary',
                                    style: const TextStyle(
                                      fontFamily: 'Gilroy',
                                      fontSize: 32,
                                      fontWeight: FontWeight.w900,
                                      color: Colors.white,
                                    )),
                                const SizedBox(height: 6),
                                Text('10 Maý, 2026 • 3 ýolagçy',
                                    style: TextStyle(
                                        color: Colors.white.withOpacity(0.72),
                                        fontFamily: 'Gilroy',
                                        fontSize: 15)),
                              ],
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                    color: Colors.white.withOpacity(0.30)),
                              ),
                              child: Text('${_results.length} ses tapyldy',
                                  style: const TextStyle(
                                      fontFamily: 'Gilroy',
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                      color: Colors.white)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Results
                  Padding(
                    padding: const EdgeInsets.all(80),
                    child: Column(
                      children: _results.map((t) => _TrainCard(train: t)).toList(),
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

class _Train {
  const _Train(this.no, this.from, this.to, this.dep, this.arr, this.dur,
      this.price, this.seats);
  final String no, from, to, dep, arr, dur;
  final int price, seats;
}

class _TrainCard extends StatefulWidget {
  const _TrainCard({required this.train});
  final _Train train;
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
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
              color: _h
                  ? const Color(0xff1946bb).withOpacity(0.40)
                  : Colors.transparent,
              width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(_h ? 0.12 : 0.06),
              blurRadius: 24,
              offset: const Offset(0, 8),
            )
          ],
        ),
        child: Row(
          children: [
            // Train info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xff1946bb).withOpacity(0.08),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(t.no,
                        style: const TextStyle(
                            fontFamily: 'Gilroy',
                            fontWeight: FontWeight.w800,
                            fontSize: 12,
                            color: Color(0xff1946bb))),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(t.dep,
                              style: const TextStyle(
                                  fontFamily: 'Gilroy',
                                  fontWeight: FontWeight.w800,
                                  fontSize: 28,
                                  color: Color(0xff0d1e5e))),
                          Text(t.from,
                              style: const TextStyle(
                                  fontFamily: 'Gilroy',
                                  fontSize: 13,
                                  color: Color(0xff7a8399))),
                        ],
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    color: Color(0xff1946bb),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    height: 2,
                                    color: const Color(0xffe0e6f0),
                                  ),
                                ),
                                const Icon(Icons.train_rounded,
                                    size: 18, color: Color(0xff1946bb)),
                                Expanded(
                                  child: Container(
                                    height: 2,
                                    color: const Color(0xffe0e6f0),
                                  ),
                                ),
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    color: Color(0xffE65100),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(t.dur,
                                style: const TextStyle(
                                    fontFamily: 'Gilroy',
                                    fontSize: 12,
                                    color: Color(0xff7a8399))),
                          ],
                        ),
                      ),
                      const SizedBox(width: 24),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(t.arr,
                              style: const TextStyle(
                                  fontFamily: 'Gilroy',
                                  fontWeight: FontWeight.w800,
                                  fontSize: 28,
                                  color: Color(0xff0d1e5e))),
                          Text(t.to,
                              style: const TextStyle(
                                  fontFamily: 'Gilroy',
                                  fontSize: 13,
                                  color: Color(0xff7a8399))),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.event_seat_rounded,
                          size: 14, color: Color(0xff7a8399)),
                      const SizedBox(width: 4),
                      Text('${t.seats} orun bar',
                          style: TextStyle(
                              fontFamily: 'Gilroy',
                              fontSize: 12,
                              color: t.seats < 10
                                  ? const Color(0xffD97706)
                                  : const Color(0xff00875a))),
                    ],
                  ),
                ],
              ),
            ),

            // Price + button
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('${t.price} TMT',
                    style: const TextStyle(
                        fontFamily: 'Gilroy',
                        fontWeight: FontWeight.w900,
                        fontSize: 26,
                        color: Color(0xff1946bb))),
                const SizedBox(height: 4),
                const Text('her adam',
                    style: TextStyle(
                        fontFamily: 'Gilroy',
                        fontSize: 12,
                        color: Color(0xff7a8399))),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => Get.toNamed(AppRoutes.ticketBooking),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff1946bb),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 28, vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 0,
                  ),
                  child: const Text('Saýla',
                      style: TextStyle(
                          fontFamily: 'Gilroy',
                          fontWeight: FontWeight.w700,
                          fontSize: 14)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
