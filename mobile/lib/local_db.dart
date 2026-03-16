import 'package:drift/drift.dart';

// --- ANALYSIS ---
// Drift (SQLite): The backbone of our offline-first strategy.
// Sync Logic: We mirror the PostgreSQL schema exactly to simplify mapping.
// Boolean handle: SQLite doesn't have a native boolean type, so Drift handles this automatically.
// UUID: Since SQLite doesn't have UUID types, we store them as Strings.

class Words extends Table {
  TextColumn get id => text()();
  TextColumn get word => text()();
  TextColumn get translation => text()();
  IntColumn get frequencyRank => integer().nullable()();
  TextColumn get languageCode => text().withLength(min: 2, max: 10)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  BoolColumn get isDirty => boolean().withDefault(const Constant(false))(); // Tracking local changes

  @override
  Set<Column> get primaryKey => {id};
}

class Contexts extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  BoolColumn get isDirty => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

class Sentences extends Table {
  TextColumn get id => text()();
  TextColumn get wordId => text().references(Words, #id)();
  TextColumn get contextId => text().nullable().references(Contexts, #id)();
  TextColumn get personaTag => text().nullable()();
  TextColumn get textContent => text()();
  TextColumn get translation => text()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

class UserProgress extends Table {
  TextColumn get id => text()();
  TextColumn get wordId => text().references(Words, #id)();
  IntColumn get interval => integer().withDefault(const Constant(0))();
  RealColumn get easeFactor => real().withDefault(const Constant(2.5))();
  IntColumn get repetitions => integer().withDefault(const Constant(0))();
  DateTimeColumn get nextReview => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get lastReviewed => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  BoolColumn get isDirty => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}
