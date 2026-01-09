import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/hashtag_bloc.dart';
import '../blocs/hashtag_event.dart';

class ScreenC extends StatefulWidget {
  const ScreenC({super.key});

  @override
  State<ScreenC> createState() => _ScreenCState();
}

class _ScreenCState extends State<ScreenC> {
  late TextEditingController _phraseController;
  late TextEditingController _hashtagsController;
  final Set<String> _manualHashtags = {};

  @override
  void initState() {
    super.initState();
    final currentState = context.read<HashtagBloc>().state;
    _phraseController = TextEditingController(text: currentState.phrase);
    _hashtagsController = TextEditingController(text: currentState.hashtags);

    // Initial check for manual hashtags from existing state
    final fromPhrase = _extractHashtags(currentState.phrase);
    final fromHashtags = _extractHashtags(currentState.hashtags);
    _manualHashtags.addAll(fromHashtags.where((h) => !fromPhrase.contains(h)));

    _phraseController.addListener(_updateHashtagsFromPhrase);
  }

  void _updateHashtagsFromPhrase() {
    final phrase = _phraseController.text;
    final extractedHashtags = _extractHashtags(phrase);

    // Merge extracted with manually added ones
    final allHashtags = {...extractedHashtags, ..._manualHashtags};

    final currentText = _hashtagsController.text;
    final newText = allHashtags.join(' ');

    if (currentText != newText) {
      _hashtagsController.text = newText;
    }
  }

  Set<String> _extractHashtags(String text) {
    final regExp = RegExp(r"#[a-zA-Z0-9_]+");
    return regExp.allMatches(text).map((m) => m.group(0)!).toSet();
  }

  @override
  void dispose() {
    _phraseController.dispose();
    _hashtagsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Screen C')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _phraseController,
              decoration: const InputDecoration(
                labelText: 'Phrase',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _hashtagsController,
              onChanged: (value) {
                // User can add hashtags directly
                final currentHashtags = _extractHashtags(value);
                final fromPhrase = _extractHashtags(_phraseController.text);

                // Track manually added hashtags that aren't in phrase
                _manualHashtags.clear();
                _manualHashtags.addAll(currentHashtags.where((h) => !fromPhrase.contains(h)));
              },
              decoration: const InputDecoration(
                labelText: 'Hashtags',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                final phrase = _phraseController.text;
                final hashtags = _hashtagsController.text;

                // Dispatch event to BLoC
                context.read<HashtagBloc>().add(SubmitData(phrase, hashtags));

                context.go('/screenB');
              },
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}
