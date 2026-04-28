import 'package:equatable/equatable.dart';

abstract class FeedEvent extends Equatable {
  const FeedEvent();

  @override
  List<Object?> get props => [];
}

class LoadFeed extends FeedEvent {}

class MatchInterest extends FeedEvent {
  final String userId;

  const MatchInterest(this.userId);

  @override
  List<Object?> get props => [userId];
}
