// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lumber_material.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$LumberMaterial {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  double get thickness => throw _privateConstructorUsedError; // mm
  double get width => throw _privateConstructorUsedError; // mm
  double get length =>
      throw _privateConstructorUsedError; // mm (stok boyu genelde 3000mm vs olur ama burada profilin genişliği önemli)
  LumberType get type => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $LumberMaterialCopyWith<LumberMaterial> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LumberMaterialCopyWith<$Res> {
  factory $LumberMaterialCopyWith(
          LumberMaterial value, $Res Function(LumberMaterial) then) =
      _$LumberMaterialCopyWithImpl<$Res, LumberMaterial>;
  @useResult
  $Res call(
      {String id,
      String name,
      double thickness,
      double width,
      double length,
      LumberType type,
      String description});
}

/// @nodoc
class _$LumberMaterialCopyWithImpl<$Res, $Val extends LumberMaterial>
    implements $LumberMaterialCopyWith<$Res> {
  _$LumberMaterialCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? thickness = null,
    Object? width = null,
    Object? length = null,
    Object? type = null,
    Object? description = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      thickness: null == thickness
          ? _value.thickness
          : thickness // ignore: cast_nullable_to_non_nullable
              as double,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as double,
      length: null == length
          ? _value.length
          : length // ignore: cast_nullable_to_non_nullable
              as double,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as LumberType,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LumberMaterialImplCopyWith<$Res>
    implements $LumberMaterialCopyWith<$Res> {
  factory _$$LumberMaterialImplCopyWith(_$LumberMaterialImpl value,
          $Res Function(_$LumberMaterialImpl) then) =
      __$$LumberMaterialImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      double thickness,
      double width,
      double length,
      LumberType type,
      String description});
}

/// @nodoc
class __$$LumberMaterialImplCopyWithImpl<$Res>
    extends _$LumberMaterialCopyWithImpl<$Res, _$LumberMaterialImpl>
    implements _$$LumberMaterialImplCopyWith<$Res> {
  __$$LumberMaterialImplCopyWithImpl(
      _$LumberMaterialImpl _value, $Res Function(_$LumberMaterialImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? thickness = null,
    Object? width = null,
    Object? length = null,
    Object? type = null,
    Object? description = null,
  }) {
    return _then(_$LumberMaterialImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      thickness: null == thickness
          ? _value.thickness
          : thickness // ignore: cast_nullable_to_non_nullable
              as double,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as double,
      length: null == length
          ? _value.length
          : length // ignore: cast_nullable_to_non_nullable
              as double,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as LumberType,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$LumberMaterialImpl implements _LumberMaterial {
  const _$LumberMaterialImpl(
      {required this.id,
      required this.name,
      required this.thickness,
      required this.width,
      required this.length,
      required this.type,
      required this.description});

  @override
  final String id;
  @override
  final String name;
  @override
  final double thickness;
// mm
  @override
  final double width;
// mm
  @override
  final double length;
// mm (stok boyu genelde 3000mm vs olur ama burada profilin genişliği önemli)
  @override
  final LumberType type;
  @override
  final String description;

  @override
  String toString() {
    return 'LumberMaterial(id: $id, name: $name, thickness: $thickness, width: $width, length: $length, type: $type, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LumberMaterialImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.thickness, thickness) ||
                other.thickness == thickness) &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.length, length) || other.length == length) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, id, name, thickness, width, length, type, description);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LumberMaterialImplCopyWith<_$LumberMaterialImpl> get copyWith =>
      __$$LumberMaterialImplCopyWithImpl<_$LumberMaterialImpl>(
          this, _$identity);
}

abstract class _LumberMaterial implements LumberMaterial {
  const factory _LumberMaterial(
      {required final String id,
      required final String name,
      required final double thickness,
      required final double width,
      required final double length,
      required final LumberType type,
      required final String description}) = _$LumberMaterialImpl;

  @override
  String get id;
  @override
  String get name;
  @override
  double get thickness;
  @override // mm
  double get width;
  @override // mm
  double get length;
  @override // mm (stok boyu genelde 3000mm vs olur ama burada profilin genişliği önemli)
  LumberType get type;
  @override
  String get description;
  @override
  @JsonKey(ignore: true)
  _$$LumberMaterialImplCopyWith<_$LumberMaterialImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
