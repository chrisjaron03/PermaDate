import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/cloudflare_api_service.dart';
import '../../models/clip.dart';
import 'feed_event.dart';
import 'feed_state.dart';

class FeedBloc extends Bloc<FeedEvent, FeedState> {
  final CloudflareApiService apiService;

  FeedBloc(this.apiService) : super(FeedInitial()) {
    on<LoadFeed>(_onLoadFeed);
    on<MatchInterest>(_onMatchInterest);
  }

  Future<void> _onLoadFeed(LoadFeed event, Emitter<FeedState> emit) async {
    emit(FeedLoading());
    try {
      final data = await apiService.getFeed();
      final clips = data.map((e) => Clip.fromJson(e)).toList();
      emit(FeedLoaded(clips));
    } catch (e) {
      emit(FeedError("Failed to load feed: \$e"));
    }
  }

  Future<void> _onMatchInterest(MatchInterest event, Emitter<FeedState> emit) async {
    try {
      await apiService.matchInterest(event.userId);
      // Optimistically remove the clip or show a success indication, but for now just reload or leave as is.
      // Often you'd update the current state list
      if (state is FeedLoaded) {
         final currentClips = (state as FeedLoaded).clips;
         final newClips = currentClips.where((c) => c.userId != event.userId).toList();
         emit(FeedLoaded(newClips));
      }
    } catch (e) {
      // Don't emit full error, maybe a side effect
    }
  }
}
