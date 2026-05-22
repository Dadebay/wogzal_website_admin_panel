import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:sanly_sahypa/app/core/routes/app_routes.dart';

class TicketBookingView extends StatefulWidget {
  const TicketBookingView({super.key});
  @override
  State<TicketBookingView> createState() => _TicketBookingViewState();
}

class _TicketBookingViewState extends State<TicketBookingView> {
  int _step = 0;
  final _steps = ['Maglumatlar', 'Tassyklama', 'Orun saýla', 'Töleg', 'Tamamlandy'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff0f4ff),
      appBar: AppBar(
        backgroundColor: const Color(0xff0d1e5e),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => Get.back(),
        ),
        title: const Text('Bilet satyn almak', style: TextStyle(fontFamily: 'Gilroy', fontWeight: FontWeight.w700, fontSize: 18)),
      ),
      body: Column(
        children: [
          // Step indicator
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 32),
            color: Colors.white,
            child: Row(
              children: List.generate(
                _steps.length,
                (i) => Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: i <= _step ? const Color(0xff1946bb) : const Color(0xffe0e6f0),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: i < _step
                                    ? const Icon(Icons.check, color: Colors.white, size: 20)
                                    : Text('${i + 1}', style: TextStyle(fontFamily: 'Gilroy', fontWeight: FontWeight.w800, fontSize: 16, color: i == _step ? Colors.white : const Color(0xff9aaac8))),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(_steps[i],
                                style: TextStyle(
                                    fontFamily: 'Gilroy',
                                    fontSize: 12,
                                    fontWeight: i == _step ? FontWeight.w700 : FontWeight.w500,
                                    color: i <= _step ? const Color(0xff0d1e5e) : const Color(0xff9aaac8))),
                          ],
                        ),
                      ),
                      if (i < _steps.length - 1)
                        Container(
                          height: 2,
                          width: 40,
                          color: i < _step ? const Color(0xff1946bb) : const Color(0xffe0e6f0),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(80),
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 600),
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: _buildStep(),
                ),
              ),
            ),
          ),

          // Navigation
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 16,
                  offset: const Offset(0, -4),
                )
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (_step > 0)
                  OutlinedButton(
                    onPressed: () => setState(() => _step--),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                      side: const BorderSide(color: Color(0xff1946bb)),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('Yza', style: TextStyle(fontFamily: 'Gilroy', fontWeight: FontWeight.w700, color: Color(0xff1946bb))),
                  ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () {
                    if (_step < _steps.length - 1) {
                      setState(() => _step++);
                    } else {
                      Get.offNamed(AppRoutes.ticketDone);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff1946bb),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 0,
                  ),
                  child: Text(_step == _steps.length - 1 ? 'Tamamla' : 'Dowam et', style: const TextStyle(fontFamily: 'Gilroy', fontWeight: FontWeight.w700, fontSize: 15)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStep() {
    switch (_step) {
      case 0:
        return _Step1();
      case 1:
        return _Step2();
      case 2:
        return _Step3();
      case 3:
        return _Step4();
      default:
        return _Step5();
    }
  }
}

class _Step1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xff1946bb).withOpacity(0.10),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const HugeIcon(
                icon: HugeIcons.strokeRoundedUser,
                color: Color(0xff1946bb),
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Şahsy maglumatlar', style: TextStyle(fontFamily: 'Gilroy', fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xff0d1e5e))),
                  SizedBox(height: 4),
                  Text('Bilet üçin maglumatyňyzy giriziň', style: TextStyle(fontFamily: 'Gilroy', fontSize: 13, color: Color(0xff7a8399))),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),
        Row(
          children: [
            Expanded(
              child: _CustomField(
                label: 'Ady',
                hint: 'Adyňyzy giriziň',
                icon: HugeIcons.strokeRoundedUserCircle,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _CustomField(
                label: 'Familiýasy',
                hint: 'Familiýaňyzy giriziň',
                icon: HugeIcons.strokeRoundedUserCircle,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        _CustomField(
          label: 'Telefon belgisi',
          hint: '+993 XX XXX-XX-XX',
          icon: HugeIcons.strokeRoundedSmartPhone01,
        ),
        const SizedBox(height: 20),
        _CustomField(
          label: 'E-poçta',
          hint: 'email@example.com',
          icon: HugeIcons.strokeRoundedMail01,
        ),
        const SizedBox(height: 20),
        _CustomField(
          label: 'Pasport / Şahsyýetname belgisi',
          hint: 'XXXX-XXXXXXX',
          icon: HugeIcons.strokeRoundedIdVerified,
        ),
      ],
    );
  }
}

class _CustomField extends StatelessWidget {
  const _CustomField({
    required this.label,
    required this.hint,
    required this.icon,
  });

  final String label, hint;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontFamily: 'Gilroy', fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xff0d1e5e))),
        const SizedBox(height: 8),
        TextField(
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(fontFamily: 'Gilroy', fontSize: 14, color: Colors.grey.shade400),
            prefixIcon: Padding(
              padding: const EdgeInsets.all(12),
              child: HugeIcon(
                icon: icon,
                color: const Color(0xff7a8399),
                size: 20,
              ),
            ),
            filled: true,
            fillColor: const Color(0xfff8f9fe),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade200, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xff1946bb), width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
          style: const TextStyle(
            fontFamily: 'Gilroy',
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _Step2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xff1946bb).withOpacity(0.10),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const HugeIcon(
                icon: HugeIcons.strokeRoundedShieldUser,
                color: Color(0xff1946bb),
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Dolandyryş kody', style: TextStyle(fontFamily: 'Gilroy', fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xff0d1e5e))),
                  const SizedBox(height: 4),
                  Text('Telefon belgiňize iberilen 6 sanly kody giriziň', style: TextStyle(fontFamily: 'Gilroy', fontSize: 13, color: Colors.grey.shade600)),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(
              6,
              (i) => SizedBox(
                    width: 60,
                    child: TextField(
                      textAlign: TextAlign.center,
                      maxLength: 1,
                      style: const TextStyle(fontFamily: 'Gilroy', fontSize: 24, fontWeight: FontWeight.w800),
                      decoration: InputDecoration(
                        counterText: '',
                        filled: true,
                        fillColor: const Color(0xfff8f9fe),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.grey.shade200, width: 1),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Color(0xff1946bb), width: 2),
                        ),
                      ),
                    ),
                  )),
        ),
        const SizedBox(height: 24),
        Center(
          child: TextButton(
            onPressed: () {},
            child: const Text('Kody täzeden iber', style: TextStyle(fontFamily: 'Gilroy', fontWeight: FontWeight.w600, color: Color(0xff1946bb))),
          ),
        ),
      ],
    );
  }
}

class _Step3 extends StatefulWidget {
  @override
  State<_Step3> createState() => _Step3State();
}

class _Step3State extends State<_Step3> {
  int _selectedWagon = 0; // 0=economy, 1=business, 2=vip
  final _wagons = [
    _WagonInfo('Ekonomiki', '2+2 orunlar', 48, Color(0xff1946bb)),
    _WagonInfo('Biznes', '1+2 orunlar', 32, Color(0xffE65100)),
    _WagonInfo('VIP', '1+1 orunlar', 16, Color(0xffFFD700)),
  ];
  Set<int> _selectedSeats = {};

  @override
  Widget build(BuildContext context) {
    final wagon = _wagons[_selectedWagon];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xff1946bb).withOpacity(0.10),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const HugeIcon(
                icon: HugeIcons.strokeRoundedChair01,
                color: Color(0xff1946bb),
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Orun saýla', style: TextStyle(fontFamily: 'Gilroy', fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xff0d1e5e))),
                  SizedBox(height: 4),
                  Text('Ilki wagony, soň oruny saýlaň', style: TextStyle(fontFamily: 'Gilroy', fontSize: 13, color: Color(0xff7a8399))),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),

        // Wagon selector
        Row(
          children: List.generate(_wagons.length, (i) {
            final w = _wagons[i];
            final selected = i == _selectedWagon;
            return Expanded(
              child: GestureDetector(
                onTap: () => setState(() {
                  _selectedWagon = i;
                  _selectedSeats.clear();
                }),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: EdgeInsets.only(right: i < _wagons.length - 1 ? 12 : 0),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: selected ? w.color.withOpacity(0.12) : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: selected ? w.color : Colors.transparent,
                      width: 2,
                    ),
                  ),
                  child: Column(
                    children: [
                      HugeIcon(
                        icon: i == 2
                            ? HugeIcons.strokeRoundedStar
                            : i == 1
                                ? HugeIcons.strokeRoundedBriefcase01
                                : HugeIcons.strokeRoundedUser,
                        color: selected ? w.color : Colors.grey.shade500,
                        size: 24,
                      ),
                      const SizedBox(height: 8),
                      Text(w.name, style: TextStyle(fontFamily: 'Gilroy', fontSize: 14, fontWeight: FontWeight.w700, color: selected ? w.color : Colors.grey.shade700)),
                      const SizedBox(height: 4),
                      Text(w.layout, style: TextStyle(fontFamily: 'Gilroy', fontSize: 11, color: selected ? w.color.withOpacity(0.7) : Colors.grey.shade500)),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),

        const SizedBox(height: 32),

        // 3D Wagon View
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                wagon.color.withOpacity(0.05),
                Colors.white,
              ],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: wagon.color.withOpacity(0.20), width: 2),
          ),
          child: Column(
            children: [
              // Wagon front indicator
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: wagon.color.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        HugeIcon(
                          icon: HugeIcons.strokeRoundedArrowUp01,
                          color: wagon.color,
                          size: 14,
                        ),
                        const SizedBox(width: 6),
                        Text('Wagonuň öň tarapy', style: TextStyle(fontFamily: 'Gilroy', fontSize: 11, fontWeight: FontWeight.w700, color: wagon.color)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Seat grid - 3D perspective
              _buildSeatGrid(wagon),

              const SizedBox(height: 16),

              // Legend
              Wrap(
                spacing: 16,
                children: [
                  _Legend('Bar', wagon.color),
                  _Legend('Saýlanan', const Color(0xff00875a)),
                  _Legend('Doludy', Colors.grey.shade400),
                ],
              ),
            ],
          ),
        ),

        if (_selectedSeats.isNotEmpty) ...[
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xffe8f8ee),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Saýlanan orunlar: ${_selectedSeats.join(", ")}', style: const TextStyle(fontFamily: 'Gilroy', fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xff00875a))),
                Text('${_selectedSeats.length} orun', style: const TextStyle(fontFamily: 'Gilroy', fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xff00875a))),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildSeatGrid(_WagonInfo wagon) {
    final rows = wagon.totalSeats ~/
        (wagon.name == 'Ekonomiki'
            ? 4
            : wagon.name == 'Biznes'
                ? 3
                : 2);
    final taken = _selectedWagon == 0
        ? [2, 5, 7, 11, 15, 20, 24]
        : _selectedWagon == 1
            ? [3, 8, 12, 18]
            : [2, 5, 9];

    return Column(
      children: List.generate(rows, (row) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: _buildRowSeats(row, wagon, taken),
          ),
        );
      }),
    );
  }

  List<Widget> _buildRowSeats(int row, _WagonInfo wagon, List<int> taken) {
    final seatsPerRow = wagon.name == 'Ekonomiki'
        ? 4
        : wagon.name == 'Biznes'
            ? 3
            : 2;
    final seats = <Widget>[];
    final startSeat = row * seatsPerRow + 1;

    for (int i = 0; i < seatsPerRow; i++) {
      final seatNum = startSeat + i;
      if (seatNum > wagon.totalSeats) break;

      final isTaken = taken.contains(seatNum);
      final isSelected = _selectedSeats.contains(seatNum);

      seats.add(_SeatWidget(
        number: seatNum,
        isTaken: isTaken,
        isSelected: isSelected,
        color: wagon.color,
        onTap: () {
          if (!isTaken) {
            setState(() {
              if (isSelected) {
                _selectedSeats.remove(seatNum);
              } else {
                _selectedSeats.add(seatNum);
              }
            });
          }
        },
      ));

      // Add aisle after 2nd seat for 4-seat layout
      if (wagon.name == 'Ekonomiki' && i == 1) {
        seats.add(const SizedBox(width: 24));
      }
      // Add aisle after 1st seat for 3-seat layout
      if (wagon.name == 'Biznes' && i == 0) {
        seats.add(const SizedBox(width: 24));
      }

      if (i < seatsPerRow - 1 && !(wagon.name == 'Ekonomiki' && i == 1) && !(wagon.name == 'Biznes' && i == 0)) {
        seats.add(const SizedBox(width: 8));
      }
    }

    return seats;
  }
}

class _WagonInfo {
  const _WagonInfo(this.name, this.layout, this.totalSeats, this.color);
  final String name, layout;
  final int totalSeats;
  final Color color;
}

class _SeatWidget extends StatelessWidget {
  const _SeatWidget({
    required this.number,
    required this.isTaken,
    required this.isSelected,
    required this.color,
    required this.onTap,
  });

  final int number;
  final bool isTaken, isSelected;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color borderColor;
    Color textColor;

    if (isTaken) {
      bgColor = Colors.grey.shade200;
      borderColor = Colors.grey.shade300;
      textColor = Colors.grey.shade400;
    } else if (isSelected) {
      bgColor = const Color(0xff00875a).withOpacity(0.15);
      borderColor = const Color(0xff00875a);
      textColor = const Color(0xff00875a);
    } else {
      bgColor = color.withOpacity(0.08);
      borderColor = color.withOpacity(0.40);
      textColor = color;
    }

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 48,
        height: 56,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(12),
            bottom: Radius.circular(6),
          ),
          border: Border.all(color: borderColor, width: 2),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            HugeIcon(
              icon: HugeIcons.strokeRoundedChair01,
              color: textColor,
              size: 18,
            ),
            const SizedBox(height: 2),
            Text('$number', style: TextStyle(fontFamily: 'Gilroy', fontSize: 11, fontWeight: FontWeight.w800, color: textColor)),
          ],
        ),
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend(this.label, this.color);
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            border: Border.all(color: color, width: 2),
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: TextStyle(fontFamily: 'Gilroy', fontSize: 12, color: Colors.grey.shade700)),
      ],
    );
  }
}

class _Step4 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xff1946bb).withOpacity(0.10),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const HugeIcon(
                icon: HugeIcons.strokeRoundedCreditCard,
                color: Color(0xff1946bb),
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Töleg maglumatlary', style: TextStyle(fontFamily: 'Gilroy', fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xff0d1e5e))),
                  SizedBox(height: 4),
                  Text('Kart maglumatlaryňyzy giriziň', style: TextStyle(fontFamily: 'Gilroy', fontSize: 13, color: Color(0xff7a8399))),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const TextField(
          decoration: InputDecoration(
            labelText: 'Kart belgisi',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.credit_card),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  labelText: 'MM/YY',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  labelText: 'CVV',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xfff0f8ff),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Jemi töleg:', style: TextStyle(fontFamily: 'Gilroy', fontSize: 16, color: Color(0xff555f7e))),
              Text('126 TMT', style: TextStyle(fontFamily: 'Gilroy', fontSize: 24, fontWeight: FontWeight.w900, color: Color(0xff1946bb))),
            ],
          ),
        ),
      ],
    );
  }
}

class _Step5 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: const BoxDecoration(
            color: Color(0xffe8f8ee),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.check_circle_rounded, size: 50, color: Color(0xff00875a)),
        ),
        const SizedBox(height: 24),
        const Text('Sargyt tassyklandy!', style: TextStyle(fontFamily: 'Gilroy', fontSize: 24, fontWeight: FontWeight.w900, color: Color(0xff0d1e5e))),
        const SizedBox(height: 12),
        Text('Bilediňiz e-poçta iberildi', style: TextStyle(fontFamily: 'Gilroy', fontSize: 15, color: Colors.grey.shade600)),
      ],
    );
  }
}
