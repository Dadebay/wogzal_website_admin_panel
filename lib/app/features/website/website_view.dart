import 'package:flutter/material.dart';
import 'package:sanly_sahypa/app/features/website/widgets/banner_strip.dart';
import 'package:sanly_sahypa/app/features/website/widgets/hero_section.dart';
import 'package:sanly_sahypa/app/features/website/widgets/info_grid_section.dart';
import 'package:sanly_sahypa/app/features/website/widgets/vip_section.dart';
import 'package:sanly_sahypa/app/features/website/widgets/website_footer.dart';
import 'package:sanly_sahypa/app/features/website/widgets/website_navbar.dart';

class WebsiteView extends StatefulWidget {
  const WebsiteView({super.key});

  @override
  State<WebsiteView> createState() => _WebsiteViewState();
}

class _WebsiteViewState extends State<WebsiteView> {
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            const WebsiteNavbar(),
            const HeroSection(),
            VipSection(scrollController: _scrollController),
            const InfoGridSection(),
            BannerStrip(scrollController: _scrollController),
            const WebsiteFooter(),
          ],
        ),
      ),
    );
  }
}
