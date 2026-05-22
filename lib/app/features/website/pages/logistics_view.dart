import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sanly_sahypa/app/features/website/widgets/website_navbar.dart';

class LogisticsView extends StatefulWidget {
  const LogisticsView({super.key});
  @override
  State<LogisticsView> createState() => _LogisticsViewState();
}

class _LogisticsViewState extends State<LogisticsView>
    with SingleTickerProviderStateMixin {
  late TabController _tab;
  final _tabs = ['Ýük daşamagy', 'Konteyner daşawy', 'Ýörite hyzmatlar'];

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
                        const Text('Logistika',
                            style: TextStyle(
                              fontFamily: 'Gilroy',
                              fontSize: 38,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                            )),
                        const SizedBox(height: 8),
                        Text('Ýük daşamak hyzmatlary',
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
                          _buildCargoTab(),
                          _buildContainerTab(),
                          _buildSpecialTab(),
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

  Widget _buildCargoTab() {
    return GridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: 20,
      crossAxisSpacing: 20,
      childAspectRatio: 1.5,
      children: [
        _ServiceCard('Umumy ýükler', 'Gurluşyk materiallary, azyk önümleri, senagat harytlary', Icons.inventory_2_outlined),
        _ServiceCard('Howply ýükler', 'Aýratyn şertlerde daşalýan himiki we howply materiallar', Icons.warning_amber_outlined),
        _ServiceCard('Galan ýükler', 'Temperaturaly daşamaly azyk önümleri we derman serişdeleri', Icons.ac_unit_outlined),
        _ServiceCard('Agyr ýükler', 'Iri ölçegli we agyr senagat enjamlary', Icons.precision_manufacturing_outlined),
      ],
    );
  }

  Widget _buildContainerTab() {
    return GridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: 20,
      crossAxisSpacing: 20,
      childAspectRatio: 1.5,
      children: [
        _ServiceCard('20-futlyk konteyner', 'Standart ýük daşamak üçin, 20 tonna göterim', Icons.view_agenda_outlined),
        _ServiceCard('40-futlyk konteyner', 'Uly ýükler üçin, 30 tonna göterim', Icons.view_column_outlined),
        _ServiceCard('Sowadyjy konteyner', 'Galan önümler üçin -25°C / +25°C', Icons.kitchen_outlined),
        _ServiceCard('Açyk platforma', 'Daşary çykan ýükler üçin ýörite platforma', Icons.table_chart_outlined),
      ],
    );
  }

  Widget _buildSpecialTab() {
    return GridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: 20,
      crossAxisSpacing: 20,
      childAspectRatio: 1.5,
      children: [
        _ServiceCard('Ekspress daşamak', '24-48 sagadyň içinde gyssagly ýetiriş', Icons.speed_outlined),
        _ServiceCard('Gözegçilik hyzmaty', 'Ýüküň ýol boýy real wagt gözegçiligi', Icons.track_changes_outlined),
        _ServiceCard('Gaplaýyş hyzmaty', 'Professional gaplama we berkitme hyzmatlary', Icons.category_outlined),
        _ServiceCard('Ätiýaçlandyryş', 'Doly ätiýaçlandyryş hyzmat paketi', Icons.shield_outlined),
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
