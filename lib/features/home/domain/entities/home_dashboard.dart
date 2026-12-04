import 'package:flution_ai/features/home/domain/entities/activity_heatmap.dart';
import 'package:flution_ai/features/home/domain/entities/home_profile.dart';
import 'package:flution_ai/features/home/domain/entities/recent_attempt.dart';
import 'package:flution_ai/features/home/domain/entities/today_pick.dart';
import 'package:flution_ai/features/home/domain/entities/user_level.dart';
import 'package:flution_ai/features/home/domain/entities/weekly_streak.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_dashboard.freezed.dart';

/// Dữ liệu màn Home. Mỗi phần `null` nghĩa là chưa lấy được.
@freezed
abstract class HomeDashboard with _$HomeDashboard {
  const HomeDashboard._();

  const factory HomeDashboard({
    TodayPick? today,
    WeeklyStreak? streak,
    HomeProfile? profile,
    UserLevel? level,
    ActivityHeatmap? activity,
    List<RecentAttempt>? attempts,
    bool? hasDraft,
  }) = _HomeDashboard;

  /// Giữ lại phần của [previous] cho những gì lần này không lấy được
  HomeDashboard orElse(HomeDashboard previous) => HomeDashboard(
    today: today ?? previous.today,
    streak: streak ?? previous.streak,
    profile: profile ?? previous.profile,
    level: level ?? previous.level,
    activity: activity ?? previous.activity,
    attempts: attempts ?? previous.attempts,
    hasDraft: hasDraft ?? previous.hasDraft,
  );
}
