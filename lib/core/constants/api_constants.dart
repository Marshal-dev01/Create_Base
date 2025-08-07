/* -- LIST OF Constants used in APIs -- */

import 'package:study_flow_v1/core/config/environment.dart';

// Example
const String tSecretAPIKey = "cwt_live_b2da6ds3df3e785v8ddc59198f7615ba";

class KeyLiveStream {
  static String appId = Environment.liveStreamAppId;
  static String channelName = Environment.liveStreamChannelName;
  static String token = Environment.liveStreamToken;
}

// Use Environment configuration instead of hardcoded values
String get GEMINI_API_KEY => Environment.geminiApiKey;
String get STRIPE_PUBLISHABLE_KEY => Environment.stripePublishableKey;
String get STRIPE_SECRET_KEY => Environment.stripeSecretKey;
