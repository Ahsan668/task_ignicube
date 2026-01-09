import 'package:equatable/equatable.dart';

abstract class HashtagEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class UpdatePhrase extends HashtagEvent {
  final String phrase;
  UpdatePhrase(this.phrase);
  @override
  List<Object?> get props => [phrase];
}

class SubmitData extends HashtagEvent {
  final String phrase;
  final String hashtags;
  SubmitData(this.phrase, this.hashtags);
  @override
  List<Object?> get props => [phrase, hashtags];
}
