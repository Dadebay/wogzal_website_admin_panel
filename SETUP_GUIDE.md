# Wogzal - AI Bilet Satyn Almak Gumalygynyň Gerileme Gollanmagy

## 1. PDF Generator bilen Bilet Göçürmek

Bilet PDF-e çekilýär we sanlysahypa2.png logo bilen birleşdirilýär.

### Setup
- `pdf` we `qr_flutter` paketler esgisi `pubspec.yaml`-da bardy
- `assets/image/sanlysahypa2.png` orunda bolmaly

### Ulanmak
```dart
import 'package:sanly_sahypa/app/core/services/pdf_service.dart';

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
```

## 2. Gemini API Entegrasion

### Setup:

**Adym 1: Google Cloud Console-da API açyň**
1. https://console.cloud.google.com/ git
2. "Generative AI API"-ni açyň
3. API key döredip alyň

**Adym 2: Environment variable-a goýuň**

Development üzünde:
```bash
export GEMINI_API_KEY=your_actual_key_here
flutter build web --release --web-renderer html --dart-define=GEMINI_API_KEY=$GEMINI_API_KEY
```

Alternatiw (direct):
```bash
flutter build web --release --web-renderer html --dart-define=GEMINI_API_KEY=sk-...
```

Production-da:
- `.env` file-yna goýuň we backend'den okaň
- Docker environment variable-syna goýuň
- Kubernetes secret-yna goýuň

### Ulanmak
```dart
import 'package:sanly_sahypa/app/core/services/gemini_ai_service.dart';

final aiService = GeminiAiService();
final response = await aiService.generateTicketAssistant(
  userMessage: 'Aşgabat'dan Mary'ä bilet alyp bitmek isleýin',
);
```

## 3. AI Bilet Satyn Almak Çat

Müşteri bilen suhbetleşmäge başla:

```dart
import 'package:sanly_sahypa/app/features/website/views/ai_ticket_chat_view.dart';

Get.to(const AiTicketChatView());
```

### AI suhbetleşme akyşy:
1. AI müşteriden başlamap stadtynyň atyny sorar
2. Gelşe stadtynyň atyny sorar
3. Aýtlamak seneni sorar
4. Bilet synpyny sorar
5. Ýolagçy sanyny sorar
6. Gymmeti hasap edip, satyn almagy teklip eder

## 4. Towlamak

Hemme şeyler:
```bash
flutter build web --release --base-href /wagon/ --web-renderer html --dart-define=GEMINI_API_KEY=your_key_here
```

Produksion-da:
1. `build/web/` klassörini serverä ýükleň
2. GEMINI_API_KEY environment variable-yna gözeg salasyn
3. Nginx/Apache-ny `/wagon/` pathuna hýzmatlandyrmaç sazlayň

## 5. Näsazlyk Deşelme

### "Gemini API key henüz goýulmady" säwdisiň
- GEMINI_API_KEY environment variable-yna API key-i goýuň
- Build-i täzele

### PDF göçürmä işlemese
- `sanlysahypa2.png` `assets/image/` papkasynda bar/bar däl tekleme
- `printing` paketiniň webi goldady (Android/iOS-da işleýär)

### AI jogap bermeýär
- API key-i häzirlikki zat gunaýan ekeňiz
- Network bağlantysynyň bar/bar däl tekleme
- Console'da error-lary barla

## 6. Konfigurasiýa Faýllary

- `lib/app/core/config/app_config.dart`: Ähli konfigurasiýa
- `lib/app/core/services/gemini_ai_service.dart`: AI hizmeti
- `lib/app/core/services/pdf_service.dart`: PDF hizmeti
- `lib/app/features/website/views/ai_ticket_chat_view.dart`: AI chat UI

## 7. Geljekki Melimeler

- [ ] QR code generation üstünleştirmek (dynamic QR)
- [ ] Payment gateway entegrasion
- [ ] Email notification üstünleştirmek
- [ ] Multi-language AI support
- [ ] Ticket history we redownload
- [ ] SMS notification

Doly gollanma üzünde:
- Google Generative AI docs: https://ai.google.dev/
- Flutter PDF: https://pub.dev/packages/pdf
- QR Flutter: https://pub.dev/packages/qr_flutter
