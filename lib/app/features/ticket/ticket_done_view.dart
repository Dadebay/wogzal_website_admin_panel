import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sanly_sahypa/app/core/routes/app_routes.dart';
import 'package:sanly_sahypa/app/core/services/pdf_service.dart';
import 'package:sanly_sahypa/app/features/website/views/ai_ticket_chat_view.dart';

class TicketDoneView extends StatelessWidget {
  const TicketDoneView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff0f4ff),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Success badge
              Container(
                width: 100,
                height: 100,
                decoration: const BoxDecoration(
                  color: Color(0xffe8f8ee),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_circle_rounded, size: 60, color: Color(0xff00875a)),
              ),
              const SizedBox(height: 32),
              const Text('Bilet üstünlikli satyn alyndy!', style: TextStyle(fontFamily: 'Gilroy', fontSize: 32, fontWeight: FontWeight.w900, color: Color(0xff0d1e5e))),
              const SizedBox(height: 12),
              const Text('Bilediňiz e-poçta iberildi', style: TextStyle(fontFamily: 'Gilroy', fontSize: 16, color: Color(0xff8892b0))),
              const SizedBox(height: 48),

              // Ticket card with QR
              Container(
                constraints: const BoxConstraints(maxWidth: 500),
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.10),
                      blurRadius: 40,
                      offset: const Offset(0, 20),
                    )
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xff1946bb).withOpacity(0.08),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text('T-001', style: TextStyle(fontFamily: 'Gilroy', fontWeight: FontWeight.w800, fontSize: 14, color: Color(0xff1946bb))),
                        ),
                        const Spacer(),
                        const Text('10 Maý, 2026', style: TextStyle(fontFamily: 'Gilroy', fontSize: 13, color: Color(0xff8892b0))),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('06:00', style: TextStyle(fontFamily: 'Gilroy', fontWeight: FontWeight.w800, fontSize: 28, color: Color(0xff0d1e5e))),
                            Text('Aşgabat', style: const TextStyle(fontFamily: 'Gilroy', fontSize: 14, color: Color(0xff8892b0))),
                          ],
                        ),
                        const Spacer(),
                        const Icon(Icons.train_rounded, size: 28, color: Color(0xff1946bb)),
                        const Spacer(),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            const Text('09:40', style: TextStyle(fontFamily: 'Gilroy', fontWeight: FontWeight.w800, fontSize: 28, color: Color(0xff0d1e5e))),
                            Text('Mary', style: const TextStyle(fontFamily: 'Gilroy', fontSize: 14, color: Color(0xff8892b0))),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    const Divider(color: Color(0xffe8ecf4)),
                    const SizedBox(height: 24),
                    // QR Code (fake)
                    Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        color: const Color(0xfff3f4f6),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Center(
                        child: Icon(Icons.qr_code_2_rounded, size: 140, color: Color(0xff0d1e5e)),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text('Bilet kody: WGZ-2026-001234', style: TextStyle(fontFamily: 'Gilroy', fontSize: 13, color: Color(0xff8892b0))),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Action buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  OutlinedButton.icon(
                    onPressed: () async {
                      await PdfService.generateAndDownloadTicketPdf(
                        trainId: 'T-001',
                        fromCity: 'Aşgabat',
                        toCity: 'Mary',
                        departTime: '06:00',
                        arrivalTime: '09:40',
                        date: '10 Maý, 2026',
                        ticketCode: 'WGZ-2026-001234',
                        qrCodeData: 'WGZ-2026-001234',
                      );
                    },
                    icon: const Icon(Icons.file_download_outlined, size: 18),
                    label: const Text('PDF göçür', style: TextStyle(fontFamily: 'Gilroy', fontWeight: FontWeight.w700)),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                      side: const BorderSide(color: Color(0xff1946bb)),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton(
                    onPressed: () => Get.offAllNamed(AppRoutes.website),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff1946bb),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      elevation: 0,
                    ),
                    child: const Text('Başlaýja git', style: TextStyle(fontFamily: 'Gilroy', fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // AI Chat button
              ElevatedButton.icon(
                onPressed: () => Get.to(const AiTicketChatView()),
                icon: const Icon(Icons.smart_toy_rounded, size: 18),
                label: const Text('AI bilen bilet satyn al', style: TextStyle(fontFamily: 'Gilroy', fontWeight: FontWeight.w700)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff7b2cbf),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
