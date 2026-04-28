import 'package:equatable/equatable.dart';

abstract class DareEvent extends Equatable {
  const DareEvent();

  @override
  List<Object?> get props => [];
}

class SendDare extends DareEvent {
  final String toUserId;
  final String dareType;

  const SendDare(this.toUserId, this.dareType);

  @override
  List<Object?> get props => [toUserId, dareType];
}
