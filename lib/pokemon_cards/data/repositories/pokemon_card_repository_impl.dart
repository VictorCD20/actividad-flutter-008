// ignore_for_file: inference_failure_on_function_invocation

import 'package:dio/dio.dart';
import 'package:pokecard_dex/pokemon_cards/data/models/pokemon_card_model.dart';
import 'package:pokecard_dex/pokemon_cards/domain/entities/pokemon_card.dart';
import 'package:pokecard_dex/pokemon_cards/domain/repositories/pokemon_card_repository.dart';

class PokemonCardRepositoryImpl implements PokemonCardRepository {
  PokemonCardRepositoryImpl({Dio? dio}) : _dio = dio ?? Dio();

  final Dio _dio;
  final String _baseUrl = 'https://api.pokemontcg.io/v2';
  // TODO: Reemplaza 'YOUR_API_KEY_HERE' con tu clave de API real de pokemontcg.io
  final String _apiKey = 'YOUR_API_KEY_HERE';

  String _buildQuery({String? name, Set<String>? types}) {
    final parts = <String>[];
    if (name != null && name.isNotEmpty) {
      parts.add('name:${name}*');
    }
    if (types != null && types.isNotEmpty) {
      final lowerCaseTypes = types.map((t) => t.toLowerCase()).join(' OR ');
      parts.add('types:($lowerCaseTypes)');
    }
    return parts.join(' ');
  }

  @override
  Future<List<PokemonCard>> getCards({
    required int page,
    int pageSize = 20,
    Set<String>? types,
  }) async {
    try {
      final query = _buildQuery(types: types);
      final queryParameters = <String, dynamic>{
        'page': page,
        'pageSize': pageSize,
        'orderBy': 'name',
      };
      if (query.isNotEmpty) {
        queryParameters['q'] = query;
      }

      final response = await _dio.get(
        '$_baseUrl/cards',
        queryParameters: queryParameters,
        options: Options(
          headers: {
            'X-Api-Key': _apiKey,
          },
        ),
      );

      if (response.statusCode == 200 && response.data != null) {
        final results = response.data['data'] as List;
        final cards = results
            .map(
              (cardData) => PokemonCardModel.fromJson(
                cardData as Map<String, dynamic>,
              ).toEntity(),
            )
            .toList();
        return cards;
      } else {
        throw Exception('Failed to load Pokémon cards');
      }
    } on DioException catch (e) {
      throw Exception('Failed to load Pokémon cards: ${e.message}');
    }
  }

  @override
  Future<List<PokemonCard>> searchCards({
    required String name,
    required int page,
    int pageSize = 20,
    Set<String>? types,
  }) async {
    try {
      final query = _buildQuery(name: name, types: types);
      final queryParameters = <String, dynamic>{
        'page': page,
        'pageSize': pageSize,
        'orderBy': 'name',
      };
      if (query.isNotEmpty) {
        queryParameters['q'] = query;
      }

      final response = await _dio.get(
        '$_baseUrl/cards',
        queryParameters: queryParameters,
        options: Options(
          headers: {
            'X-Api-Key': _apiKey,
          },
        ),
      );

      if (response.statusCode == 200 && response.data != null) {
        final results = response.data['data'] as List;
        final cards = results
            .map(
              (cardData) => PokemonCardModel.fromJson(
                cardData as Map<String, dynamic>,
              ).toEntity(),
            )
            .toList();
        return cards;
      } else {
        throw Exception('Failed to search Pokémon cards');
      }
    } on DioException catch (e) {
      throw Exception('Failed to search Pokémon cards: ${e.message}');
    }
  }
}
