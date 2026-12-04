import 'package:flution_ai/features/home/domain/entities/home_entities.dart';
import 'package:flution_ai/features/home/domain/usecases/load_home_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'home_cubit.freezed.dart';

@freezed
abstract class HomeState with _$HomeState {
  const HomeState._();

  const factory HomeState({
    @Default(true) bool isLoading,

    /// Tải xong mà [today] vẫn `null` thì màn hình hiện nút thử lại
    @Default(HomeDashboard()) HomeDashboard data,
  }) = _HomeState;

  TodayPick? get today => data.today;
  WeeklyStreak? get streak => data.streak;
  HomeProfile? get profile => data.profile;
  UserLevel? get level => data.level;
  ActivityHeatmap? get activity => data.activity;
  List<RecentAttempt>? get attempts => data.attempts;
  bool? get hasDraft => data.hasDraft;
}

@injectable
class HomeCubit extends Cubit<HomeState> {
  final LoadHomeUseCase _loadHome;

  HomeCubit(this._loadHome) : super(const HomeState());

  /// Phần tải được trước đó được giữ lại khi lần tải lại bị lỗi
  Future<void> load() async {
    emit(HomeState(isLoading: state.today == null, data: state.data));

    final data = await _loadHome();
    if (isClosed) return;

    emit(HomeState(isLoading: false, data: data.orElse(state.data)));
  }
}
