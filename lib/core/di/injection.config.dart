// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:connectivity_plus/connectivity_plus.dart' as _i895;
import 'package:dio/dio.dart' as _i361;
import 'package:flution_ai/core/config/base_config.dart' as _i4;
import 'package:flution_ai/core/di/register_module.dart' as _i491;
import 'package:flution_ai/core/network/auth_session.dart' as _i880;
import 'package:flution_ai/core/network/network_info.dart' as _i364;
import 'package:flution_ai/features/auth/data/datasources/auth_remote_data_source.dart'
    as _i451;
import 'package:flution_ai/features/auth/data/datasources/web_auth_data_source.dart'
    as _i1057;
import 'package:flution_ai/features/auth/data/repositories/auth_repository_impl.dart'
    as _i472;
import 'package:flution_ai/features/auth/domain/repositories/auth_repository.dart'
    as _i486;
import 'package:flution_ai/features/auth/domain/usecases/login_use_case.dart'
    as _i301;
import 'package:flution_ai/features/auth/domain/usecases/login_with_google_use_case.dart'
    as _i673;
import 'package:flution_ai/features/auth/presentation/bloc/login_cubit.dart'
    as _i1067;
import 'package:flution_ai/features/coach/data/datasources/coach_remote_data_source.dart'
    as _i967;
import 'package:flution_ai/features/coach/data/repositories/coach_repository_impl.dart'
    as _i936;
import 'package:flution_ai/features/coach/domain/repositories/coach_repository.dart'
    as _i907;
import 'package:flution_ai/features/coach/domain/usecases/load_coach_activity_use_case.dart'
    as _i461;
import 'package:flution_ai/features/coach/domain/usecases/load_coach_use_case.dart'
    as _i652;
import 'package:flution_ai/features/coach/presentation/bloc/coach_cubit.dart'
    as _i589;
import 'package:flution_ai/features/home/data/datasources/home_remote_data_source.dart'
    as _i828;
import 'package:flution_ai/features/home/data/repositories/home_repository_impl.dart'
    as _i717;
import 'package:flution_ai/features/home/domain/repositories/home_repository.dart'
    as _i979;
import 'package:flution_ai/features/home/domain/usecases/load_home_use_case.dart'
    as _i4;
import 'package:flution_ai/features/home/presentation/bloc/home_cubit.dart'
    as _i473;
import 'package:flution_ai/features/ielts/data/datasources/ielts_remote_data_source.dart'
    as _i634;
import 'package:flution_ai/features/ielts/data/repositories/ielts_repository_impl.dart'
    as _i553;
import 'package:flution_ai/features/ielts/domain/repositories/ielts_repository.dart'
    as _i914;
import 'package:flution_ai/features/ielts/domain/usecases/load_ielts_hub_use_case.dart'
    as _i85;
import 'package:flution_ai/features/ielts/presentation/bloc/ielts_cubit.dart'
    as _i225;
import 'package:flution_ai/features/profile/data/datasources/profile_remote_data_source.dart'
    as _i407;
import 'package:flution_ai/features/profile/data/repositories/profile_repository_impl.dart'
    as _i995;
import 'package:flution_ai/features/profile/domain/repositories/profile_repository.dart'
    as _i486;
import 'package:flution_ai/features/profile/domain/usecases/load_profile_use_case.dart'
    as _i784;
import 'package:flution_ai/features/profile/presentation/bloc/profile_cubit.dart'
    as _i121;
import 'package:flution_ai/features/voice_chat/data/datasources/voice_chat_remote_data_source.dart'
    as _i792;
import 'package:flution_ai/features/voice_chat/data/repositories/voice_chat_repository_impl.dart'
    as _i635;
import 'package:flution_ai/features/voice_chat/domain/repositories/voice_chat_repository.dart'
    as _i334;
import 'package:flution_ai/features/voice_chat/domain/usecases/load_voice_chat_use_case.dart'
    as _i506;
import 'package:flution_ai/features/voice_chat/presentation/bloc/voice_chat_cubit.dart'
    as _i843;
import 'package:flution_ai/local_storage/storage/token_storage.dart' as _i84;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => registerModule.secureStorage,
    );
    gh.lazySingleton<_i895.Connectivity>(() => registerModule.connectivity);
    gh.lazySingleton<_i880.AuthSession>(
      () => _i880.AuthSession(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i1057.WebAuthDataSource>(
      () => _i1057.WebAuthDataSource(),
    );
    gh.lazySingleton<_i84.TokenStorage>(
      () => _i84.TokenStorage(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i364.NetworkInfo>(
      () => _i364.NetworkInfo(gh<_i895.Connectivity>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => registerModule.dio(
        gh<_i4.BaseConfig>(),
        gh<_i84.TokenStorage>(),
        gh<_i880.AuthSession>(),
        gh<_i364.NetworkInfo>(),
      ),
    );
    gh.lazySingleton<_i451.AuthRemoteDataSource>(
      () => _i451.AuthRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i967.CoachRemoteDataSource>(
      () => _i967.CoachRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i828.HomeRemoteDataSource>(
      () => _i828.HomeRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i634.IeltsRemoteDataSource>(
      () => _i634.IeltsRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i407.ProfileRemoteDataSource>(
      () => _i407.ProfileRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i792.VoiceChatRemoteDataSource>(
      () => _i792.VoiceChatRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i914.IeltsRepository>(
      () => _i553.IeltsRepositoryImpl(gh<_i634.IeltsRemoteDataSource>()),
    );
    gh.lazySingleton<_i907.CoachRepository>(
      () => _i936.CoachRepositoryImpl(gh<_i967.CoachRemoteDataSource>()),
    );
    gh.lazySingleton<_i85.LoadIeltsHubUseCase>(
      () => _i85.LoadIeltsHubUseCase(gh<_i914.IeltsRepository>()),
    );
    gh.lazySingleton<_i979.HomeRepository>(
      () => _i717.HomeRepositoryImpl(gh<_i828.HomeRemoteDataSource>()),
    );
    gh.lazySingleton<_i334.VoiceChatRepository>(
      () =>
          _i635.VoiceChatRepositoryImpl(gh<_i792.VoiceChatRemoteDataSource>()),
    );
    gh.lazySingleton<_i486.ProfileRepository>(
      () => _i995.ProfileRepositoryImpl(gh<_i407.ProfileRemoteDataSource>()),
    );
    gh.lazySingleton<_i486.AuthRepository>(
      () => _i472.AuthRepositoryImpl(
        gh<_i451.AuthRemoteDataSource>(),
        gh<_i1057.WebAuthDataSource>(),
        gh<_i84.TokenStorage>(),
        gh<_i4.BaseConfig>(),
      ),
    );
    gh.lazySingleton<_i461.LoadCoachActivityUseCase>(
      () => _i461.LoadCoachActivityUseCase(gh<_i907.CoachRepository>()),
    );
    gh.lazySingleton<_i652.LoadCoachUseCase>(
      () => _i652.LoadCoachUseCase(gh<_i907.CoachRepository>()),
    );
    gh.lazySingleton<_i4.LoadHomeUseCase>(
      () => _i4.LoadHomeUseCase(gh<_i979.HomeRepository>()),
    );
    gh.factory<_i225.IeltsCubit>(
      () => _i225.IeltsCubit(gh<_i85.LoadIeltsHubUseCase>()),
    );
    gh.factory<_i473.HomeCubit>(
      () => _i473.HomeCubit(gh<_i4.LoadHomeUseCase>()),
    );
    gh.lazySingleton<_i506.LoadVoiceChatUseCase>(
      () => _i506.LoadVoiceChatUseCase(gh<_i334.VoiceChatRepository>()),
    );
    gh.lazySingleton<_i301.LoginUseCase>(
      () => _i301.LoginUseCase(gh<_i486.AuthRepository>()),
    );
    gh.lazySingleton<_i673.LoginWithGoogleUseCase>(
      () => _i673.LoginWithGoogleUseCase(gh<_i486.AuthRepository>()),
    );
    gh.factory<_i843.VoiceChatCubit>(
      () => _i843.VoiceChatCubit(gh<_i506.LoadVoiceChatUseCase>()),
    );
    gh.factory<_i589.CoachCubit>(
      () => _i589.CoachCubit(
        gh<_i652.LoadCoachUseCase>(),
        gh<_i461.LoadCoachActivityUseCase>(),
      ),
    );
    gh.factory<_i784.LoadProfileUseCase>(
      () => _i784.LoadProfileUseCase(gh<_i486.ProfileRepository>()),
    );
    gh.factory<_i121.ProfileCubit>(
      () => _i121.ProfileCubit(gh<_i784.LoadProfileUseCase>()),
    );
    gh.factory<_i1067.LoginCubit>(
      () => _i1067.LoginCubit(
        gh<_i301.LoginUseCase>(),
        gh<_i673.LoginWithGoogleUseCase>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i491.RegisterModule {}
