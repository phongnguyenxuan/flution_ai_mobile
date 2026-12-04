import 'package:flution_ai/features/coach/domain/entities/coach_entities.dart';
import 'package:flution_ai/features/coach/domain/usecases/load_coach_activity_use_case.dart';
import 'package:flution_ai/features/coach/domain/usecases/load_coach_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'coach_cubit.freezed.dart';

@freezed
abstract class CoachState with _$CoachState {
  const factory CoachState({
    @Default(true) bool isLoading,
    @Default(CoachDashboard()) CoachDashboard data,
    CoachActivity? activity,

    /// Ngày cuối của các khung đã lùi về, rỗng là khung hiện tại
    @Default([]) List<DateTime> activityEnds,
    @Default(false) bool isActivityLoading,
  }) = _CoachState;
}

@injectable
class CoachCubit extends Cubit<CoachState> {
  final LoadCoachUseCase _loadCoach;
  final LoadCoachActivityUseCase _loadActivity;

  CoachCubit(this._loadCoach, this._loadActivity) : super(const CoachState());

  /// Phần tải được trước đó được giữ lại khi lần tải lại bị lỗi
  Future<void> load() async {
    emit(state.copyWith(isLoading: state.data.coach == null));

    final (data, _) =
        await (_loadCoach(), _showActivity(state.activityEnds)).wait;
    if (isClosed) return;

    emit(state.copyWith(isLoading: false, data: data.orElse(state.data)));
  }

  Future<void> olderActivity() async {
    final from = state.activity?.from;
    if (from == null || state.isActivityLoading) return;
    await _showActivity([
      ...state.activityEnds,
      DateTime(from.year, from.month, from.day - 1),
    ]);
  }

  Future<void> newerActivity() async {
    final ends = state.activityEnds;
    if (ends.isEmpty || state.isActivityLoading) return;
    await _showActivity(ends.sublist(0, ends.length - 1));
  }

  /// Lỗi thì giữ nguyên khung đang xem
  Future<void> _showActivity(List<DateTime> ends) async {
    emit(state.copyWith(isActivityLoading: true));

    final activity = await _loadActivity(end: ends.lastOrNull);
    if (isClosed) return;

    emit(
      state.copyWith(
        isActivityLoading: false,
        activity: activity ?? state.activity,
        activityEnds: activity == null ? state.activityEnds : ends,
      ),
    );
  }
}
