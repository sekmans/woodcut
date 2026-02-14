// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'material.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Material _$MaterialFromJson(Map<String, dynamic> json) {
  return _Material.fromJson(json);
}

/// @nodoc
mixin _$Material {
  /// Malzeme kalınlığı (mm)
  @HiveField(0)
  double get thickness => throw _privateConstructorUsedError;

  /// Grain (doku) yönü
  @HiveField(1)
  GrainDirection get grainDirection => throw _privateConstructorUsedError;

  /// Malzeme adı (örn: "18mm MDF")
  @HiveField(2)
  String get name => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MaterialCopyWith<Material> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MaterialCopyWith<$Res> {
  factory $MaterialCopyWith(Material value, $Res Function(Material) then) =
      _$MaterialCopyWithImpl<$Res, Material>;
  @useResult
  $Res call(
      {@HiveField(0) double thickness,
      @HiveField(1) GrainDirection grainDirection,
      @HiveField(2) String name});
}

/// @nodoc
class _$MaterialCopyWithImpl<$Res, $Val extends Material>
    implements $MaterialCopyWith<$Res> {
  _$MaterialCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? thickness = null,
    Object? grainDirection = null,
    Object? name = null,
  }) {
    return _then(_value.copyWith(
      thickness: null == thickness
          ? _value.thickness
          : thickness // ignore: cast_nullable_to_non_nullable
              as double,
      grainDirection: null == grainDirection
          ? _value.grainDirection
          : grainDirection // ignore: cast_nullable_to_non_nullable
              as GrainDirection,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MaterialImplCopyWith<$Res>
    implements $MaterialCopyWith<$Res> {
  factory _$$MaterialImplCopyWith(
          _$MaterialImpl value, $Res Function(_$MaterialImpl) then) =
      __$$MaterialImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) double thickness,
      @HiveField(1) GrainDirection grainDirection,
      @HiveField(2) String name});
}

/// @nodoc
class __$$MaterialImplCopyWithImpl<$Res>
    extends _$MaterialCopyWithImpl<$Res, _$MaterialImpl>
    implements _$$MaterialImplCopyWith<$Res> {
  __$$MaterialImplCopyWithImpl(
      _$MaterialImpl _value, $Res Function(_$MaterialImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? thickness = null,
    Object? grainDirection = null,
    Object? name = null,
  }) {
    return _then(_$MaterialImpl(
      thickness: null == thickness
          ? _value.thickness
          : thickness // ignore: cast_nullable_to_non_nullable
              as double,
      grainDirection: null == grainDirection
          ? _value.grainDirection
          : grainDirection // ignore: cast_nullable_to_non_nullable
              as GrainDirection,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MaterialImpl implements _Material {
  const _$MaterialImpl(
      {@HiveField(0) required this.thickness,
      @HiveField(1) required this.grainDirection,
      @HiveField(2) required this.name});

  factory _$MaterialImpl.fromJson(Map<String, dynamic> json) =>
      _$$MaterialImplFromJson(json);

  /// Malzeme kalınlığı (mm)
  @override
  @HiveField(0)
  final double thickness;

  /// Grain (doku) yönü
  @override
  @HiveField(1)
  final GrainDirection grainDirection;

  /// Malzeme adı (örn: "18mm MDF")
  @override
  @HiveField(2)
  final String name;

  @override
  String toString() {
    return 'Material(thickness: $thickness, grainDirection: $grainDirection, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MaterialImpl &&
            (identical(other.thickness, thickness) ||
                other.thickness == thickness) &&
            (identical(other.grainDirection, grainDirection) ||
                other.grainDirection == grainDirection) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, thickness, grainDirection, name);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MaterialImplCopyWith<_$MaterialImpl> get copyWith =>
      __$$MaterialImplCopyWithImpl<_$MaterialImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MaterialImplToJson(
      this,
    );
  }
}

abstract class _Material implements Material {
  const factory _Material(
      {@HiveField(0) required final double thickness,
      @HiveField(1) required final GrainDirection grainDirection,
      @HiveField(2) required final String name}) = _$MaterialImpl;

  factory _Material.fromJson(Map<String, dynamic> json) =
      _$MaterialImpl.fromJson;

  @override

  /// Malzeme kalınlığı (mm)
  @HiveField(0)
  double get thickness;
  @override

  /// Grain (doku) yönü
  @HiveField(1)
  GrainDirection get grainDirection;
  @override

  /// Malzeme adı (örn: "18mm MDF")
  @HiveField(2)
  String get name;
  @override
  @JsonKey(ignore: true)
  _$$MaterialImplCopyWith<_$MaterialImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
