// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'placed_piece.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PlacedPiece _$PlacedPieceFromJson(Map<String, dynamic> json) {
  return _PlacedPiece.fromJson(json);
}

/// @nodoc
mixin _$PlacedPiece {
  /// Orijinal parça kimliği
  @HiveField(0)
  String get partId => throw _privateConstructorUsedError;

  /// X koordinatı (mm) - sol üst köşe
  @HiveField(1)
  double get x => throw _privateConstructorUsedError;

  /// Y koordinatı (mm) - sol üst köşe
  @HiveField(2)
  double get y => throw _privateConstructorUsedError;

  /// Genişlik (mm)
  @HiveField(3)
  double get width => throw _privateConstructorUsedError;

  /// Yükseklik (mm)
  @HiveField(4)
  double get height => throw _privateConstructorUsedError;

  /// Hangi plakada olduğu (0-indexed)
  @HiveField(5)
  int get plateIndex => throw _privateConstructorUsedError;

  /// Parça tipi (görselleştirme için)
  @HiveField(6)
  PartType get partType => throw _privateConstructorUsedError;

  /// Döndürüldü mü?
  @HiveField(7)
  bool get isRotated => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PlacedPieceCopyWith<PlacedPiece> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlacedPieceCopyWith<$Res> {
  factory $PlacedPieceCopyWith(
          PlacedPiece value, $Res Function(PlacedPiece) then) =
      _$PlacedPieceCopyWithImpl<$Res, PlacedPiece>;
  @useResult
  $Res call(
      {@HiveField(0) String partId,
      @HiveField(1) double x,
      @HiveField(2) double y,
      @HiveField(3) double width,
      @HiveField(4) double height,
      @HiveField(5) int plateIndex,
      @HiveField(6) PartType partType,
      @HiveField(7) bool isRotated});
}

/// @nodoc
class _$PlacedPieceCopyWithImpl<$Res, $Val extends PlacedPiece>
    implements $PlacedPieceCopyWith<$Res> {
  _$PlacedPieceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? partId = null,
    Object? x = null,
    Object? y = null,
    Object? width = null,
    Object? height = null,
    Object? plateIndex = null,
    Object? partType = null,
    Object? isRotated = null,
  }) {
    return _then(_value.copyWith(
      partId: null == partId
          ? _value.partId
          : partId // ignore: cast_nullable_to_non_nullable
              as String,
      x: null == x
          ? _value.x
          : x // ignore: cast_nullable_to_non_nullable
              as double,
      y: null == y
          ? _value.y
          : y // ignore: cast_nullable_to_non_nullable
              as double,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as double,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as double,
      plateIndex: null == plateIndex
          ? _value.plateIndex
          : plateIndex // ignore: cast_nullable_to_non_nullable
              as int,
      partType: null == partType
          ? _value.partType
          : partType // ignore: cast_nullable_to_non_nullable
              as PartType,
      isRotated: null == isRotated
          ? _value.isRotated
          : isRotated // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PlacedPieceImplCopyWith<$Res>
    implements $PlacedPieceCopyWith<$Res> {
  factory _$$PlacedPieceImplCopyWith(
          _$PlacedPieceImpl value, $Res Function(_$PlacedPieceImpl) then) =
      __$$PlacedPieceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String partId,
      @HiveField(1) double x,
      @HiveField(2) double y,
      @HiveField(3) double width,
      @HiveField(4) double height,
      @HiveField(5) int plateIndex,
      @HiveField(6) PartType partType,
      @HiveField(7) bool isRotated});
}

/// @nodoc
class __$$PlacedPieceImplCopyWithImpl<$Res>
    extends _$PlacedPieceCopyWithImpl<$Res, _$PlacedPieceImpl>
    implements _$$PlacedPieceImplCopyWith<$Res> {
  __$$PlacedPieceImplCopyWithImpl(
      _$PlacedPieceImpl _value, $Res Function(_$PlacedPieceImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? partId = null,
    Object? x = null,
    Object? y = null,
    Object? width = null,
    Object? height = null,
    Object? plateIndex = null,
    Object? partType = null,
    Object? isRotated = null,
  }) {
    return _then(_$PlacedPieceImpl(
      partId: null == partId
          ? _value.partId
          : partId // ignore: cast_nullable_to_non_nullable
              as String,
      x: null == x
          ? _value.x
          : x // ignore: cast_nullable_to_non_nullable
              as double,
      y: null == y
          ? _value.y
          : y // ignore: cast_nullable_to_non_nullable
              as double,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as double,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as double,
      plateIndex: null == plateIndex
          ? _value.plateIndex
          : plateIndex // ignore: cast_nullable_to_non_nullable
              as int,
      partType: null == partType
          ? _value.partType
          : partType // ignore: cast_nullable_to_non_nullable
              as PartType,
      isRotated: null == isRotated
          ? _value.isRotated
          : isRotated // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PlacedPieceImpl extends _PlacedPiece {
  const _$PlacedPieceImpl(
      {@HiveField(0) required this.partId,
      @HiveField(1) required this.x,
      @HiveField(2) required this.y,
      @HiveField(3) required this.width,
      @HiveField(4) required this.height,
      @HiveField(5) required this.plateIndex,
      @HiveField(6) required this.partType,
      @HiveField(7) this.isRotated = false})
      : super._();

  factory _$PlacedPieceImpl.fromJson(Map<String, dynamic> json) =>
      _$$PlacedPieceImplFromJson(json);

  /// Orijinal parça kimliği
  @override
  @HiveField(0)
  final String partId;

  /// X koordinatı (mm) - sol üst köşe
  @override
  @HiveField(1)
  final double x;

  /// Y koordinatı (mm) - sol üst köşe
  @override
  @HiveField(2)
  final double y;

  /// Genişlik (mm)
  @override
  @HiveField(3)
  final double width;

  /// Yükseklik (mm)
  @override
  @HiveField(4)
  final double height;

  /// Hangi plakada olduğu (0-indexed)
  @override
  @HiveField(5)
  final int plateIndex;

  /// Parça tipi (görselleştirme için)
  @override
  @HiveField(6)
  final PartType partType;

  /// Döndürüldü mü?
  @override
  @JsonKey()
  @HiveField(7)
  final bool isRotated;

  @override
  String toString() {
    return 'PlacedPiece(partId: $partId, x: $x, y: $y, width: $width, height: $height, plateIndex: $plateIndex, partType: $partType, isRotated: $isRotated)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlacedPieceImpl &&
            (identical(other.partId, partId) || other.partId == partId) &&
            (identical(other.x, x) || other.x == x) &&
            (identical(other.y, y) || other.y == y) &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.height, height) || other.height == height) &&
            (identical(other.plateIndex, plateIndex) ||
                other.plateIndex == plateIndex) &&
            (identical(other.partType, partType) ||
                other.partType == partType) &&
            (identical(other.isRotated, isRotated) ||
                other.isRotated == isRotated));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, partId, x, y, width, height,
      plateIndex, partType, isRotated);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PlacedPieceImplCopyWith<_$PlacedPieceImpl> get copyWith =>
      __$$PlacedPieceImplCopyWithImpl<_$PlacedPieceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PlacedPieceImplToJson(
      this,
    );
  }
}

abstract class _PlacedPiece extends PlacedPiece {
  const factory _PlacedPiece(
      {@HiveField(0) required final String partId,
      @HiveField(1) required final double x,
      @HiveField(2) required final double y,
      @HiveField(3) required final double width,
      @HiveField(4) required final double height,
      @HiveField(5) required final int plateIndex,
      @HiveField(6) required final PartType partType,
      @HiveField(7) final bool isRotated}) = _$PlacedPieceImpl;
  const _PlacedPiece._() : super._();

  factory _PlacedPiece.fromJson(Map<String, dynamic> json) =
      _$PlacedPieceImpl.fromJson;

  @override

  /// Orijinal parça kimliği
  @HiveField(0)
  String get partId;
  @override

  /// X koordinatı (mm) - sol üst köşe
  @HiveField(1)
  double get x;
  @override

  /// Y koordinatı (mm) - sol üst köşe
  @HiveField(2)
  double get y;
  @override

  /// Genişlik (mm)
  @HiveField(3)
  double get width;
  @override

  /// Yükseklik (mm)
  @HiveField(4)
  double get height;
  @override

  /// Hangi plakada olduğu (0-indexed)
  @HiveField(5)
  int get plateIndex;
  @override

  /// Parça tipi (görselleştirme için)
  @HiveField(6)
  PartType get partType;
  @override

  /// Döndürüldü mü?
  @HiveField(7)
  bool get isRotated;
  @override
  @JsonKey(ignore: true)
  _$$PlacedPieceImplCopyWith<_$PlacedPieceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
