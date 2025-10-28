import 'package:dio/dio.dart';
import 'package:pokecard_dex/pokemon_cards/data/models/pokemon_card_model.dart';
import 'package:pokecard_dex/pokemon_cards/domain/entities/pokemon_card.dart';
import 'package:pokecard_dex/pokemon_detail/domain/repositories/pokemon_detail_repository.dart';

class PokemonDetailRepositoryImpl implements PokemonDetailRepository {
  PokemonDetailRepositoryImpl({Dio? dio, String? apiKey})
      : _dio = dio ?? Dio(),
        _apiKey = apiKey ?? 'YOUR_API_KEY_HERE';

  final Dio _dio;
  final String _apiKey;
  final String _baseUrl = 'https://api.pokemontcg.io/v2';

  @override
  Future<PokemonCard> getCardDetail(String id) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/cards/$id',
        options: Options(
          headers: {'X-Api-Key': _apiKey},
        ),
      );

      if (response.statusCode == 200 && response.data != null) {
        final cardData = response.data['data'] as Map<String, dynamic>;
        return PokemonCardModel.fromJson(cardData).toEntity();
      } else {
        throw Exception('Failed to load card detail');
      }
    } on DioException catch (e) {
      throw Exception('Failed to load card detail: ${e.message}');
    }
  }
}
