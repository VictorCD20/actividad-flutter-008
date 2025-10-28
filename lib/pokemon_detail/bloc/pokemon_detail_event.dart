part of 'pokemon_detail_bloc.dart';

sealed class PokemonDetailEvent extends Equatable {
  const PokemonDetailEvent();
  @override
  List<Object> get props => [];
}

final class FetchDetail extends PokemonDetailEvent {
  const FetchDetail(this.id);
  final String id;
  @override
  List<Object> get props => [id];
}
