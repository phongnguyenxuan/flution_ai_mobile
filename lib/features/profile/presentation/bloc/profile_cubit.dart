import 'package:flution_ai/features/profile/domain/entities/profile_entities.dart';
import 'package:flution_ai/features/profile/domain/usecases/load_profile_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

typedef ProfileState = ({ProfileHub hub, bool isLoading});

@injectable
class ProfileCubit extends Cubit<ProfileState> {
  final LoadProfileUseCase _load;

  ProfileCubit(this._load) : super((hub: const ProfileHub(), isLoading: true));

  /// Phần tải được trước đó được giữ lại khi lần tải lại bị lỗi
  Future<void> load() async {
    emit((hub: state.hub, isLoading: true));
    final hub = await _load();
    if (isClosed) return;

    final old = state.hub;
    emit((
      hub: ProfileHub(
        profile: hub.profile ?? old.profile,
        streakDays: hub.streakDays ?? old.streakDays,
        totalSessions: hub.totalSessions ?? old.totalSessions,
        tier: hub.tier ?? old.tier,
        referrals: hub.referrals ?? old.referrals,
        sessions: hub.sessions ?? old.sessions,
      ),
      isLoading: false,
    ));
  }
}
