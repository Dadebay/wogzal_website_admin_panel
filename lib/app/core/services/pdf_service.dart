import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:qr_flutter/qr_flutter.dart';

class PdfService {
  static Future<void> generateAndDownloadTicketPdf({
    required String trainId,
    required String fromCity,
    required String toCity,
    required String departTime,
    required String arrivalTime,
    required String date,
    required String ticketCode,
    required String qrCodeData,
  }) async {
    final pdf = pw.Document();

    // Embed Gilroy so PDF can render Turkmen/Turkish Unicode characters.
    final regularFont = pw.Font.ttf(
      await rootBundle.load('assets/fonts/Gilroy-Regular.ttf'),
    );
    final mediumFont = pw.Font.ttf(
      await rootBundle.load('assets/fonts/Gilroy-Medium.ttf'),
    );
    final boldFont = pw.Font.ttf(
      await rootBundle.load('assets/fonts/Gilroy-Bold.ttf'),
    );

    // Load logo
    final ByteData logoData = await rootBundle.load('assets/image/sanlysahypa2.png');
    final Uint8List logoBytes = logoData.buffer.asUint8List();
    final image = pw.MemoryImage(logoBytes);

    // Generate QR code
    final qrImage = await _generateQrCode(qrCodeData);

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        theme: pw.ThemeData.withFont(
          base: regularFont,
          bold: boldFont,
          italic: mediumFont,
          boldItalic: boldFont,
          fontFallback: [regularFont, mediumFont, boldFont],
        ),
        build: (pw.Context context) {
          return pw.Column(
            children: [
              // Header with logo
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Image(image, width: 100, height: 100),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text(
                        'WOGZAL',
                        style: pw.TextStyle(
                          fontSize: 28,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColor.fromInt(0xff1946bb),
                        ),
                      ),
                      pw.Text(
                        'Admin Panel',
                        style: pw.TextStyle(
                          fontSize: 12,
                          color: PdfColor.fromInt(0xff8892b0),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              pw.SizedBox(height: 20),

              // Title
              pw.Text(
                'Bilet',
                style: pw.TextStyle(
                  fontSize: 32,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColor.fromInt(0xff0d1e5e),
                ),
              ),
              pw.SizedBox(height: 10),
              pw.Text(
                date,
                style: const pw.TextStyle(
                  fontSize: 12,
                  color: PdfColors.grey500,
                ),
              ),
              pw.SizedBox(height: 30),

              // Train info
              pw.Container(
                padding: const pw.EdgeInsets.all(20),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(
                    color: PdfColor.fromInt(0xffe8ecf4),
                    width: 1,
                  ),
                  borderRadius: const pw.BorderRadius.all(pw.Radius.circular(12)),
                ),
                child: pw.Column(
                  children: [
                    // Train ID
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text(
                          trainId,
                          style: pw.TextStyle(
                            fontSize: 16,
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColor.fromInt(0xff1946bb),
                          ),
                        ),
                        pw.Text(
                          ticketCode,
                          style: const pw.TextStyle(
                            fontSize: 12,
                            color: PdfColors.grey500,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 20),

                    // Route
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              departTime,
                              style: pw.TextStyle(
                                fontSize: 24,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColor.fromInt(0xff0d1e5e),
                              ),
                            ),
                            pw.Text(
                              fromCity,
                              style: const pw.TextStyle(
                                fontSize: 12,
                                color: PdfColors.grey500,
                              ),
                            ),
                          ],
                        ),
                        pw.Text('->', style: const pw.TextStyle(fontSize: 20)),
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.end,
                          children: [
                            pw.Text(
                              arrivalTime,
                              style: pw.TextStyle(
                                fontSize: 24,
                                fontWeight: pw.FontWeight.bold,
                                color: PdfColor.fromInt(0xff0d1e5e),
                              ),
                            ),
                            pw.Text(
                              toCity,
                              style: const pw.TextStyle(
                                fontSize: 12,
                                color: PdfColors.grey500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              pw.SizedBox(height: 30),

              // QR Code
              pw.Center(
                child: pw.Container(
                  width: 200,
                  height: 200,
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(
                      color: PdfColor.fromInt(0xffe8ecf4),
                      width: 1,
                    ),
                    borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
                  ),
                  child: pw.Image(qrImage, fit: pw.BoxFit.contain),
                ),
              ),
              pw.SizedBox(height: 16),
              pw.Center(
                child: pw.Text(
                  'Bilet kody: $ticketCode',
                  style: const pw.TextStyle(
                    fontSize: 12,
                    color: PdfColors.grey500,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );

    // Download or print
    await Printing.sharePdf(
      bytes: await pdf.save(),
      filename: 'bilet_$ticketCode.pdf',
    );
  }

  static Future<pw.MemoryImage> _generateQrCode(String data) async {
    final qrImage = await QrPainter(
      data: data,
      version: QrVersions.auto,
      gapless: true,
    ).toImageData(200);

    return pw.MemoryImage(
      qrImage!.buffer.asUint8List(),
    );
  }
}
