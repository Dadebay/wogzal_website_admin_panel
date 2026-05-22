import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sanly_sahypa/app/core/routes/app_routes.dart';
import 'package:sanly_sahypa/app/core/services/gemini_ai_service.dart';

class AiSupportDrawer extends StatefulWidget {
  const AiSupportDrawer({super.key});

  @override
  State<AiSupportDrawer> createState() => _AiSupportDrawerState();
}

class _AiSupportDrawerState extends State<AiSupportDrawer> {
  final TextEditingController _messageCtrl = TextEditingController();
  final List<_Message> _messages = [];
  final ScrollController _scrollCtrl = ScrollController();
  bool _isLoading = false;
  _AiCategory? _selectedCategory;
  late GeminiAiService _aiService;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    try {
      _aiService = GeminiAiService();
      _messages.add(
        _Message(
          text: 'Salam! 👋 Men AI kömekçi. Ilki kategori saýlaň:',
          isAi: true,
        ),
      );
    } catch (e, st) {
      print('❌ AI SERVICE INIT ERROR: $e');
      print('Stack trace: $st');
      _errorMessage = 'API key konfigurasiýasy ýalnyş';
      _messages.add(
        _Message(
          text: 'Näsazlyk: $e',
          isAi: true,
        ),
      );
    }
  }

  @override
  void dispose() {
    _messageCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  Future<void> _sendMessage() async {
    final text = _messageCtrl.text.trim();
    if (text.isEmpty || _isLoading || _errorMessage != null) return;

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
          print('📤 Sending buyTicket request...');
          response = await _aiService.generateTicketAssistant(
            userMessage: text,
          );
        case _AiCategory.askQuestion:
          print('📤 Sending askQuestion request...');
          response = await _aiService.chat(
            'WOGZAL ýolagçy hyzmatlary boýunça sorag: $text',
          );
        case _AiCategory.ticketInfo:
          print('📤 Sending ticketInfo request...');
          response = await _aiService.chat(
            'Bilet maglumatlary we düzgünler boýunça sorag: $text',
          );
      }

      print('✅ AI Response: $response');
      setState(() {
        _messages.add(_Message(text: response, isAi: true));
        _isLoading = false;
      });
      _scrollToBottom();
    } catch (e, st) {
      print('❌ AI MESSAGE ERROR: $e');
      print('Stack trace: $st');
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
    if (_isLoading || _errorMessage != null) return;

    print('📝 Category selected: ${_categoryLabel(category)}');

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
          print('📤 Init buyTicket category...');
          response = await _aiService.generateTicketAssistant(
            userMessage: 'Men bilet satyn almak isleýärin. Menden gerekli maglumatlary sorap başla.',
          );
        case _AiCategory.askQuestion:
          print('📤 Init askQuestion category...');
          response = await _aiService.chat(
            'Müşteri WOGZAL hyzmatlary boýunça sorag-jogap režimini saýlady. Gysga ýol görkeziji ber.',
          );
        case _AiCategory.ticketInfo:
          print('📤 Init ticketInfo category...');
          response = await _aiService.chat(
            'Müşteri bilet maglumatlary kategoriýasyny saýlady. Bilet, töleg we yzyna gaýtarmak boýunça kömek et.',
          );
      }

      print('✅ Category init response: $response');
      setState(() {
        _messages.add(_Message(text: response, isAi: true));
        _isLoading = false;
      });
      _scrollToBottom();
    } catch (e, st) {
      print('❌ CATEGORY SELECTION ERROR: $e');
      print('Stack trace: $st');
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
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(
          _scrollCtrl.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xfff0f4ff),
            const Color(0xffeef3ff),
          ],
        ),
      ),
      child: Column(
        children: [
          // ── Header ─────────────────────────────────────────────────────
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color(0xff1946bb),
                  const Color(0xff1a6fd4),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xff1946bb).withOpacity(0.3),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.25),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.4),
                      width: 1.5,
                    ),
                  ),
                  child: const Icon(
                    Icons.auto_awesome_rounded,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'AI Kömekçi',
                        style: TextStyle(
                          fontFamily: 'Gilroy',
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        _errorMessage ?? 'Online',
                        style: TextStyle(
                          fontFamily: 'Gilroy',
                          fontSize: 11,
                          color: _errorMessage != null ? Colors.red.shade200 : Colors.white.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.close_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── Category chips ─────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _CategoryChip(
                    label: 'Bilet satyn al',
                    icon: Icons.confirmation_number_rounded,
                    isSelected: _selectedCategory == _AiCategory.buyTicket,
                    onTap: _errorMessage == null ? () => _selectCategory(_AiCategory.buyTicket) : null,
                  ),
                  const SizedBox(width: 8),
                  _CategoryChip(
                    label: 'Sorag sora',
                    icon: Icons.quiz_rounded,
                    isSelected: _selectedCategory == _AiCategory.askQuestion,
                    onTap: _errorMessage == null ? () => _selectCategory(_AiCategory.askQuestion) : null,
                  ),
                  const SizedBox(width: 8),
                  _CategoryChip(
                    label: 'Bilet maglumat',
                    icon: Icons.info_outline_rounded,
                    isSelected: _selectedCategory == _AiCategory.ticketInfo,
                    onTap: _errorMessage == null ? () => _selectCategory(_AiCategory.ticketInfo) : null,
                  ),
                ],
              ),
            ),
          ),

          if (_selectedCategory == _AiCategory.buyTicket && _errorMessage == null)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => Get.toNamed(AppRoutes.ticketBooking),
                  icon: const Icon(Icons.arrow_forward_rounded, size: 16),
                  label: const Text(
                    'Satyn alma sahypasyna',
                    style: TextStyle(
                      fontFamily: 'Gilroy',
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xff1946bb),
                    side: const BorderSide(
                      color: Color(0xff1946bb),
                      width: 1.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ),

          // ── Messages ────────────────────────────────────────────────────
          Expanded(
            child: ListView.builder(
              controller: _scrollCtrl,
              padding: const EdgeInsets.all(12),
              itemCount: _messages.length + (_isLoading ? 1 : 0),
              itemBuilder: (ctx, i) {
                if (i == _messages.length) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                const Color(0xff1946bb),
                                const Color(0xff1a6fd4),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Center(
                            child: SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          'Düşünüp durýan...',
                          style: TextStyle(
                            fontFamily: 'Gilroy',
                            fontSize: 12,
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
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (msg.isAi)
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                const Color(0xff1946bb),
                                const Color(0xff1a6fd4),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(
                            Icons.auto_awesome_rounded,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      if (msg.isAi) const SizedBox(width: 10),
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: msg.isAi ? Colors.white : const Color(0xff1946bb),
                            borderRadius: BorderRadius.circular(14),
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
                              fontSize: 12,
                              color: msg.isAi ? const Color(0xff0d1e5e) : Colors.white,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ),
                      if (!msg.isAi) const SizedBox(width: 10),
                      if (!msg.isAi)
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: const Color(0xff1946bb).withOpacity(0.15),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(
                            Icons.person_rounded,
                            color: Color(0xff1946bb),
                            size: 16,
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),

          // ── Input ──────────────────────────────────────────────────────
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(
                  color: const Color(0xffe5e7eb),
                  width: 1,
                ),
              ),
            ),
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageCtrl,
                    enabled: !_isLoading && _errorMessage == null,
                    decoration: InputDecoration(
                      hintText: 'Sorawyñyzy ýazyň...',
                      hintStyle: const TextStyle(
                        fontFamily: 'Gilroy',
                        fontSize: 12,
                        color: Color(0xff8892b0),
                      ),
                      filled: true,
                      fillColor: const Color(0xfff0f4ff),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xff1946bb),
                        const Color(0xff1a6fd4),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xff1946bb).withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.send_rounded, color: Colors.white, size: 18),
                    onPressed: (_isLoading || _errorMessage != null) ? null : _sendMessage,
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

class _CategoryChip extends StatefulWidget {
  const _CategoryChip({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  State<_CategoryChip> createState() => _CategoryChipState();
}

class _CategoryChipState extends State<_CategoryChip> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => widget.onTap != null ? setState(() => _hovered = true) : null,
      onExit: (_) => widget.onTap != null ? setState(() => _hovered = false) : null,
      cursor: widget.onTap != null ? SystemMouseCursors.click : SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            gradient: widget.isSelected
                ? LinearGradient(colors: [
                    const Color(0xff1946bb),
                    const Color(0xff1a6fd4),
                  ])
                : null,
            color: widget.isSelected ? null : (_hovered ? Colors.white : Colors.white.withOpacity(0.7)),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: widget.isSelected ? const Color(0xff1946bb) : (_hovered ? const Color(0xff1946bb).withOpacity(0.3) : const Color(0xffd9dfed)),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(widget.isSelected ? 0.15 : 0.03),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.icon,
                size: 14,
                color: widget.isSelected ? Colors.white : const Color(0xff1946bb),
              ),
              const SizedBox(width: 6),
              Text(
                widget.label,
                style: TextStyle(
                  fontFamily: 'Gilroy',
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: widget.isSelected ? Colors.white : const Color(0xff0d1e5e),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
