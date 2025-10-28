import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pokecard_dex/pokemon_cards/view/cards_page.dart';
import 'package:pokecard_dex/pokemon_detail/view/pokemon_detail_page.dart';

final GoRouter router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const CardsPage();
      },
      routes: <RouteBase>[
        GoRoute(
          path: 'card/:id',
          builder: (BuildContext context, GoRouterState state) {
            final id = state.pathParameters['id']!;
            return PokemonDetailPage(cardId: id);
          },
        ),
      ],
    ),
  ],
);
