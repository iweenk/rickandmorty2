import '../../../core/router/app_go_router.dart';
import '../../app/presentations/widgets/app.dart';
import '../../character/data/datasources/character_local_datasource.dart';
import '../../character/data/datasources/character_remote_datasource.dart';
import '../../character/data/repository/character_repository.dart';
import '../../character/domain/repository/character_repository.dart';

class DIContainer {
  //* ============= app feature =============
  AppRoute makeRoute() => AppGoRouter();

  //* ============= character feature =============
  CharacterRemoteDataSource _getCharacterRemoteDataSource() => CharacterRemoteDataSourceImpl();
  CharacterLocalDataSource _getCharacterLocalDataSource() => CharacterLocalDataSourceImpl();

  CharacterRepository getCharacterRepository() => CharacterRepositoryImpl(
    characterRemoteDataSource: _getCharacterRemoteDataSource(),
    characterLocalDataSource: _getCharacterLocalDataSource(),
  );
}