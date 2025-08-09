import 'package:dartz/dartz.dart';
import 'package:dart/core/error/failures.dart';
import 'package:dart/features/detail/domain/entities/pokemon_detail_entity.dart';

abstract class DetailRepository {
  Future<Either<Failure, PokemonDetailEntity>> getPokemonDetail({
    required int id,
  });
}
