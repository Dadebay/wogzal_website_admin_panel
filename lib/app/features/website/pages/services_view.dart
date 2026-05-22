import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sanly_sahypa/app/features/website/widgets/website_navbar.dart';

class ServicesView extends StatefulWidget {
  const ServicesView({super.key});
  @override
  State<ServicesView> createState() => _ServicesViewState();
}

class _ServicesViewState extends State<ServicesView>
    with SingleTickerProviderStateMixin {
  late TabController _tab;
  final _tabs = ['Online hyzmatlar', 'Stansiýa hyzmatlary', 'VIP xizmet'];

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
                            Text('Başlaýja',
                                style: TextStyle(
                                    color: Colors.white.withOpacity(0.7),
                                    fontFamily: 'Gilroy',
                                    fontSize: 13)),
                          ],
                        ),
                        const SizedBox(height: 16),
                        const Text('Hyzmatlar',
                            style: TextStyle(
                              fontFamily: 'Gilroy',
                              fontSize: 38,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                            )),
                        const SizedBox(height: 8),
                        Text('Ýolagçylar üçin hyzmatlar',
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

                  Container(
                    constraints: const BoxConstraints(maxWidth: 1200),
                    padding: const EdgeInsets.all(80),
                    child: SizedBox(
                      height: 600,
                      child: TabBarView(
                        controller: _tab,
                        children: [
                          _buildOnlineTab(),
                          _buildStationTab(),
                          _buildVipTab(),
                        ],
                      ),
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

  Widget _buildOnlineTab() {
    return GridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: 20,
      crossAxisSpacing: 20,
      childAspectRatio: 1.5,
      children: [
        _ServiceCard('Elektron bilet', 'Web we mobil programmadan bilet satyn alyň', Icons.confirmation_number_outlined),
        _ServiceCard('Bilet ýatyrma', 'Onlaýn biletňizi çalt ýatyryň', Icons.cancel_outlined),
        _ServiceCard('Orun saýlamak', 'Öz islän oruňyzy öňünden saýlaň', Icons.event_seat_outlined),
        _ServiceCard('Gatnaw tertibi', 'Real wagt otly maglumatlary', Icons.schedule_outlined),
      ],
    );
  }

  Widget _buildStationTab() {
    return GridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: 20,
      crossAxisSpacing: 20,
      childAspectRatio: 1.5,
      children: [
        _ServiceCard('Garaşýan otag', 'Rahat garaşmak üçin ýörite otaglar', Icons.chair_outlined),
        _ServiceCard('Bagaž hyzmaty', 'Bagajňyzy saklamak we daşamak', Icons.luggage_outlined),
        _ServiceCard('Kafe we restoran', 'Dürli nahar we içgi hyzmatlary', Icons.restaurant_outlined),
        _ServiceCard('Wi-Fi internet', 'Stansiýada mugt internet elýeterliligi', Icons.wifi_outlined),
      ],
    );
  }

  Widget _buildVipTab() {
    return GridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: 20,
      crossAxisSpacing: 20,
      childAspectRatio: 1.5,
      children: [
        _ServiceCard('VIP duralgasy', 'Aýratyn rahat we asuda duralgalar', Icons.airline_seat_flat_outlined),
        _ServiceCard('Premium nahar', 'Professional aşpez taýýarlan naharlar', Icons.room_service_outlined),
        _ServiceCard('Şahsy hyzmatçy', 'Ýol boýy şahsy hyzmat ediş', Icons.support_agent_outlined),
        _ServiceCard('Priýorite münmek', 'Nobatsyz we çalt münmek hyzmaty', Icons.front_hand_outlined),
      ],
    );
  }
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard(this.title, this.desc, this.icon);
  final String title, desc;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xff1946bb).withOpacity(0.08),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: const Color(0xff1946bb), size: 28),
          ),
          const SizedBox(height: 16),
          Text(title,
              style: const TextStyle(
                  fontFamily: 'Gilroy',
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: Color(0xff0d1e5e))),
          const SizedBox(height: 8),
          Text(desc,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                  fontFamily: 'Gilroy',
                  fontSize: 13,
                  height: 1.5,
                  color: Colors.grey.shade600)),
        ],
      ),
    );
  }
}
