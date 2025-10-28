import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pokecard_dex/pokemon_cards/domain/entities/pokemon_card.dart';
import 'package:pokecard_dex/pokemon_detail/domain/repositories/pokemon_detail_repository.dart';

part 'pokemon_detail_event.dart';
part 'pokemon_detail_state.dart';

class PokemonDetailBloc extends Bloc<PokemonDetailEvent, PokemonDetailState> {
  PokemonDetailBloc({required PokemonDetailRepository pokemonDetailRepository})
      : _pokemonDetailRepository = pokemonDetailRepository,
        super(const PokemonDetailState()) {
    on<FetchDetail>(_onFetchDetail);
  }

  final PokemonDetailRepository _pokemonDetailRepository;

  Future<void> _onFetchDetail(
    FetchDetail event,
    Emitter<PokemonDetailState> emit,
  ) async {
    emit(state.copyWith(status: PokemonDetailStatus.loading));
    try {
      final card = await _pokemonDetailRepository.getCardDetail(event.id);
      emit(state.copyWith(
        status: PokemonDetailStatus.success,
        card: card,
      ));
    } catch (_) {
      emit(state.copyWith(status: PokemonDetailStatus.failure));
    }
  }
}
