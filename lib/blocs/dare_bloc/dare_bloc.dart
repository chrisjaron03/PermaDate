import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/cloudflare_api_service.dart';
import 'dare_event.dart';
import 'dare_state.dart';

class DareBloc extends Bloc<DareEvent, DareState> {
  final CloudflareApiService apiService;

  DareBloc(this.apiService) : super(DareInitial()) {
    on<SendDare>(_onSendDare);
  }

  Future<void> _onSendDare(SendDare event, Emitter<DareState> emit) async {
    emit(DareSending());
    try {
      await apiService.sendDare(event.toUserId, event.dareType);
      emit(DareSuccess());
    } catch (e) {
      emit(DareFailure("Failed to send dare: \$e"));
    }
  }
}
