import 'package:equatable/equatable.dart';

// TODO: Define la entidad de negocio principal `PokemonCard`.
// Es una clase de Dart puro que representa los datos esenciales de una carta de Pokémon.
// Esta entidad es parte de la capa de dominio y no debe tener dependencias de Flutter.

class PokemonCard extends Equatable {
  const PokemonCard({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.hp,
    this.supertype,
  });

  final String id;
  final String name;
  final String imageUrl;
  final String? hp;
  final String? supertype;

  @override
  List<Object?> get props => [id, name, imageUrl, hp, supertype,];
}
