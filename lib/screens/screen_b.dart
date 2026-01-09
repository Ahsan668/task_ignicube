import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/hashtag_bloc.dart';
import '../blocs/hashtag_state.dart';

class ScreenB extends StatelessWidget {
  const ScreenB({super.key, String? phrase, String? hashtags});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Screen B'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: BlocBuilder<HashtagBloc, HashtagState>(
        builder: (context, state) {
          final phrase = state.phrase;
          final hashtags = state.hashtags;

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                if (phrase.isNotEmpty) ...[
                  const Text('Submitted Result:'),
                  const SizedBox(height: 10),
                  _HighlightedText(
                    text: phrase,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  _HighlightedText(
                    text: hashtags,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const Divider(height: 40),
                ],
                Center(
                  child: ElevatedButton(
                    onPressed: () => context.push('/screenC'),
                    child: const Text('Go to Screen C'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _HighlightedText extends StatelessWidget {
  final String text;
  final TextStyle style;

  const _HighlightedText({required this.text, required this.style});

  @override
  Widget build(BuildContext context) {
    final List<TextSpan> spans = [];
    final words = text.split(' ');

    for (var i = 0; i < words.length; i++) {
      final word = words[i];
      final isHashtag = word.startsWith('#');
      spans.add(
        TextSpan(
          text: '$word${i == words.length - 1 ? '' : ' '}',
          style: style.copyWith(
            color: isHashtag ? Colors.blue : Colors.black,
            fontWeight: isHashtag ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      );
    }

    return RichText(
      text: TextSpan(children: spans, style: style),
    );
  }
}
