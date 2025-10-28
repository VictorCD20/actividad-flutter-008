import 'package:pokecard_dex/pokemon_cards/domain/entities/pokemon_card.dart';

abstract class PokemonDetailRepository {
  Future<PokemonCard> getCardDetail(String id);
}
