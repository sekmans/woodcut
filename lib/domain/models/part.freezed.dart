// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'part.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Part _$PartFromJson(Map<String, dynamic> json) {
  return _Part.fromJson(json);
}

/// @nodoc
mixin _$Part {
  /// Benzersiz parça kimliği
  @HiveField(1)
  String get id => throw _privateConstructorUsedError;

  /// Parça adı (Örn: "Tabla Parçası")
  @HiveField(14)
  String? get name => throw _privateConstructorUsedError;

  /// Parça tipi (YAN, ÜST, ALT, RAF)
  @HiveField(2)
  PartType get type => throw _privateConstructorUsedError;

  /// Orijinal genişlik (mm) - hesaplama sonrası
  @HiveField(3)
  double get originalWidth => throw _privateConstructorUsedError;

  /// Orijinal yükseklik (mm) - hesaplama sonrası
  @HiveField(4)
  double get originalHeight => throw _privateConstructorUsedError;

  /// Final genişlik (mm) - grain normalleştirme sonrası
  @HiveField(5)
  double get finalWidth => throw _privateConstructorUsedError;

  /// Final yükseklik (mm) - grain normalleştirme sonrası
  @HiveField(6)
  double get finalHeight => throw _privateConstructorUsedError;

  /// Adet sayısı
  @HiveField(7)
  int get quantity => throw _privateConstructorUsedError;

  /// Grain yönü
  @HiveField(8)
  GrainDirection get grainDirection => throw _privateConstructorUsedError;

  /// Grain normalleştirme için döndürülmüş mü?
  @HiveField(9)
  bool get isRotated =>
      throw _privateConstructorUsedError; // ====== EDGE BANDING (Kenar Bandı) ======
  /// Üst kenar bandı
  @HiveField(10)
  bool get topEdge => throw _privateConstructorUsedError;

  /// Alt kenar bandı
  @HiveField(11)
  bool get bottomEdge => throw _privateConstructorUsedError;

  /// Sol kenar bandı
  @HiveField(12)
  bool get leftEdge => throw _privateConstructorUsedError;

  /// Sağ kenar bandı
  @HiveField(13)
  bool get rightEdge => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PartCopyWith<Part> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PartCopyWith<$Res> {
  factory $PartCopyWith(Part value, $Res Function(Part) then) =
      _$PartCopyWithImpl<$Res, Part>;
  @useResult
  $Res call(
      {@HiveField(1) String id,
      @HiveField(14) String? name,
      @HiveField(2) PartType type,
      @HiveField(3) double originalWidth,
      @HiveField(4) double originalHeight,
      @HiveField(5) double finalWidth,
      @HiveField(6) double finalHeight,
      @HiveField(7) int quantity,
      @HiveField(8) GrainDirection grainDirection,
      @HiveField(9) bool isRotated,
      @HiveField(10) bool topEdge,
      @HiveField(11) bool bottomEdge,
      @HiveField(12) bool leftEdge,
      @HiveField(13) bool rightEdge});
}

/// @nodoc
class _$PartCopyWithImpl<$Res, $Val extends Part>
    implements $PartCopyWith<$Res> {
  _$PartCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = freezed,
    Object? type = null,
    Object? originalWidth = null,
    Object? originalHeight = null,
    Object? finalWidth = null,
    Object? finalHeight = null,
    Object? quantity = null,
    Object? grainDirection = null,
    Object? isRotated = null,
    Object? topEdge = null,
    Object? bottomEdge = null,
    Object? leftEdge = null,
    Object? rightEdge = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as PartType,
      originalWidth: null == originalWidth
          ? _value.originalWidth
          : originalWidth // ignore: cast_nullable_to_non_nullable
              as double,
      originalHeight: null == originalHeight
          ? _value.originalHeight
          : originalHeight // ignore: cast_nullable_to_non_nullable
              as double,
      finalWidth: null == finalWidth
          ? _value.finalWidth
          : finalWidth // ignore: cast_nullable_to_non_nullable
              as double,
      finalHeight: null == finalHeight
          ? _value.finalHeight
          : finalHeight // ignore: cast_nullable_to_non_nullable
              as double,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      grainDirection: null == grainDirection
          ? _value.grainDirection
          : grainDirection // ignore: cast_nullable_to_non_nullable
              as GrainDirection,
      isRotated: null == isRotated
          ? _value.isRotated
          : isRotated // ignore: cast_nullable_to_non_nullable
              as bool,
      topEdge: null == topEdge
          ? _value.topEdge
          : topEdge // ignore: cast_nullable_to_non_nullable
              as bool,
      bottomEdge: null == bottomEdge
          ? _value.bottomEdge
          : bottomEdge // ignore: cast_nullable_to_non_nullable
              as bool,
      leftEdge: null == leftEdge
          ? _value.leftEdge
          : leftEdge // ignore: cast_nullable_to_non_nullable
              as bool,
      rightEdge: null == rightEdge
          ? _value.rightEdge
          : rightEdge // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PartImplCopyWith<$Res> implements $PartCopyWith<$Res> {
  factory _$$PartImplCopyWith(
          _$PartImpl value, $Res Function(_$PartImpl) then) =
      __$$PartImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(1) String id,
      @HiveField(14) String? name,
      @HiveField(2) PartType type,
      @HiveField(3) double originalWidth,
      @HiveField(4) double originalHeight,
      @HiveField(5) double finalWidth,
      @HiveField(6) double finalHeight,
      @HiveField(7) int quantity,
      @HiveField(8) GrainDirection grainDirection,
      @HiveField(9) bool isRotated,
      @HiveField(10) bool topEdge,
      @HiveField(11) bool bottomEdge,
      @HiveField(12) bool leftEdge,
      @HiveField(13) bool rightEdge});
}

/// @nodoc
class __$$PartImplCopyWithImpl<$Res>
    extends _$PartCopyWithImpl<$Res, _$PartImpl>
    implements _$$PartImplCopyWith<$Res> {
  __$$PartImplCopyWithImpl(_$PartImpl _value, $Res Function(_$PartImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = freezed,
    Object? type = null,
    Object? originalWidth = null,
    Object? originalHeight = null,
    Object? finalWidth = null,
    Object? finalHeight = null,
    Object? quantity = null,
    Object? grainDirection = null,
    Object? isRotated = null,
    Object? topEdge = null,
    Object? bottomEdge = null,
    Object? leftEdge = null,
    Object? rightEdge = null,
  }) {
    return _then(_$PartImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as PartType,
      originalWidth: null == originalWidth
          ? _value.originalWidth
          : originalWidth // ignore: cast_nullable_to_non_nullable
              as double,
      originalHeight: null == originalHeight
          ? _value.originalHeight
          : originalHeight // ignore: cast_nullable_to_non_nullable
              as double,
      finalWidth: null == finalWidth
          ? _value.finalWidth
          : finalWidth // ignore: cast_nullable_to_non_nullable
              as double,
      finalHeight: null == finalHeight
          ? _value.finalHeight
          : finalHeight // ignore: cast_nullable_to_non_nullable
              as double,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      grainDirection: null == grainDirection
          ? _value.grainDirection
          : grainDirection // ignore: cast_nullable_to_non_nullable
              as GrainDirection,
      isRotated: null == isRotated
          ? _value.isRotated
          : isRotated // ignore: cast_nullable_to_non_nullable
              as bool,
      topEdge: null == topEdge
          ? _value.topEdge
          : topEdge // ignore: cast_nullable_to_non_nullable
              as bool,
      bottomEdge: null == bottomEdge
          ? _value.bottomEdge
          : bottomEdge // ignore: cast_nullable_to_non_nullable
              as bool,
      leftEdge: null == leftEdge
          ? _value.leftEdge
          : leftEdge // ignore: cast_nullable_to_non_nullable
              as bool,
      rightEdge: null == rightEdge
          ? _value.rightEdge
          : rightEdge // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveField(0)
class _$PartImpl extends _Part {
  const _$PartImpl(
      {@HiveField(1) required this.id,
      @HiveField(14) this.name,
      @HiveField(2) required this.type,
      @HiveField(3) required this.originalWidth,
      @HiveField(4) required this.originalHeight,
      @HiveField(5) required this.finalWidth,
      @HiveField(6) required this.finalHeight,
      @HiveField(7) required this.quantity,
      @HiveField(8) required this.grainDirection,
      @HiveField(9) this.isRotated = false,
      @HiveField(10) this.topEdge = false,
      @HiveField(11) this.bottomEdge = false,
      @HiveField(12) this.leftEdge = false,
      @HiveField(13) this.rightEdge = false})
      : super._();

  factory _$PartImpl.fromJson(Map<String, dynamic> json) =>
      _$$PartImplFromJson(json);

  /// Benzersiz parça kimliği
  @override
  @HiveField(1)
  final String id;

  /// Parça adı (Örn: "Tabla Parçası")
  @override
  @HiveField(14)
  final String? name;

  /// Parça tipi (YAN, ÜST, ALT, RAF)
  @override
  @HiveField(2)
  final PartType type;

  /// Orijinal genişlik (mm) - hesaplama sonrası
  @override
  @HiveField(3)
  final double originalWidth;

  /// Orijinal yükseklik (mm) - hesaplama sonrası
  @override
  @HiveField(4)
  final double originalHeight;

  /// Final genişlik (mm) - grain normalleştirme sonrası
  @override
  @HiveField(5)
  final double finalWidth;

  /// Final yükseklik (mm) - grain normalleştirme sonrası
  @override
  @HiveField(6)
  final double finalHeight;

  /// Adet sayısı
  @override
  @HiveField(7)
  final int quantity;

  /// Grain yönü
  @override
  @HiveField(8)
  final GrainDirection grainDirection;

  /// Grain normalleştirme için döndürülmüş mü?
  @override
  @JsonKey()
  @HiveField(9)
  final bool isRotated;
// ====== EDGE BANDING (Kenar Bandı) ======
  /// Üst kenar bandı
  @override
  @JsonKey()
  @HiveField(10)
  final bool topEdge;

  /// Alt kenar bandı
  @override
  @JsonKey()
  @HiveField(11)
  final bool bottomEdge;

  /// Sol kenar bandı
  @override
  @JsonKey()
  @HiveField(12)
  final bool leftEdge;

  /// Sağ kenar bandı
  @override
  @JsonKey()
  @HiveField(13)
  final bool rightEdge;

  @override
  String toString() {
    return 'Part(id: $id, name: $name, type: $type, originalWidth: $originalWidth, originalHeight: $originalHeight, finalWidth: $finalWidth, finalHeight: $finalHeight, quantity: $quantity, grainDirection: $grainDirection, isRotated: $isRotated, topEdge: $topEdge, bottomEdge: $bottomEdge, leftEdge: $leftEdge, rightEdge: $rightEdge)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PartImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.originalWidth, originalWidth) ||
                other.originalWidth == originalWidth) &&
            (identical(other.originalHeight, originalHeight) ||
                other.originalHeight == originalHeight) &&
            (identical(other.finalWidth, finalWidth) ||
                other.finalWidth == finalWidth) &&
            (identical(other.finalHeight, finalHeight) ||
                other.finalHeight == finalHeight) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.grainDirection, grainDirection) ||
                other.grainDirection == grainDirection) &&
            (identical(other.isRotated, isRotated) ||
                other.isRotated == isRotated) &&
            (identical(other.topEdge, topEdge) || other.topEdge == topEdge) &&
            (identical(other.bottomEdge, bottomEdge) ||
                other.bottomEdge == bottomEdge) &&
            (identical(other.leftEdge, leftEdge) ||
                other.leftEdge == leftEdge) &&
            (identical(other.rightEdge, rightEdge) ||
                other.rightEdge == rightEdge));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      type,
      originalWidth,
      originalHeight,
      finalWidth,
      finalHeight,
      quantity,
      grainDirection,
      isRotated,
      topEdge,
      bottomEdge,
      leftEdge,
      rightEdge);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PartImplCopyWith<_$PartImpl> get copyWith =>
      __$$PartImplCopyWithImpl<_$PartImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PartImplToJson(
      this,
    );
  }
}

abstract class _Part extends Part {
  const factory _Part(
      {@HiveField(1) required final String id,
      @HiveField(14) final String? name,
      @HiveField(2) required final PartType type,
      @HiveField(3) required final double originalWidth,
      @HiveField(4) required final double originalHeight,
      @HiveField(5) required final double finalWidth,
      @HiveField(6) required final double finalHeight,
      @HiveField(7) required final int quantity,
      @HiveField(8) required final GrainDirection grainDirection,
      @HiveField(9) final bool isRotated,
      @HiveField(10) final bool topEdge,
      @HiveField(11) final bool bottomEdge,
      @HiveField(12) final bool leftEdge,
      @HiveField(13) final bool rightEdge}) = _$PartImpl;
  const _Part._() : super._();

  factory _Part.fromJson(Map<String, dynamic> json) = _$PartImpl.fromJson;

  @override

  /// Benzersiz parça kimliği
  @HiveField(1)
  String get id;
  @override

  /// Parça adı (Örn: "Tabla Parçası")
  @HiveField(14)
  String? get name;
  @override

  /// Parça tipi (YAN, ÜST, ALT, RAF)
  @HiveField(2)
  PartType get type;
  @override

  /// Orijinal genişlik (mm) - hesaplama sonrası
  @HiveField(3)
  double get originalWidth;
  @override

  /// Orijinal yükseklik (mm) - hesaplama sonrası
  @HiveField(4)
  double get originalHeight;
  @override

  /// Final genişlik (mm) - grain normalleştirme sonrası
  @HiveField(5)
  double get finalWidth;
  @override

  /// Final yükseklik (mm) - grain normalleştirme sonrası
  @HiveField(6)
  double get finalHeight;
  @override

  /// Adet sayısı
  @HiveField(7)
  int get quantity;
  @override

  /// Grain yönü
  @HiveField(8)
  GrainDirection get grainDirection;
  @override

  /// Grain normalleştirme için döndürülmüş mü?
  @HiveField(9)
  bool get isRotated;
  @override // ====== EDGE BANDING (Kenar Bandı) ======
  /// Üst kenar bandı
  @HiveField(10)
  bool get topEdge;
  @override

  /// Alt kenar bandı
  @HiveField(11)
  bool get bottomEdge;
  @override

  /// Sol kenar bandı
  @HiveField(12)
  bool get leftEdge;
  @override

  /// Sağ kenar bandı
  @HiveField(13)
  bool get rightEdge;
  @override
  @JsonKey(ignore: true)
  _$$PartImplCopyWith<_$PartImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
