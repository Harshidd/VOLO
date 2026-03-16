import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'local_db.dart';
import 'sync_service.dart';

// --- ANALYSIS ---
// Global Providers: Ensuring a single instance of the DB and Sync Service.
// Riverpod: We use 'Provider' for static services and 'AsyncNotifier' (later) for UI state.
// Decoupling: The UI will only interact with these providers, making it unaware of the backend complexities.

// 1. Database Provider
// In a real app, you would initialize the Drift database here.
// final databaseProvider = Provider<AppDatabase>((ref) => AppDatabase());

// 2. Sync Service Provider
final syncServiceProvider = Provider<SyncService>((ref) {
  // final db = ref.watch(databaseProvider);
  return SyncService(); // Pass db instance here normally
});

// 3. Last Sync Tracker
final lastSyncProvider = StateProvider<DateTime>((ref) {
  return DateTime.now().subtract(const Duration(days: 1)); // Default to yesterday
});
