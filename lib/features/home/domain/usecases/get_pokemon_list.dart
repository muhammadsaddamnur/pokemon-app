import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:dart/core/di/service_locator.dart';
import 'package:dart/core/error/failures.dart';
import 'package:dart/features/home/domain/entities/pokemon_list_entity.dart';
import 'package:dart/features/home/domain/repositories/home_repository.dart';

@Injectable()
class GetPokemonList {
  var repo = getIt<HomeRepository>();

  Future<Either<Failure, PokemonListEntity>> call({required int offset}) =>
      repo.getPokemonList(offset: offset);
}
