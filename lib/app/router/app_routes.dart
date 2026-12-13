abstract final class AppRoutes {
  static const splash = '/splash';
  static const welcome = '/welcome';
  static const home = '/home';
  static const notes = '/notes';
  static const noteDetails = '/notes/:id';
  static const noteTranscript = '/notes/:id/transcript';
  static String noteDetailsFor(String id) => '/notes/$id';
  static String noteTranscriptFor(String id) => '/notes/$id/transcript';
  static const search = '/search';
  static const sessionLive = '/session';
  static const sessionProcessing = '/session/processing';

  // Auth (UI only for now)
  static const login = '/login';
  static const loginEmail = '/login/email';
  static const signUp = '/sign-up';
  static const authLoading = '/auth/loading';
  static const forgotPassword = '/forgot-password';
  static const verifyCode = '/forgot-password/verify';
  static const newPassword = '/forgot-password/new';
}
