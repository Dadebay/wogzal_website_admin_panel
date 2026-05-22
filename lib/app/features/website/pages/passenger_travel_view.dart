import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sanly_sahypa/app/features/website/widgets/website_navbar.dart';

class PassengerTravelView extends StatefulWidget {
  const PassengerTravelView({super.key});
  @override
  State<PassengerTravelView> createState() => _PassengerTravelViewState();
}

class _PassengerTravelViewState extends State<PassengerTravelView>
    with SingleTickerProviderStateMixin {
  late TabController _tab;
  final _tabs = ['Bilet satyn al', 'Söwda şertleri', 'Köplenç berilýän soraglar'];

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
                        const Text('Ýolagçy Gatnawy',
                            style: TextStyle(
                              fontFamily: 'Gilroy',
                              fontSize: 38,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                            )),
                        const SizedBox(height: 8),
                        Text('Bilet we syýahat maglumatlary',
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
                    constraints: const BoxConstraints(maxWidth: 1000),
                    padding: const EdgeInsets.all(80),
                    child: SizedBox(
                      height: 700,
                      child: TabBarView(
                        controller: _tab,
                        children: [
                          _buildTicketTab(),
                          _buildTermsTab(),
                          _buildFaqTab(),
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

  Widget _buildTicketTab() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _InfoCard(
            title: 'Online bilet satyn almak',
            items: [
              'Web sahypamyzdan ýa-da mobil programmadan bilet satyn alyp bilersiňiz',
              'Bilet satyn almak üçin şahsy maglumatlaryňyzy we telefon belgiňizi giriziň',
              'Töleg kart ýa-da bank göçürmesi arkaly amala aşyrylýar',
              'Bilet e-poçta we SMS arkaly iberilýär',
            ],
          ),
          const SizedBox(height: 20),
          _InfoCard(
            title: 'Kassadan bilet almak',
            items: [
              'Ähli esasy stansiýalarda bilet kassalar bar',
              'Kassa iş wagty: 08:00 - 20:00',
              'Nagtlaýyn we kartoçka töleg kabul edilýär',
              'Şahsyýetnamaňyzy getirmegi ýatdan çykarmaň',
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTermsTab() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _InfoCard(
            title: 'Umumy şertler',
            items: [
              'Bilet satyn alanyňyzdan soň 2 sagadyň içinde mugt ýatyryp bilersiňiz',
              'Otly gitmezden 24 sagat ozal ýatyrmak üçin 10% töleg tutulýar',
              'Çagalar üçin (3-12 ýaş) 50% arzanladyş bar',
              '3 ýaşa çenli çagalar üçin bilet mugt (orun almasa)',
            ],
          ),
          const SizedBox(height: 20),
          _InfoCard(
            title: 'Bagaž düzgünleri',
            items: [
              'Her ýolagçy 30 kg çenli bagaž alyp gidip biler',
              'El sumkasy 10 kg çenli',
              'Artykmaç bagaž üçin goşmaça töleg alynýar',
              'Howply we gadagan edilen zatlar kabul edilmeýär',
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFaqTab() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _FaqCard(
            question: 'Biletimi nädip ýatyryp bilerin?',
            answer: 'Biletňizi web sahypamyzdan "Meniň biletlerim" bölüminden ýa-da telefon belgimiz arkaly habar bermek bilen ýatyryp bilersiňiz.',
          ),
          _FaqCard(
            question: 'Otlyda Wi-Fi barmy?',
            answer: 'Hawa, ähli täze elektrik otlylarda mugt Wi-Fi hyzmaty bar. Biznes we VIP klasslarda has çalt internet tizligi hödürlenýär.',
          ),
          _FaqCard(
            question: 'Haýwan alyp gidip bilerinmi?',
            answer: 'Kiçi haýwanlary (10 kg çenli) ýörite sumkada alyp gidip bilersiňiz. Uly haýwanlar üçin bagaž wagonynda aýratyn şertler bar.',
          ),
          _FaqCard(
            question: 'Otlyda nahar barmy?',
            answer: 'Uzak aralyk otlylarda restaurant wagony bar. VIP klasda nahar bilete goşulýar. Beýleki klasslarda menýudan sargyt edip bilersiňiz.',
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.title, required this.items});
  final String title;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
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
          Text(title,
              style: const TextStyle(
                  fontFamily: 'Gilroy',
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: Color(0xff0d1e5e))),
          const SizedBox(height: 16),
          ...items.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 6),
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: Color(0xff1946bb),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(item,
                      style: TextStyle(
                          fontFamily: 'Gilroy',
                          fontSize: 14,
                          height: 1.6,
                          color: Colors.grey.shade700)),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }
}

class _FaqCard extends StatelessWidget {
  const _FaqCard({required this.question, required this.answer});
  final String question, answer;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(question,
              style: const TextStyle(
                  fontFamily: 'Gilroy',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff0d1e5e))),
          const SizedBox(height: 8),
          Text(answer,
              style: TextStyle(
                  fontFamily: 'Gilroy',
                  fontSize: 14,
                  height: 1.5,
                  color: Colors.grey.shade600)),
        ],
      ),
    );
  }
}
