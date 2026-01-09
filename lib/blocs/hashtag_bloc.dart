import 'package:flutter_bloc/flutter_bloc.dart';
import 'hashtag_event.dart';
import 'hashtag_state.dart';

class HashtagBloc extends Bloc<HashtagEvent, HashtagState> {
  HashtagBloc() : super(const HashtagState()) {
    on<UpdatePhrase>((event, emit) {
      // Basic logic to be expanded by user
      emit(state.copyWith(phrase: event.phrase));
    });

    on<SubmitData>((event, emit) {
      emit(state.copyWith(phrase: event.phrase, hashtags: event.hashtags));
    });
  }
}
