class ProfileInfo {
  final String name;
  final String email;
  final String? avatarUrl;

  /// Cờ và tên tiếng mẹ đẻ
  final String? motherTongue;
  final double? targetBand;
  final DateTime? examDate;
  final String? weakestArea;
  final PracticePlan? plan;

  const ProfileInfo({
    this.name = '',
    this.email = '',
    this.avatarUrl,
    this.motherTongue,
    this.targetBand,
    this.examDate,
    this.weakestArea,
    this.plan,
  });

  bool get hasIeltsGoal =>
      targetBand != null || examDate != null || weakestArea != null;
}

class PracticePlan {
  final String goal;
  final int minutesPerDay;
  final String reminder;
  final bool isActive;

  const PracticePlan({
    required this.goal,
    required this.minutesPerDay,
    required this.reminder,
    required this.isActive,
  });
}

class ReferralSummary {
  final int invited;
  final int activated;

  const ReferralSummary({this.invited = 0, this.activated = 0});
}

enum PastSessionKind { speaking, writing, drill, mock }

enum PastSessionStatus { inProgress, analyzing, finished, failed, abandoned }

class PastSession {
  final PastSessionKind kind;
  final String title;
  final String? emoji;
  final DateTime? date;
  final double? band;
  final PastSessionStatus status;

  const PastSession({
    required this.kind,
    required this.title,
    this.emoji,
    this.date,
    this.band,
    this.status = PastSessionStatus.finished,
  });
}

class SpeakingHistory {
  final int total;
  final List<PastSession> recent;

  const SpeakingHistory({this.total = 0, this.recent = const []});
}

/// Phần nào `null` là chưa tải được
class ProfileHub {
  final ProfileInfo? profile;
  final int? streakDays;
  final int? totalSessions;

  /// `plus` hoặc `pro`; còn lại là `free`
  final String? tier;
  final ReferralSummary? referrals;
  final List<PastSession>? sessions;

  const ProfileHub({
    this.profile,
    this.streakDays,
    this.totalSessions,
    this.tier,
    this.referrals,
    this.sessions,
  });
}
