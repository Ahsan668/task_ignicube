import 'package:equatable/equatable.dart';

class HashtagState extends Equatable {
  final String phrase;
  final String hashtags;

  const HashtagState({
    this.phrase = '',
    this.hashtags = '',
  });

  HashtagState copyWith({
    String? phrase,
    String? hashtags,
  }) {
    return HashtagState(
      phrase: phrase ?? this.phrase,
      hashtags: hashtags ?? this.hashtags,
    );
  }

  @override
  List<Object?> get props => [phrase, hashtags];
}
