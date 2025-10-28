import 'package:pokecard_dex/pokemon_cards/domain/entities/pokemon_card.dart';

// TODO: Define el contrato (interfaz) para el repositorio de cartas de Pokémon.
// La capa de dominio utiliza este contrato para obtener datos, sin conocer la implementación
// concreta de la fuente de datos (API, base de datos, etc.).

abstract class PokemonCardRepository {
  Future<List<PokemonCard>> getCards({required int page, int pageSize = 20, Set<String>? types});
  Future<List<PokemonCard>> searchCards({required String name, required int page, int pageSize = 20, Set<String>? types});
}
