part of 'pokemon_detail_bloc.dart';

enum PokemonDetailStatus { initial, loading, success, failure }

final class PokemonDetailState extends Equatable {
  const PokemonDetailState({
    this.status = PokemonDetailStatus.initial,
    this.card,
  });

  final PokemonDetailStatus status;
  final PokemonCard? card;

  PokemonDetailState copyWith({
    PokemonDetailStatus? status,
    PokemonCard? card,
  }) {
    return PokemonDetailState(
      status: status ?? this.status,
      card: card ?? this.card,
    );
  }

  @override
  List<Object?> get props => [status, card];
}
