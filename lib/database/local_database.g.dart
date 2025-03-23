// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_database.dart';

// **************************************************************************
// DriftDatabaseGenerator
// **************************************************************************

// ignore_for_file: type=lint
class CartItemData extends DataClass implements Insertable<CartItemData> {
  final String productId;
  final String name;
  final String image;
  final int qty;
  final double price;
  final String? vendor;
  const CartItemData(
      {required this.productId,
      required this.name,
      required this.image,
      required this.qty,
      required this.price,
      this.vendor});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['product_id'] = Variable<String>(productId);
    map['name'] = Variable<String>(name);
    map['image'] = Variable<String>(image);
    map['qty'] = Variable<int>(qty);
    map['price'] = Variable<double>(price);
    if (!nullToAbsent || vendor != null) {
      map['vendor'] = Variable<String>(vendor);
    }
    return map;
  }

  CartItemCompanion toCompanion(bool nullToAbsent) {
    return CartItemCompanion(
      productId: Value(productId),
      name: Value(name),
      image: Value(image),
      qty: Value(qty),
      price: Value(price),
      vendor:
          vendor == null && nullToAbsent ? const Value.absent() : Value(vendor),
    );
  }

  factory CartItemData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CartItemData(
      productId: serializer.fromJson<String>(json['productId']),
      name: serializer.fromJson<String>(json['name']),
      image: serializer.fromJson<String>(json['image']),
      qty: serializer.fromJson<int>(json['qty']),
      price: serializer.fromJson<double>(json['price']),
      vendor: serializer.fromJson<String?>(json['vendor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'productId': serializer.toJson<String>(productId),
      'name': serializer.toJson<String>(name),
      'image': serializer.toJson<String>(image),
      'qty': serializer.toJson<int>(qty),
      'price': serializer.toJson<double>(price),
      'vendor': serializer.toJson<String?>(vendor),
    };
  }

  CartItemData copyWith(
          {String? productId,
          String? name,
          String? image,
          int? qty,
          double? price,
          Value<String?> vendor = const Value.absent()}) =>
      CartItemData(
        productId: productId ?? this.productId,
        name: name ?? this.name,
        image: image ?? this.image,
        qty: qty ?? this.qty,
        price: price ?? this.price,
        vendor: vendor.present ? vendor.value : this.vendor,
      );
  @override
  String toString() {
    return (StringBuffer('CartItemData(')
          ..write('productId: $productId, ')
          ..write('name: $name, ')
          ..write('image: $image, ')
          ..write('qty: $qty, ')
          ..write('price: $price, ')
          ..write('vendor: $vendor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(productId, name, image, qty, price, vendor);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CartItemData &&
          other.productId == this.productId &&
          other.name == this.name &&
          other.image == this.image &&
          other.qty == this.qty &&
          other.price == this.price &&
          other.vendor == this.vendor);
}

class CartItemCompanion extends UpdateCompanion<CartItemData> {
  final Value<String> productId;
  final Value<String> name;
  final Value<String> image;
  final Value<int> qty;
  final Value<double> price;
  final Value<String?> vendor;
  const CartItemCompanion({
    this.productId = const Value.absent(),
    this.name = const Value.absent(),
    this.image = const Value.absent(),
    this.qty = const Value.absent(),
    this.price = const Value.absent(),
    this.vendor = const Value.absent(),
  });
  CartItemCompanion.insert({
    required String productId,
    required String name,
    required String image,
    required int qty,
    required double price,
    this.vendor = const Value.absent(),
  })  : productId = Value(productId),
        name = Value(name),
        image = Value(image),
        qty = Value(qty),
        price = Value(price);
  static Insertable<CartItemData> custom({
    Expression<String>? productId,
    Expression<String>? name,
    Expression<String>? image,
    Expression<int>? qty,
    Expression<double>? price,
    Expression<String>? vendor,
  }) {
    return RawValuesInsertable({
      if (productId != null) 'product_id': productId,
      if (name != null) 'name': name,
      if (image != null) 'image': image,
      if (qty != null) 'qty': qty,
      if (price != null) 'price': price,
      if (vendor != null) 'vendor': vendor,
    });
  }

  CartItemCompanion copyWith(
      {Value<String>? productId,
      Value<String>? name,
      Value<String>? image,
      Value<int>? qty,
      Value<double>? price,
      Value<String?>? vendor}) {
    return CartItemCompanion(
      productId: productId ?? this.productId,
      name: name ?? this.name,
      image: image ?? this.image,
      qty: qty ?? this.qty,
      price: price ?? this.price,
      vendor: vendor ?? this.vendor,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (productId.present) {
      map['product_id'] = Variable<String>(productId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (image.present) {
      map['image'] = Variable<String>(image.value);
    }
    if (qty.present) {
      map['qty'] = Variable<int>(qty.value);
    }
    if (price.present) {
      map['price'] = Variable<double>(price.value);
    }
    if (vendor.present) {
      map['vendor'] = Variable<String>(vendor.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CartItemCompanion(')
          ..write('productId: $productId, ')
          ..write('name: $name, ')
          ..write('image: $image, ')
          ..write('qty: $qty, ')
          ..write('price: $price, ')
          ..write('vendor: $vendor')
          ..write(')'))
        .toString();
  }
}

class $CartItemTable extends CartItem
    with TableInfo<$CartItemTable, CartItemData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CartItemTable(this.attachedDatabase, [this._alias]);
  final VerificationMeta _productIdMeta = const VerificationMeta('productId');
  @override
  late final GeneratedColumn<String> productId = GeneratedColumn<String>(
      'product_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  final VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  final VerificationMeta _imageMeta = const VerificationMeta('image');
  @override
  late final GeneratedColumn<String> image = GeneratedColumn<String>(
      'image', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  final VerificationMeta _qtyMeta = const VerificationMeta('qty');
  @override
  late final GeneratedColumn<int> qty = GeneratedColumn<int>(
      'qty', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  final VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<double> price = GeneratedColumn<double>(
      'price', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  final VerificationMeta _vendorMeta = const VerificationMeta('vendor');
  @override
  late final GeneratedColumn<String> vendor = GeneratedColumn<String>(
      'vendor', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [productId, name, image, qty, price, vendor];
  @override
  String get aliasedName => _alias ?? 'cart_item';
  @override
  String get actualTableName => 'cart_item';
  @override
  VerificationContext validateIntegrity(Insertable<CartItemData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('product_id')) {
      context.handle(_productIdMeta,
          productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta));
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('image')) {
      context.handle(
          _imageMeta, image.isAcceptableOrUnknown(data['image']!, _imageMeta));
    } else if (isInserting) {
      context.missing(_imageMeta);
    }
    if (data.containsKey('qty')) {
      context.handle(
          _qtyMeta, qty.isAcceptableOrUnknown(data['qty']!, _qtyMeta));
    } else if (isInserting) {
      context.missing(_qtyMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
          _priceMeta, price.isAcceptableOrUnknown(data['price']!, _priceMeta));
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('vendor')) {
      context.handle(_vendorMeta,
          vendor.isAcceptableOrUnknown(data['vendor']!, _vendorMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => <GeneratedColumn>{};
  @override
  CartItemData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CartItemData(
      productId: attachedDatabase.options.types
          .read(DriftSqlType.string, data['${effectivePrefix}product_id'])!,
      name: attachedDatabase.options.types
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      image: attachedDatabase.options.types
          .read(DriftSqlType.string, data['${effectivePrefix}image'])!,
      qty: attachedDatabase.options.types
          .read(DriftSqlType.int, data['${effectivePrefix}qty'])!,
      price: attachedDatabase.options.types
          .read(DriftSqlType.double, data['${effectivePrefix}price'])!,
      vendor: attachedDatabase.options.types
          .read(DriftSqlType.string, data['${effectivePrefix}vendor']),
    );
  }

  @override
  $CartItemTable createAlias(String alias) {
    return $CartItemTable(attachedDatabase, alias);
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  late final $CartItemTable cartItem = $CartItemTable(this);
  @override
  Iterable<TableInfo<Table, dynamic>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [cartItem];
}
