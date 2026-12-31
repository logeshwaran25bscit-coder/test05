import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../data/color_catalog.dart';
import '../models/color_entry.dart';
import '../services/collection_store.dart';
import 'color_detail_screen.dart';

class VoiceAssistantScreen extends StatefulWidget {
  const VoiceAssistantScreen({super.key, required this.store});

  final CollectionStore store;

  @override
  State<VoiceAssistantScreen> createState() => _VoiceAssistantScreenState();
}

class _VoiceAssistantScreenState extends State<VoiceAssistantScreen> {
  final _questionController = TextEditingController();
  final _speech = SpeechToText();
  final _textToSpeech = FlutterTts();
  ColorEntry? _answer;
  String? _message;
  bool _speechAvailable = false;
  bool _listening = false;
  bool _speaking = false;

  @override
  void initState() {
    super.initState();
    unawaited(_initializeSpeech());
  }

  @override
  void dispose() {
    _questionController.dispose();
    unawaited(_speech.stop());
    unawaited(_textToSpeech.stop());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ask about color')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 780),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Theme.of(context).colorScheme.primaryContainer,
                        Theme.of(context).colorScheme.tertiaryContainer,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(26),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.graphic_eq,
                        size: 34,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Ask about any color',
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Ask for a color’s origin, history, meaning, or how artists use it.',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: _questionController,
                  onSubmitted: (_) => _answerQuestion(),
                  decoration: InputDecoration(
                    hintText: 'For example: Tell me about indigo',
                    prefixIcon: const Icon(Icons.chat_bubble_outline),
                    suffixIcon: IconButton(
                      tooltip: 'Ask',
                      onPressed: _answerQuestion,
                      icon: const Icon(Icons.send),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.tonalIcon(
                        onPressed: _speechAvailable ? _toggleListening : null,
                        icon: Icon(_listening ? Icons.stop : Icons.mic),
                        label: Text(
                          _listening ? 'Stop listening' : 'Ask by voice',
                        ),
                      ),
                    ),
                    if (_answer != null) ...[
                      const SizedBox(width: 10),
                      IconButton.filledTonal(
                        tooltip: _speaking
                            ? 'Stop reading'
                            : 'Read answer aloud',
                        onPressed: _speaking ? _stopReading : _readAnswer,
                        icon: Icon(
                          _speaking ? Icons.volume_off : Icons.volume_up,
                        ),
                      ),
                    ],
                  ],
                ),
                if (_message != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    _message!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
                if (_answer != null) ...[
                  const SizedBox(height: 22),
                  _AnswerCard(
                    entry: _answer!,
                    onOpen: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ColorDetailScreen(
                          entry: _answer!,
                          store: widget.store,
                        ),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 18),
                Text(
                  'Voice recognition uses the device’s speech service. Color answers come from the bundled encyclopedia; no remote AI service is used.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _initializeSpeech() async {
    try {
      final available = await _speech.initialize(
        onStatus: (status) {
          if (mounted) setState(() => _listening = status == 'listening');
        },
        onError: (error) {
          if (mounted) {
            setState(() {
              _listening = false;
              _message = 'Speech recognition error: ${error.errorMsg}';
            });
          }
        },
      );
      if (!mounted) return;
      setState(() {
        _speechAvailable = available;
        if (!available) _message = 'Speech recognition is unavailable. You can type a question instead.';
      });
    } on PlatformException catch (error) {
      if (!mounted) return;
      setState(() {
        _speechAvailable = false;
        _message =
            'Could not start speech recognition: ${error.message ?? error.code}';
      });
    } on MissingPluginException {
      if (!mounted) return;
      setState(() {
        _speechAvailable = false;
        _message = 'Voice recognition is not supported here. You can type a question instead.';
      });
    }
  }

  Future<void> _toggleListening() async {
    if (_listening) {
      await _speech.stop();
      return;
    }
    setState(() {
      _message = null;
      _answer = null;
    });
    try {
      await _speech.listen(
        onResult: (result) {
          _questionController.text = result.recognizedWords;
          if (result.finalResult) _answerQuestion();
        },
      );
    } on PlatformException catch (error) {
      if (!mounted) return;
      setState(() {
        _listening = false;
        _message = 'Could not listen: ${error.message ?? error.code}';
      });
    }
  }

  void _answerQuestion() {
    final question = _questionController.text.trim();
    if (question.isEmpty) {
      setState(() {
        _answer = null;
        _message = 'Type or say a color name to get started.';
      });
      return;
    }
    final entry = colorEntryFromQuestion(question);
    setState(() {
      _answer = entry;
      _message = entry == null
          ? 'I couldn’t find a color in that question. Try a name such as indigo, vermilion, or ochre.'
          : null;
    });
  }

  Future<void> _readAnswer() async {
    final entry = _answer;
    if (entry == null) return;
    final text =
        '${entry.name}. ${entry.meaning} ${entry.history} ${entry.artisticUses}';
    try {
      setState(() => _speaking = true);
      await _textToSpeech.speak(text);
      if (mounted) setState(() => _speaking = false);
    } on PlatformException catch (error) {
      if (!mounted) return;
      setState(() {
        _speaking = false;
        _message =
            'Could not read the answer aloud: ${error.message ?? error.code}';
      });
    } on MissingPluginException {
      if (!mounted) return;
      setState(() {
        _speaking = false;
        _message = 'Text-to-speech is unavailable on this device.';
      });
    }
  }

  Future<void> _stopReading() async {
    try {
      await _textToSpeech.stop();
      if (mounted) setState(() => _speaking = false);
    } on PlatformException catch (error) {
      if (!mounted) return;
      setState(
        () => _message = 'Could not stop audio: ${error.message ?? error.code}',
      );
    }
  }
}

class _AnswerCard extends StatelessWidget {
  const _AnswerCard({required this.entry, required this.onOpen});

  final ColorEntry entry;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(backgroundColor: entry.color, radius: 26),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entry.name,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        Text(entry.hex),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                'Meaning',
                style: Theme.of(context).textTheme.titleSmall
                    ?.copyWith(color: colors.primary),
              ),
              Text(entry.meaning),
              const SizedBox(height: 12),
              Text(
                'History',
                style: Theme.of(context).textTheme.titleSmall
                    ?.copyWith(color: colors.primary),
              ),
              Text(entry.history),
              const SizedBox(height: 12),
              Text(
                'Artistic uses',
                style: Theme.of(context).textTheme.titleSmall
                    ?.copyWith(color: colors.primary),
              ),
              Text(entry.artisticUses),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerLeft,
                child: OutlinedButton.icon(
                  onPressed: onOpen,
                  icon: const Icon(Icons.menu_book_outlined),
                  label: const Text('Explore encyclopedia entry'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
