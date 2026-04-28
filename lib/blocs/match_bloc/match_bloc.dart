import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/cloudflare_api_service.dart';
import '../../models/match.dart';
import 'match_event.dart';
import 'match_state.dart';

class MatchBloc extends Bloc<MatchEvent, MatchState> {
  final CloudflareApiService apiService;

  MatchBloc(this.apiService) : super(MatchInitial()) {
    on<LoadMatches>(_onLoadMatches);
  }

  Future<void> _onLoadMatches(LoadMatches event, Emitter<MatchState> emit) async {
    emit(MatchLoading());
    try {
      // In a real app, you'd have an endpoint to fetch matches
      // final data = await apiService.getMatches();
      // final matches = data.map((e) => Match.fromJson(e)).toList();
      emit(MatchLoaded([]));
    } catch (e) {
      emit(MatchError("Failed to load matches: \$e"));
    }
  }
}
