/// Đường dẫn tương đối so với `BASE_URL`, giống với web app
abstract final class ApiEndpoints {
  static const String login = 'client/auth/login';
  static const String register = 'client/auth/register';
  static const String verifyEmail = 'client/auth/verify';
  static const String resendVerification = 'client/auth/resend-verification';
  static const String googleAuthUrl = 'client/auth/google/auth-url';
  static const String googleLogin = 'client/auth/google/login';
  static const String refreshToken = 'client/auth/refresh-token';
  static const String profile = 'profiles';
  static const String homeToday = 'client/home/today';
  static const String homeWeeklyStreak = 'client/home/streak/weekly';
  static const String homeLevel = 'client/home/level';
  static const String activityHeatmap = 'client/me/activity-heatmap';
  static const String recentAttempts = 'client/ielts-practice/attempts/recent';
  static const String writingSessions = 'client/writing-sessions';

  static const String coachProfile = 'client/me/coach-profile';
  static const String progressSkills = 'client/progress/skills';
  static const String bandEstimate = 'client/progress/band-estimate';
  static const String subscription = 'client/me/subscription';

  static const String currentForecast = 'client/ielts/forecast/current';
  static const String duels = 'client/duels';

  static const String inProgressSessions = 'client/home/sessions/in-progress';
  static const String dailyPrompts = 'client/home/daily-checkin/prompts';
  static const String speakingSessions = 'client/speaking-sessions';

  static const String referrals = 'client/referrals/me';
  static const String completedMockTests =
      'client/ielts-test-room/sessions/completed';

  /// Các endpoint không gắn access token và không kích hoạt refresh
  static const Set<String> public = {
    login,
    register,
    verifyEmail,
    resendVerification,
    googleAuthUrl,
    googleLogin,
    refreshToken,
  };
}
