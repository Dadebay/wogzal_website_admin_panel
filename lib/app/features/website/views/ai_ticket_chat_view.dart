import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sanly_sahypa/app/core/routes/app_routes.dart';
import 'package:sanly_sahypa/app/core/services/gemini_ai_service.dart';

class AiTicketChatView extends StatefulWidget {
  const AiTicketChatView({super.key});

  @override
  State<AiTicketChatView> createState() => _AiTicketChatViewState();
}

class _AiTicketChatViewState extends State<AiTicketChatView> {
  final TextEditingController _messageCtrl = TextEditingController();
  final List<_Message> _messages = [];
  final ScrollController _scrollCtrl = ScrollController();
  bool _isLoading = false;
  _AiCategory? _selectedCategory;
  late GeminiAiService _aiService;

  @override
  void initState() {
    super.initState();
    _aiService = GeminiAiService();
    // Initial greeting
    _messages.add(
      _Message(
        text: 'Salam! Men AI kömekçi. Ilki kategori saýlaň: Bilet satyn al, sorag soraň ýa-da maglumat alyň.',
        isAi: true,
      ),
    );
  }

  @override
  void dispose() {
    _messageCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  Future<void> _sendMessage() async {
    final text = _messageCtrl.text.trim();
    if (text.isEmpty || _isLoading) return;

    if (_selectedCategory == null) {
      setState(() {
        _messages.add(_Message(text: text, isAi: false));
        _messages.add(
          _Message(
            text: 'Ilki kategori saýlaň. Mysal: "Bilet satyn al".',
            isAi: true,
          ),
        );
      });
      _messageCtrl.clear();
      _scrollToBottom();
      return;
    }

    _messageCtrl.clear();
    setState(() {
      _messages.add(_Message(text: text, isAi: false));
      _isLoading = true;
    });
    _scrollToBottom();

    try {
      late final String response;
      switch (_selectedCategory!) {
        case _AiCategory.buyTicket:
          response = await _aiService.generateTicketAssistant(
            userMessage: text,
          );
        case _AiCategory.askQuestion:
          response = await _aiService.chat(
            'WOGZAL ýolagçy hyzmatlary boýunça sorag: $text',
          );
        case _AiCategory.ticketInfo:
          response = await _aiService.chat(
            'Bilet maglumatlary we düzgünler boýunça sorag: $text',
          );
      }

      setState(() {
        _messages.add(_Message(text: response, isAi: true));
        _isLoading = false;
      });
      _scrollToBottom();
    } catch (e) {
      setState(() {
        _messages.add(
          _Message(
            text: 'Näsazlyk: ${e.toString()}',
            isAi: true,
          ),
        );
        _isLoading = false;
      });
    }
  }

  Future<void> _selectCategory(_AiCategory category) async {
    if (_isLoading) return;

    setState(() {
      _selectedCategory = category;
    });

    final label = _categoryLabel(category);
    _messages.add(_Message(text: label, isAi: false));

    setState(() {
      _isLoading = true;
    });
    _scrollToBottom();

    try {
      late final String response;
      switch (category) {
        case _AiCategory.buyTicket:
          response = await _aiService.generateTicketAssistant(
            userMessage: 'Men bilet satyn almak isleýärin. Menden gerekli maglumatlary sorap başla.',
          );
        case _AiCategory.askQuestion:
          response = await _aiService.chat(
            'Müşteri WOGZAL hyzmatlary boýunça sorag-jogap režimini saýlady. Gysga ýol görkeziji ber.',
          );
        case _AiCategory.ticketInfo:
          response = await _aiService.chat(
            'Müşteri bilet maglumatlary kategoriýasyny saýlady. Bilet, töleg we yzyna gaýtarmak boýunça kömek et.',
          );
      }

      setState(() {
        _messages.add(_Message(text: response, isAi: true));
        _isLoading = false;
      });
      _scrollToBottom();
    } catch (e) {
      setState(() {
        _messages.add(_Message(text: 'Näsazlyk: ${e.toString()}', isAi: true));
        _isLoading = false;
      });
    }
  }

  String _categoryLabel(_AiCategory category) {
    switch (category) {
      case _AiCategory.buyTicket:
        return 'Bilet satyn al';
      case _AiCategory.askQuestion:
        return 'Sorag sora';
      case _AiCategory.ticketInfo:
        return 'Bilet maglumatlary';
    }
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      _scrollCtrl.animateTo(
        _scrollCtrl.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff0f4ff),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Bilet Satyn Almak AI',
          style: TextStyle(
            fontFamily: 'Gilroy',
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Color(0xff0d1e5e),
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Color(0xff0d1e5e)),
          onPressed: () => Get.back(),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _CategoryChip(
                  label: 'Bilet satyn al',
                  icon: Icons.confirmation_number_rounded,
                  isSelected: _selectedCategory == _AiCategory.buyTicket,
                  onTap: () => _selectCategory(_AiCategory.buyTicket),
                ),
                _CategoryChip(
                  label: 'Sorag sora',
                  icon: Icons.quiz_rounded,
                  isSelected: _selectedCategory == _AiCategory.askQuestion,
                  onTap: () => _selectCategory(_AiCategory.askQuestion),
                ),
                _CategoryChip(
                  label: 'Bilet maglumatlary',
                  icon: Icons.info_outline_rounded,
                  isSelected: _selectedCategory == _AiCategory.ticketInfo,
                  onTap: () => _selectCategory(_AiCategory.ticketInfo),
                ),
              ],
            ),
          ),

          if (_selectedCategory == _AiCategory.buyTicket)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: OutlinedButton.icon(
                  onPressed: () => Get.toNamed(AppRoutes.ticketBooking),
                  icon: const Icon(Icons.shopping_cart_checkout_rounded, size: 18),
                  label: const Text(
                    'Bileti satyn almak sahypasyna geç',
                    style: TextStyle(
                      fontFamily: 'Gilroy',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),

          // Messages
          Expanded(
            child: ListView.builder(
              controller: _scrollCtrl,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length + (_isLoading ? 1 : 0),
              itemBuilder: (ctx, i) {
                if (i == _messages.length) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 40,
                          height: 40,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: const Color(0xff1946bb),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Center(
                              child: SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'Düşünüp durýan...',
                          style: TextStyle(
                            fontFamily: 'Gilroy',
                            fontSize: 13,
                            fontStyle: FontStyle.italic,
                            color: Color(0xff8892b0),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                final msg = _messages[i];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    mainAxisAlignment: msg.isAi ? MainAxisAlignment.start : MainAxisAlignment.end,
                    children: [
                      if (msg.isAi)
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: const Color(0xff1946bb),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Icon(Icons.android_rounded, color: Colors.white, size: 20),
                        ),
                      const SizedBox(width: 12),
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: msg.isAi ? Colors.white : const Color(0xff1946bb),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Text(
                            msg.text,
                            style: TextStyle(
                              fontFamily: 'Gilroy',
                              fontSize: 13,
                              color: msg.isAi ? const Color(0xff0d1e5e) : Colors.white,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ),
                      if (!msg.isAi) const SizedBox(width: 12),
                      if (!msg.isAi)
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: const Color(0xff1946bb).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Icon(Icons.person_rounded, color: Color(0xff1946bb), size: 20),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),

          // Input
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(
                  color: const Color(0xffe5e7eb),
                  width: 1,
                ),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageCtrl,
                    enabled: !_isLoading,
                    decoration: InputDecoration(
                      hintText: 'Sorawyñyzy ýazyň...',
                      hintStyle: const TextStyle(
                        fontFamily: 'Gilroy',
                        fontSize: 13,
                        color: Color(0xff8892b0),
                      ),
                      filled: true,
                      fillColor: const Color(0xfff0f4ff),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xff1946bb),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.send_rounded, color: Colors.white, size: 20),
                    onPressed: _isLoading ? null : _sendMessage,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Message {
  final String text;
  final bool isAi;

  _Message({required this.text, required this.isAi});
}

enum _AiCategory {
  buyTicket,
  askQuestion,
  ticketInfo,
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xff1946bb) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xff1946bb) : const Color(0xffd9dfed),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16,
              color: isSelected ? Colors.white : const Color(0xff1946bb),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Gilroy',
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: isSelected ? Colors.white : const Color(0xff0d1e5e),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
