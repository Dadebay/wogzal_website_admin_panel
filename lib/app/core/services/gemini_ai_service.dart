import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:sanly_sahypa/app/core/config/app_config.dart';

class GeminiAiService {
  late GenerativeModel? _model;
  bool _isDemoMode = false;
  late String _usedModel;

  GeminiAiService() {
    if (AppConfig.geminiApiKey.isEmpty) {
      throw Exception(
        'Gemini API key henüz goýulmady. GEMINI_API_KEY environment variable-a goýuň.',
      );
    }

    print('🔑 Initializing Gemini with API key: ${AppConfig.geminiApiKey.substring(0, 10)}...');

    // Try multiple models
    final modelsToTry = [
      'gemini-1.5-flash',
      'gemini-pro',
      'gemini-1.5-pro',
      'gemini-1.5-pro-latest',
    ];

    for (final modelName in modelsToTry) {
      try {
        print('🔄 Trying model: $modelName');
        _model = GenerativeModel(
          model: modelName,
          apiKey: AppConfig.geminiApiKey,
        );
        _usedModel = modelName;
        _isDemoMode = false;
        print('✅ Gemini initialized with model: $modelName');
        return;
      } catch (e) {
        print('⚠️ Model $modelName failed: $e');
      }
    }

    // If all models fail, use demo mode
    print('❌ All models failed');
    print('🎭 Switching to DEMO MODE - responses are simulated');
    _isDemoMode = true;
    _model = null;
    _usedModel = 'demo';
  }

  Future<String> chat(String userMessage) async {
    if (_isDemoMode) {
      print('🎭 DEMO MODE: Returning simulated response');
      await Future.delayed(const Duration(milliseconds: 800));
      return 'Bu demo rejimde çalışan yanıttır. Gerçek API key ile tam işlevli olacak. Sorawyňyzy: "$userMessage"';
    }

    try {
      print('📨 Chat request with model $_usedModel: $userMessage');
      final content = [
        Content.text(userMessage),
      ];

      final response = await _model!.generateContent(content);
      print('📨 Chat response: ${response.text}');

      return response.text ?? 'Jogap alynmady.';
    } catch (e, st) {
      print('❌ Chat error: $e');
      print('Stack: $st');

      // If API key is invalid, switch to demo mode
      if (e.toString().contains('API key') || e.toString().contains('invalid')) {
        print('🎭 API key invalid, switching to DEMO MODE');
        _isDemoMode = true;
        return "Demo rejimde. Gerçek API key'i app_config.dart'a goý.";
      }

      return 'Näsazlyk: ${e.toString()}';
    }
  }

  Future<String> generateTicketAssistant({
    required String userMessage,
  }) async {
    if (_isDemoMode) {
      print('🎭 DEMO MODE: Returning simulated ticket assistant response');
      await Future.delayed(const Duration(milliseconds: 800));
      return '''Demo rejimde test ediliyor.

Merhamet, aşakdaky maglumatlar gerekli:
1. Başlangyç şäher (mysal: Aşgabat)
2. Hedef şäher (mysal: Mary)
3. Sene (mysal: 10.05.2026)
4. Bilet synpy (1-nji synp / 2-nji synp / VIP)
5. Ýolagçy sany

Gerçek API key bilen tam işlevli chat habar bererdir.''';
    }

    final systemPrompt = '''Siz Wogzal bilet satyn almak asystany. Müşteriden aşakdaky 
    maglumatlar soralý:
    1. Başlap stadt
    2. Gelşe stadt
    3. Aýtlamak sene
    4. Bilet synpy (1-nji synp/2-nji synp/VIP)
    5. Ýolagçy sany
    
    Hemme maglumat alandan soň, bilet gymmeti hisapla we satyn almagy teklip et.
    Türkmen dilinde jogap ber.''';

    try {
      print('🎫 Ticket assistant request with model $_usedModel: $userMessage');
      final content = [
        Content.text('$systemPrompt\n\nMüşteri: $userMessage'),
      ];

      final response = await _model!.generateContent(content);
      print('🎫 Ticket assistant response: ${response.text}');

      return response.text ?? 'Jogap alynmady.';
    } catch (e, st) {
      print('❌ Ticket assistant error: $e');
      print('Stack: $st');

      // If API key is invalid, switch to demo mode
      if (e.toString().contains('API key') || e.toString().contains('invalid')) {
        print('🎭 API key invalid, switching to DEMO MODE');
        _isDemoMode = true;
        return """Demo rejimde. Gerçek API key'i app_config.dart'a goý.

Merhamet, aşakdaky maglumatlar gerekli:
1. Başlangyç şäher
2. Hedef şäher
3. Sene""";
      }

      return 'Näsazlyk: ${e.toString()}';
    }
  }
}
