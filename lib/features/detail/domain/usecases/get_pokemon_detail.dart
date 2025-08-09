import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:dart/core/di/service_locator.dart';
import 'package:dart/core/error/failures.dart';
import 'package:dart/features/detail/domain/entities/pokemon_detail_entity.dart';
import 'package:dart/features/detail/domain/repositories/detail_repository.dart';

@Injectable()
class GetPokemonDetail {
  var repo = getIt<DetailRepository>();

  Future<Either<Failure, PokemonDetailEntity>> call({required int id}) =>
      repo.getPokemonDetail(id: id);
}
