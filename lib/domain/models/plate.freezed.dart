// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plate.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Plate _$PlateFromJson(Map<String, dynamic> json) {
  return _Plate.fromJson(json);
}

/// @nodoc
mixin _$Plate {
  /// Plaka genişliği (mm)
  @HiveField(0)
  double get width => throw _privateConstructorUsedError;

  /// Plaka yüksekliği (mm)
  @HiveField(1)
  double get height => throw _privateConstructorUsedError;

  /// Grain (doku) yönü
  @HiveField(2)
  GrainDirection get grainDirection => throw _privateConstructorUsedError;

  /// Plaka birim fiyatı (TL)
  @HiveField(3)
  double get pricePerPlate => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PlateCopyWith<Plate> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlateCopyWith<$Res> {
  factory $PlateCopyWith(Plate value, $Res Function(Plate) then) =
      _$PlateCopyWithImpl<$Res, Plate>;
  @useResult
  $Res call(
      {@HiveField(0) double width,
      @HiveField(1) double height,
      @HiveField(2) GrainDirection grainDirection,
      @HiveField(3) double pricePerPlate});
}

/// @nodoc
class _$PlateCopyWithImpl<$Res, $Val extends Plate>
    implements $PlateCopyWith<$Res> {
  _$PlateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? width = null,
    Object? height = null,
    Object? grainDirection = null,
    Object? pricePerPlate = null,
  }) {
    return _then(_value.copyWith(
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as double,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as double,
      grainDirection: null == grainDirection
          ? _value.grainDirection
          : grainDirection // ignore: cast_nullable_to_non_nullable
              as GrainDirection,
      pricePerPlate: null == pricePerPlate
          ? _value.pricePerPlate
          : pricePerPlate // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PlateImplCopyWith<$Res> implements $PlateCopyWith<$Res> {
  factory _$$PlateImplCopyWith(
          _$PlateImpl value, $Res Function(_$PlateImpl) then) =
      __$$PlateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) double width,
      @HiveField(1) double height,
      @HiveField(2) GrainDirection grainDirection,
      @HiveField(3) double pricePerPlate});
}

/// @nodoc
class __$$PlateImplCopyWithImpl<$Res>
    extends _$PlateCopyWithImpl<$Res, _$PlateImpl>
    implements _$$PlateImplCopyWith<$Res> {
  __$$PlateImplCopyWithImpl(
      _$PlateImpl _value, $Res Function(_$PlateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? width = null,
    Object? height = null,
    Object? grainDirection = null,
    Object? pricePerPlate = null,
  }) {
    return _then(_$PlateImpl(
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as double,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as double,
      grainDirection: null == grainDirection
          ? _value.grainDirection
          : grainDirection // ignore: cast_nullable_to_non_nullable
              as GrainDirection,
      pricePerPlate: null == pricePerPlate
          ? _value.pricePerPlate
          : pricePerPlate // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PlateImpl extends _Plate {
  const _$PlateImpl(
      {@HiveField(0) required this.width,
      @HiveField(1) required this.height,
      @HiveField(2) required this.grainDirection,
      @HiveField(3) required this.pricePerPlate})
      : super._();

  factory _$PlateImpl.fromJson(Map<String, dynamic> json) =>
      _$$PlateImplFromJson(json);

  /// Plaka genişliği (mm)
  @override
  @HiveField(0)
  final double width;

  /// Plaka yüksekliği (mm)
  @override
  @HiveField(1)
  final double height;

  /// Grain (doku) yönü
  @override
  @HiveField(2)
  final GrainDirection grainDirection;

  /// Plaka birim fiyatı (TL)
  @override
  @HiveField(3)
  final double pricePerPlate;

  @override
  String toString() {
    return 'Plate(width: $width, height: $height, grainDirection: $grainDirection, pricePerPlate: $pricePerPlate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlateImpl &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.height, height) || other.height == height) &&
            (identical(other.grainDirection, grainDirection) ||
                other.grainDirection == grainDirection) &&
            (identical(other.pricePerPlate, pricePerPlate) ||
                other.pricePerPlate == pricePerPlate));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, width, height, grainDirection, pricePerPlate);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PlateImplCopyWith<_$PlateImpl> get copyWith =>
      __$$PlateImplCopyWithImpl<_$PlateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PlateImplToJson(
      this,
    );
  }
}

abstract class _Plate extends Plate {
  const factory _Plate(
      {@HiveField(0) required final double width,
      @HiveField(1) required final double height,
      @HiveField(2) required final GrainDirection grainDirection,
      @HiveField(3) required final double pricePerPlate}) = _$PlateImpl;
  const _Plate._() : super._();

  factory _Plate.fromJson(Map<String, dynamic> json) = _$PlateImpl.fromJson;

  @override

  /// Plaka genişliği (mm)
  @HiveField(0)
  double get width;
  @override

  /// Plaka yüksekliği (mm)
  @HiveField(1)
  double get height;
  @override

  /// Grain (doku) yönü
  @HiveField(2)
  GrainDirection get grainDirection;
  @override

  /// Plaka birim fiyatı (TL)
  @HiveField(3)
  double get pricePerPlate;
  @override
  @JsonKey(ignore: true)
  _$$PlateImplCopyWith<_$PlateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
