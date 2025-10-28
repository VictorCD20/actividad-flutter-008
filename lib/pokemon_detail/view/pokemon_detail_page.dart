import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokecard_dex/pokemon_detail/bloc/pokemon_detail_bloc.dart';
import 'package:pokecard_dex/pokemon_detail/data/repositories/pokemon_detail_repository_impl.dart';
import 'package:pokecard_dex/pokemon_detail/view/pokemon_detail_view.dart';

class PokemonDetailPage extends StatelessWidget {
  const PokemonDetailPage({required this.cardId, super.key});

  final String cardId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PokemonDetailBloc(
        pokemonDetailRepository: PokemonDetailRepositoryImpl(),
      )..add(FetchDetail(cardId)),
      child: const PokemonDetailView(),
    );
  }
}

