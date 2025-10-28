import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokecard_dex/pokemon_cards/bloc/pokemon_card_bloc.dart';
import 'package:pokecard_dex/pokemon_cards/widgets/bottom_loader.dart';
import 'package:pokecard_dex/pokemon_cards/widgets/card_list_item.dart';

class CardsView extends StatefulWidget {
  const CardsView({super.key});

  @override
  State<CardsView> createState() => _CardsViewState();
}

class _CardsViewState extends State<CardsView> {
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();
  Timer? _debounce;

  final List<String> _pokemonTypes = [
    'Colorless', 'Darkness', 'Dragon', 'Fairy', 'Fighting', 'Fire', 'Grass',
    'Lightning', 'Metal', 'Psychic', 'Water',
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _searchController.addListener(_onSearchChanged);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                hintText: 'Search Pokémon...',
                border: InputBorder.none,
                icon: Icon(Icons.search),
              ),
            ),
          ),
        ),
        actions: [
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.filter_list),
              onPressed: () => Scaffold.of(context).openEndDrawer(),
            ),
          ),
        ],
      ),
      endDrawer: Drawer(
        child: Column(
          children: [
            const DrawerHeader(
              child: Text('Filter by Type'),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: _pokemonTypes.length,
                itemBuilder: (context, index) {
                  final type = _pokemonTypes[index];
                  return BlocBuilder<PokemonCardBloc, PokemonCardState>(
                    builder: (context, state) {
                      return CheckboxListTile(
                        title: Text(type),
                        value: state.activeFilters.contains(type),
                        onChanged: (bool? value) {
                          final currentFilters = Set<String>.from(state.activeFilters);
                          if (value == true) {
                            currentFilters.add(type);
                          } else {
                            currentFilters.remove(type);
                          }
                          context.read<PokemonCardBloc>().add(FilterChanged(currentFilters));
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      body: BlocBuilder<PokemonCardBloc, PokemonCardState>(
        builder: (context, state) {
          switch (state.status) {
            case PokemonCardStatus.failure:
              return const Center(child: Text('Fallo al obtener las cartas'));
            case PokemonCardStatus.success:
              if (state.cards.isEmpty) {
                return const Center(child: Text('No se encontraron cartas'));
              }
              return RefreshIndicator(
                onRefresh: () {
                  final bloc = context.read<PokemonCardBloc>();
                  bloc.add(CardsRefreshed());
                  return bloc.stream.firstWhere((e) => e.status != PokemonCardStatus.initial);
                },
                child: ListView.builder(
                  controller: _scrollController,
                  itemCount: state.hasReachedMax
                      ? state.cards.length
                      : state.cards.length + 1,
                  itemBuilder: (BuildContext context, int index) {
                    return index >= state.cards.length
                        ? const BottomLoader()
                        : CardListItem(card: state.cards[index]);
                  },
                ),
              );
            case PokemonCardStatus.initial:
              return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    _searchController
      ..removeListener(_onSearchChanged)
      ..dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) context.read<PokemonCardBloc>().add(CardsFetched());
  }

  void _onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      final query = _searchController.text;
      if (query.isEmpty && (context.read<PokemonCardBloc>().state.searchQuery?.isNotEmpty ?? false)) {
        context.read<PokemonCardBloc>().add(CardsRefreshed());
      } else if (query.isNotEmpty) {
        context.read<PokemonCardBloc>().add(CardsSearched(query));
      }
    });
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    return currentScroll >= (maxScroll * 0.9);
  }
}
