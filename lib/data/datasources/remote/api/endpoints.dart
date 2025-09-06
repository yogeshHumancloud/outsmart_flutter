/// API endpoint constants
class ApiEndpoints {
  // Base paths
  static const String auth = '/auth';
  static const String users = '/users';
  static const String security = '/security';
  static const String chat = '/chat';
  static const String location = '/location';

  // Auth endpoints
  static const String signIn = '$auth/signin';
  static const String signUp = '$auth/signup';
  static const String signOut = '$auth/signout';
  static const String verifyOtp = '$auth/verify-otp';
  static const String resendOtp = '$auth/resend-otp';
  static const String refreshToken = '$auth/refresh';

  // User endpoints
  static const String profile = '$users/profile';
  static const String updateProfile = '$users/profile';
  static const String deleteAccount = '$users/account';
  static const String emergencyContacts = '$users/emergency-contacts';

  // Security endpoints
  static const String triggerPanic = '$security/panic';
  static const String sendAlert = '$security/alert';
  static const String alertHistory = '$security/alerts';
  static const String nearbyAlerts = '$security/nearby';
  static const String acknowledgeAlert = '$security/acknowledge';

  // Chat endpoints
  static const String sendMessage = '$chat/message';
  static const String getMessages = '$chat/messages';
  static const String deleteMessage = '$chat/message';
  static const String markAsRead = '$chat/read';
  static const String chatList = '$chat/chats';
  static const String createChat = '$chat/create';

  // Location endpoints
  static const String shareLocation = '$location/share';
  static const String trackLocation = '$location/track';
  static const String locationHistory = '$location/history';
  static const String nearbyUsers = '$location/nearby';

  // WebSocket endpoints
  static const String wsBase = '/ws';
  static const String wsChat = '$wsBase/chat';
  static const String wsLocation = '$wsBase/location';
  static const String wsAlerts = '$wsBase/alerts';
}
