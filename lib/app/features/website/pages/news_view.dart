import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sanly_sahypa/app/features/website/widgets/website_navbar.dart';

class NewsView extends StatefulWidget {
  const NewsView({super.key});
  @override
  State<NewsView> createState() => _NewsViewState();
}

class _NewsViewState extends State<NewsView>
    with SingleTickerProviderStateMixin {
  late TabController _tab;
  final _tabs = ['Soňky habarlar', 'Wakalar', 'Bildirişler'];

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
                            Text('Başlaýja',
                                style: TextStyle(
                                    color: Colors.white.withOpacity(0.7),
                                    fontFamily: 'Gilroy',
                                    fontSize: 13)),
                          ],
                        ),
                        const SizedBox(height: 16),
                        const Text('Habarlar',
                            style: TextStyle(
                              fontFamily: 'Gilroy',
                              fontSize: 38,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                            )),
                        const SizedBox(height: 8),
                        Text('Son demirýol habarlary',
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
                  Container(
                    constraints: const BoxConstraints(maxWidth: 1200),
                    padding: const EdgeInsets.all(80),
                    child: SizedBox(
                      height: 700,
                      child: TabBarView(
                        controller: _tab,
                        children: [
                          _buildNewsTab(),
                          _buildEventsTab(),
                          _buildAnnouncementsTab(),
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

  Widget _buildNewsTab() {
    final news = [
      _News('Täze elektrik otly Aşgabat-Mary ugry açyldy', '5 Maý 2026', 'Türkmenistan demirýollary täze elektrik otly hyzmatyna girizdi. Bu otly Aşgabat-Mary aralygyny 3 sagat 40 minutda geçýär we ýolagçylar üçin VIP, biznes we ekonomiki klasslary hödürleýär.'),
      _News('Demirýol ulaglary hasabaty: 2 million ýolagçy', '3 Maý 2026', 'Şu ýylyň başyndan bäri Türkmenistan demirýollary 2 milliondan gowrak ýolagçyny daşady. Bu geçen ýyla görä 15% ösüşi görkezýär.'),
      _News('Daşoguz stansiýasy täzelenmegi tamamlandy', '28 Aprel 2026', 'Daşoguz demirýol stansiýasynyň täzelenmegi tamamlandy. Täze stansiýa häzirki zaman üpjünçilikleri we giň duralgalar bilen enjamlaşdyrylandyr.'),
      _News('Halkara otly güni mynasybetli çäreler', '15 Aprel 2026', 'Türkmenistan demirýollary Halkara otly güni mynasybetli dürli çäreleri gurar. Stansiýalarda aýdym-sazlar we sergi geçiriler.'),
    ];

    return ListView.builder(
      itemCount: news.length,
      itemBuilder: (ctx, i) => _NewsCard(news: news[i]),
    );
  }

  Widget _buildEventsTab() {
    final events = [
      _News('Demirýol işgärleriniň sport ýaryşy', '20 Maý 2026', 'Türkmenistan demirýollarynyň işgärleri üçin ýyllyk sport ýaryşy geçiriler. Ýaryş Aşgabat sport toplumynda bolar.'),
      _News('Täze otly gözleg ulgamy tanyşdyrylyş', '18 Maý 2026', 'Türkmenistan demirýollary täze online bilet gözleg ulgamyny tanyşdyrýar. Bu ulgam ýolagçylara has aňsat we çalt bilet tapmaga mümkinçilik berýär.'),
      _News('Demirýol howpsuzlygy tema boýunça okuw', '10 Maý 2026', 'Türkmenistan demirýollary işgärlerine howpsuzlyk tema boýunça okuw geçirýär. Okuwda häzirki zaman howpsuzlyk ölçegleri öwredilýär.'),
    ];

    return ListView.builder(
      itemCount: events.length,
      itemBuilder: (ctx, i) => _NewsCard(news: events[i]),
    );
  }

  Widget _buildAnnouncementsTab() {
    final announcements = [
      _News('Tomus möwsüminde goşmaça otlylar', '7 Maý 2026', 'Tomus möwsüminde syýahatçylaryň köp bolmagy sebäpli Türkmenistan demirýollary goşmaça otlylar goýar. Goşmaça otlylar ähli esasy ugurlarda işler.'),
      _News('Bilet bahalarynda üýtgeşmeler', '1 Maý 2026', 'Maý aýyndan başlap bilet bahalary täzelenýär. VIP we biznes klasslarda 10% arzanladyş hödürlenýär.'),
      _News('Täze mobil programma elýeterli', '25 Aprel 2026', 'Türkmenistan demirýollarynyň täze mobil programmasy indi App Store we Google Play-da elýeterlidir. Programma bilet satyn almak we gatnaw tertibini görmek üçin amatly.'),
    ];

    return ListView.builder(
      itemCount: announcements.length,
      itemBuilder: (ctx, i) => _NewsCard(news: announcements[i]),
    );
  }
}

class _News {
  const _News(this.title, this.date, this.content);
  final String title, date, content;
}

class _NewsCard extends StatelessWidget {
  const _NewsCard({required this.news});
  final _News news;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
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
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xff1946bb).withOpacity(0.08),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(news.date,
                    style: const TextStyle(
                        fontFamily: 'Gilroy',
                        fontWeight: FontWeight.w700,
                        fontSize: 11,
                        color: Color(0xff1946bb))),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(news.title,
              style: const TextStyle(
                  fontFamily: 'Gilroy',
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: Color(0xff0d1e5e))),
          const SizedBox(height: 8),
          Text(news.content,
              style: TextStyle(
                  fontFamily: 'Gilroy',
                  fontSize: 14,
                  height: 1.6,
                  color: Colors.grey.shade700)),
        ],
      ),
    );
  }
}
