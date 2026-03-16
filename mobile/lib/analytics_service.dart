// --- ANALYSIS ---
// Architecture: Interface-based singleton. 
// Why: This allows us to swap out 'Console' for 'Firebase' or 'PostHog' 
// without changing a single line of business logic in the UI or Controllers.

abstract class IAnalyticsService {
  void logEvent(String name, Map<String, dynamic>? properties);
  void setUserProperty(String key, String value);
}

class VoloAnalytics implements IAnalyticsService {
  // Private constructor for singleton
  VoloAnalytics._internal();
  static final VoloAnalytics instance = VoloAnalytics._internal();

  @override
  void logEvent(String name, Map<String, dynamic>? properties) {
    // Current Implementation: Console Logging (Safe for MVP)
    print(" [ANALYTICS] Event: $name | Params: $properties");
    
    // Future: 
    // PostHog.capture(eventName: name, properties: properties);
  }

  @override
  void setUserProperty(String key, String value) {
    print(" [ANALYTICS] User Property: $key = $value");
  }
}
