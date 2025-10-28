import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokecard_dex/pokemon_detail/bloc/pokemon_detail_bloc.dart';

class PokemonDetailView extends StatelessWidget {
  const PokemonDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Card Details')),
      body: BlocBuilder<PokemonDetailBloc, PokemonDetailState>(
        builder: (context, state) {
          switch (state.status) {
            case PokemonDetailStatus.initial:
            case PokemonDetailStatus.loading:
              return const Center(child: CircularProgressIndicator());
            case PokemonDetailStatus.failure:
              return const Center(child: Text('Failed to load card details'));
            case PokemonDetailStatus.success:
              if (state.card == null) {
                return const Center(child: Text('Card not found'));
              }
              final card = state.card!;
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.network(card.imageUrl),
                    const SizedBox(height: 16),
                    Text(card.name, style: Theme.of(context).textTheme.headlineSmall),
                    Text('HP: ${card.hp ?? 'N/A'} - ${card.supertype ?? ''}'),
                  ],
                ),
              );
          }
        },
      ),
    );
  }
}

