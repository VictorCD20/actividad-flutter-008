import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokecard_dex/pokemon_cards/bloc/pokemon_card_bloc.dart';
import 'package:pokecard_dex/pokemon_cards/domain/entities/pokemon_card.dart';
import 'package:pokecard_dex/pokemon_cards/domain/repositories/pokemon_card_repository.dart';

class MockPokemonCardRepository extends Mock implements PokemonCardRepository {}

void main() {
  group('PokemonCardBloc', () {
    late MockPokemonCardRepository mockPokemonCardRepository;

    setUp(() {
      mockPokemonCardRepository = MockPokemonCardRepository();
    });

    test('initial state is correct', () {
      expect(PokemonCardBloc(pokemonCardRepository: mockPokemonCardRepository).state, const PokemonCardState());
    });

    group('CardsFetched', () {
      final mockCards = List.generate(
        20,
        (i) => PokemonCard(id: 'id_$i', name: 'name_$i', imageUrl: 'imageUrl_$i'),
      );

      blocTest<PokemonCardBloc, PokemonCardState>(
        'emits [success] when getCards is successful on initial fetch',
        build: () {
          when(() => mockPokemonCardRepository.getCards(page: 1, types: any(named: 'types')))
              .thenAnswer((_) async => mockCards);
          return PokemonCardBloc(pokemonCardRepository: mockPokemonCardRepository);
        },
        act: (bloc) => bloc.add(CardsFetched()),
        expect: () => <PokemonCardState>[
          PokemonCardState(
            status: PokemonCardStatus.success,
            cards: mockCards,
            hasReachedMax: false,
          ),
        ],
        verify: (_) {
          verify(() => mockPokemonCardRepository.getCards(page: 1, types: any(named: 'types'))).called(1);
        },
      );

      blocTest<PokemonCardBloc, PokemonCardState>(
        'emits [failure] when getCards throws an exception',
        build: () {
          when(() => mockPokemonCardRepository.getCards(page: 1, types: any(named: 'types')))
              .thenThrow(Exception('oops'));
          return PokemonCardBloc(pokemonCardRepository: mockPokemonCardRepository);
        },
        act: (bloc) => bloc.add(CardsFetched()),
        expect: () => <PokemonCardState>[
          const PokemonCardState(status: PokemonCardStatus.failure),
        ],
        verify: (_) {
          verify(() => mockPokemonCardRepository.getCards(page: 1, types: any(named: 'types'))).called(1);
        },
      );
    });
  });
}
