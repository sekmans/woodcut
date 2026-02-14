// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rectangle.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Rectangle _$RectangleFromJson(Map<String, dynamic> json) {
  return _Rectangle.fromJson(json);
}

/// @nodoc
mixin _$Rectangle {
  /// X koordinatı (mm)
  @HiveField(0)
  double get x => throw _privateConstructorUsedError;

  /// Y koordinatı (mm)
  @HiveField(1)
  double get y => throw _privateConstructorUsedError;

  /// Genişlik (mm)
  @HiveField(2)
  double get width => throw _privateConstructorUsedError;

  /// Yükseklik (mm)
  @HiveField(3)
  double get height => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RectangleCopyWith<Rectangle> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RectangleCopyWith<$Res> {
  factory $RectangleCopyWith(Rectangle value, $Res Function(Rectangle) then) =
      _$RectangleCopyWithImpl<$Res, Rectangle>;
  @useResult
  $Res call(
      {@HiveField(0) double x,
      @HiveField(1) double y,
      @HiveField(2) double width,
      @HiveField(3) double height});
}

/// @nodoc
class _$RectangleCopyWithImpl<$Res, $Val extends Rectangle>
    implements $RectangleCopyWith<$Res> {
  _$RectangleCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? x = null,
    Object? y = null,
    Object? width = null,
    Object? height = null,
  }) {
    return _then(_value.copyWith(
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RectangleImplCopyWith<$Res>
    implements $RectangleCopyWith<$Res> {
  factory _$$RectangleImplCopyWith(
          _$RectangleImpl value, $Res Function(_$RectangleImpl) then) =
      __$$RectangleImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) double x,
      @HiveField(1) double y,
      @HiveField(2) double width,
      @HiveField(3) double height});
}

/// @nodoc
class __$$RectangleImplCopyWithImpl<$Res>
    extends _$RectangleCopyWithImpl<$Res, _$RectangleImpl>
    implements _$$RectangleImplCopyWith<$Res> {
  __$$RectangleImplCopyWithImpl(
      _$RectangleImpl _value, $Res Function(_$RectangleImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? x = null,
    Object? y = null,
    Object? width = null,
    Object? height = null,
  }) {
    return _then(_$RectangleImpl(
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
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RectangleImpl extends _Rectangle {
  const _$RectangleImpl(
      {@HiveField(0) required this.x,
      @HiveField(1) required this.y,
      @HiveField(2) required this.width,
      @HiveField(3) required this.height})
      : super._();

  factory _$RectangleImpl.fromJson(Map<String, dynamic> json) =>
      _$$RectangleImplFromJson(json);

  /// X koordinatı (mm)
  @override
  @HiveField(0)
  final double x;

  /// Y koordinatı (mm)
  @override
  @HiveField(1)
  final double y;

  /// Genişlik (mm)
  @override
  @HiveField(2)
  final double width;

  /// Yükseklik (mm)
  @override
  @HiveField(3)
  final double height;

  @override
  String toString() {
    return 'Rectangle(x: $x, y: $y, width: $width, height: $height)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RectangleImpl &&
            (identical(other.x, x) || other.x == x) &&
            (identical(other.y, y) || other.y == y) &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.height, height) || other.height == height));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, x, y, width, height);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RectangleImplCopyWith<_$RectangleImpl> get copyWith =>
      __$$RectangleImplCopyWithImpl<_$RectangleImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RectangleImplToJson(
      this,
    );
  }
}

abstract class _Rectangle extends Rectangle {
  const factory _Rectangle(
      {@HiveField(0) required final double x,
      @HiveField(1) required final double y,
      @HiveField(2) required final double width,
      @HiveField(3) required final double height}) = _$RectangleImpl;
  const _Rectangle._() : super._();

  factory _Rectangle.fromJson(Map<String, dynamic> json) =
      _$RectangleImpl.fromJson;

  @override

  /// X koordinatı (mm)
  @HiveField(0)
  double get x;
  @override

  /// Y koordinatı (mm)
  @HiveField(1)
  double get y;
  @override

  /// Genişlik (mm)
  @HiveField(2)
  double get width;
  @override

  /// Yükseklik (mm)
  @HiveField(3)
  double get height;
  @override
  @JsonKey(ignore: true)
  _$$RectangleImplCopyWith<_$RectangleImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
