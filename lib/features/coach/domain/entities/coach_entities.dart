import 'package:freezed_annotation/freezed_annotation.dart';

part 'coach_entities.freezed.dart';

enum CoachSkill {
  speaking(['fluency', 'pronunciation', 'grammar', 'vocabulary']),
  writing(['task_response', 'coherence_cohesion', 'grammar', 'vocabulary']);

  /// Thứ tự hiện các tiêu chí, giống web
  final List<String> criteria;

  const CoachSkill(this.criteria);
}

/// Từ số buổi được chấm này mới nói về xu hướng, giống web
const coachConfidentScoredCount = 6;

typedef BandPoint = ({DateTime date, double band});

@freezed
abstract class CoachProfile with _$CoachProfile {
  const CoachProfile._();

  const factory CoachProfile({
    double? overallBand,
    double? targetBand,
    int? daysToExam,
    @Default(0) int scoredCount,
    @Default([]) List<BandPoint> trajectory,
    @Default(0) int retryImprovedCount,
    @Default(0) int currentStreak,
    @Default(0) int longestStreak,
  }) = _CoachProfile;

  bool get isConfident => scoredCount >= coachConfidentScoredCount;
}

@freezed
abstract class SkillProgress with _$SkillProgress {
  const SkillProgress._();

  const factory SkillProgress({
    /// Chỉ gồm tiêu chí đã có điểm
    @Default({}) Map<String, double> current,

    /// Mỗi điểm là trung bình các tiêu chí của một lần
    @Default([]) List<BandPoint> history,
  }) = _SkillProgress;

  /// Trung bình các tiêu chí, làm tròn nửa band như IELTS
  double? get band =>
      current.isEmpty
          ? null
          : roundToBand(
            current.values.reduce((a, b) => a + b) / current.length,
          );

  /// [history] với điểm cuối khớp [band] đang hiện
  List<BandPoint> get climb {
    final pinned = band;
    if (pinned == null || history.isEmpty) return history;
    return [
      ...history.take(history.length - 1),
      (date: history.last.date, band: pinned),
    ];
  }
}

double roundToBand(double value) => (value * 2).round() / 2;

typedef SkillGap = ({CoachSkill skill, String criterion, double value});

/// Tiêu chí yếu nhất của cả hai kỹ năng; bằng điểm thì Speaking thắng
SkillGap? findWeakestSkill(SkillProgress? speaking, SkillProgress? writing) {
  SkillGap? gap;
  for (final (skill, progress) in [
    (CoachSkill.speaking, speaking),
    (CoachSkill.writing, writing),
  ]) {
    for (final entry in (progress?.current ?? const {}).entries) {
      if (gap == null || entry.value < gap.value) {
        gap = (skill: skill, criterion: entry.key, value: entry.value);
      }
    }
  }
  return gap;
}

/// Số buổi theo từng nguồn luyện
@freezed
abstract class SourceCounts with _$SourceCounts {
  const SourceCounts._();

  const factory SourceCounts({
    @Default(0) int freeSpeaking,
    @Default(0) int ieltsPractice,
    @Default(0) int ieltsWriting,
    @Default(0) int mockTest,
  }) = _SourceCounts;

  int get ieltsTotal => ieltsPractice + ieltsWriting + mockTest;
}

@freezed
abstract class IeltsGoal with _$IeltsGoal {
  const factory IeltsGoal({
    double? targetBand,

    /// Đã đặt band, ngày thi hoặc phần yếu nhất
    @Default(false) bool isSet,
  }) = _IeltsGoal;
}

typedef HeatDay = ({DateTime date, int count, Map<String, int> breakdown});

@freezed
abstract class CoachActivity with _$CoachActivity {
  const CoachActivity._();

  const factory CoachActivity({
    /// Liên tục và bắt đầu từ Chủ nhật
    @Default([]) List<HeatDay> days,
    DateTime? from,
    DateTime? to,
    DateTime? firstActivityDate,
    @Default(0) int activeDaysTotal,
  }) = _CoachActivity;

  bool get hasOlder =>
      from != null &&
      firstActivityDate != null &&
      from!.isAfter(firstActivityDate!);
}

@freezed
abstract class CoachDashboard with _$CoachDashboard {
  const CoachDashboard._();

  const factory CoachDashboard({
    CoachProfile? coach,
    SkillProgress? speaking,
    SkillProgress? writing,
    SourceCounts? counts,
    IeltsGoal? goal,

    /// Lượt dùng sắp hết thì hiện pill "N remembered", giống web
    bool? lowUsage,
  }) = _CoachDashboard;

  double? get targetBand => coach?.targetBand ?? goal?.targetBand;

  bool get hasIeltsContext =>
      (goal?.isSet ?? false) || (counts?.ieltsTotal ?? 0) > 0;

  /// Phần nào lần này không tải được thì lấy của [old]
  CoachDashboard orElse(CoachDashboard old) => CoachDashboard(
    coach: coach ?? old.coach,
    speaking: speaking ?? old.speaking,
    writing: writing ?? old.writing,
    counts: counts ?? old.counts,
    goal: goal ?? old.goal,
    lowUsage: lowUsage ?? old.lowUsage,
  );
}
