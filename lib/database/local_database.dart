import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'local_database.g.dart';

class CartItem extends Table {
  TextColumn get productId => text()();

  TextColumn get name => text()();

  TextColumn get image => text()();

  IntColumn get qty => integer()();

  RealColumn get price => real()();

  TextColumn get vendor => text().nullable()();
}

@DriftDatabase(tables: [CartItem])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(onCreate: (Migrator m) {
        return m.createAll();
      }, onUpgrade: (Migrator m, int from, int to) async {
        await m.createAll();
      });

  Future<List<CartItemData>> getAllProducts() => select(cartItem).get();

  Future<CartItemData?> isProductExist(String pid) =>
      (select(cartItem)..where((t) => t.productId.equals(pid)))
          .getSingleOrNull();

  Future deleteAllSavedCart() =>
      (delete(cartItem)..where((t) => t.qty.isBiggerThanValue(0))).go();

  Future updateQty(String productID, int updateQty) =>
      (update(cartItem)..where((t) => t.productId.equals(productID)))
          .write(CartItemCompanion(
        qty: Value(updateQty),
      ));

  Future deleteAProduct(String pid) =>
      (delete(cartItem)..where((t) => t.productId.equals(pid))).go();

  Future insertCartItem(CartItemData item) async {
    print("cart locally inserted");
    await into(cartItem).insert(item, mode: InsertMode.replace);
  }

  Future insertProductList(List<CartItemData> cars) async {
    await batch((batch) =>
        batch.insertAll(cartItem, cars, mode: InsertMode.insertOrReplace));
  }
}

LazyDatabase _openConnection() {
  // the LazyDatabase util lets us find the right location for the file async.
  return LazyDatabase(() async {
    // put the database file, called db.sqlite here, into the documents folder
    // for your app.
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'ozzy_mart_db.sqlite'));
    return NativeDatabase(file);
  });
}
