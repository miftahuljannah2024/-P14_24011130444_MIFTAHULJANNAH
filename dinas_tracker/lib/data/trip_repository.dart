import 'package:hive/hive.dart';
import '../models/trip.dart';

class TripRepository {
  static const boxName = 'trips';

  Box get _box => Hive.box(boxName);

  Future<void> add(Trip t) => _box.add(t.toMap());

  List<Trip> all() => _box.values
      .map((m) => Trip.fromMap(m as Map))
      .toList()
      .reversed
      .toList();
}