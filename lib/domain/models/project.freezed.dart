// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Project _$ProjectFromJson(Map<String, dynamic> json) {
  return _Project.fromJson(json);
}

/// @nodoc
mixin _$Project {
  /// Benzersiz proje kimliği
  @HiveField(0)
  String get id => throw _privateConstructorUsedError;

  /// Proje adı
  @HiveField(1)
  String get name => throw _privateConstructorUsedError;

  /// Dış genişlik (mm)
  @HiveField(2)
  double get externalWidth => throw _privateConstructorUsedError;

  /// Dış yükseklik (mm)
  @HiveField(3)
  double get externalHeight => throw _privateConstructorUsedError;

  /// Dış derinlik (mm)
  @HiveField(4)
  double get externalDepth => throw _privateConstructorUsedError;

  /// Ara raf adedi (üst/alt hariç)
  @HiveField(5)
  int get shelfCount => throw _privateConstructorUsedError;

  /// Malzeme bilgisi
  @HiveField(6)
  Material get material => throw _privateConstructorUsedError;

  /// Plaka bilgisi
  @HiveField(7)
  Plate get plate => throw _privateConstructorUsedError;

  /// Testere kesim payı (mm)
  @HiveField(8)
  double get sawKerf => throw _privateConstructorUsedError;

  /// Hesaplanan parçalar
  @HiveField(9)
  List<Part> get parts => throw _privateConstructorUsedError;

  /// Kesim planı (hesaplandıysa)
  @HiveField(10)
  CuttingPlan? get cuttingPlan => throw _privateConstructorUsedError;

  /// Oluşturulma tarihi
  @HiveField(11)
  DateTime? get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProjectCopyWith<Project> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProjectCopyWith<$Res> {
  factory $ProjectCopyWith(Project value, $Res Function(Project) then) =
      _$ProjectCopyWithImpl<$Res, Project>;
  @useResult
  $Res call(
      {@HiveField(0) String id,
      @HiveField(1) String name,
      @HiveField(2) double externalWidth,
      @HiveField(3) double externalHeight,
      @HiveField(4) double externalDepth,
      @HiveField(5) int shelfCount,
      @HiveField(6) Material material,
      @HiveField(7) Plate plate,
      @HiveField(8) double sawKerf,
      @HiveField(9) List<Part> parts,
      @HiveField(10) CuttingPlan? cuttingPlan,
      @HiveField(11) DateTime? createdAt});

  $MaterialCopyWith<$Res> get material;
  $PlateCopyWith<$Res> get plate;
  $CuttingPlanCopyWith<$Res>? get cuttingPlan;
}

/// @nodoc
class _$ProjectCopyWithImpl<$Res, $Val extends Project>
    implements $ProjectCopyWith<$Res> {
  _$ProjectCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? externalWidth = null,
    Object? externalHeight = null,
    Object? externalDepth = null,
    Object? shelfCount = null,
    Object? material = null,
    Object? plate = null,
    Object? sawKerf = null,
    Object? parts = null,
    Object? cuttingPlan = freezed,
    Object? createdAt = freezed,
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
      externalWidth: null == externalWidth
          ? _value.externalWidth
          : externalWidth // ignore: cast_nullable_to_non_nullable
              as double,
      externalHeight: null == externalHeight
          ? _value.externalHeight
          : externalHeight // ignore: cast_nullable_to_non_nullable
              as double,
      externalDepth: null == externalDepth
          ? _value.externalDepth
          : externalDepth // ignore: cast_nullable_to_non_nullable
              as double,
      shelfCount: null == shelfCount
          ? _value.shelfCount
          : shelfCount // ignore: cast_nullable_to_non_nullable
              as int,
      material: null == material
          ? _value.material
          : material // ignore: cast_nullable_to_non_nullable
              as Material,
      plate: null == plate
          ? _value.plate
          : plate // ignore: cast_nullable_to_non_nullable
              as Plate,
      sawKerf: null == sawKerf
          ? _value.sawKerf
          : sawKerf // ignore: cast_nullable_to_non_nullable
              as double,
      parts: null == parts
          ? _value.parts
          : parts // ignore: cast_nullable_to_non_nullable
              as List<Part>,
      cuttingPlan: freezed == cuttingPlan
          ? _value.cuttingPlan
          : cuttingPlan // ignore: cast_nullable_to_non_nullable
              as CuttingPlan?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $MaterialCopyWith<$Res> get material {
    return $MaterialCopyWith<$Res>(_value.material, (value) {
      return _then(_value.copyWith(material: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $PlateCopyWith<$Res> get plate {
    return $PlateCopyWith<$Res>(_value.plate, (value) {
      return _then(_value.copyWith(plate: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $CuttingPlanCopyWith<$Res>? get cuttingPlan {
    if (_value.cuttingPlan == null) {
      return null;
    }

    return $CuttingPlanCopyWith<$Res>(_value.cuttingPlan!, (value) {
      return _then(_value.copyWith(cuttingPlan: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ProjectImplCopyWith<$Res> implements $ProjectCopyWith<$Res> {
  factory _$$ProjectImplCopyWith(
          _$ProjectImpl value, $Res Function(_$ProjectImpl) then) =
      __$$ProjectImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String id,
      @HiveField(1) String name,
      @HiveField(2) double externalWidth,
      @HiveField(3) double externalHeight,
      @HiveField(4) double externalDepth,
      @HiveField(5) int shelfCount,
      @HiveField(6) Material material,
      @HiveField(7) Plate plate,
      @HiveField(8) double sawKerf,
      @HiveField(9) List<Part> parts,
      @HiveField(10) CuttingPlan? cuttingPlan,
      @HiveField(11) DateTime? createdAt});

  @override
  $MaterialCopyWith<$Res> get material;
  @override
  $PlateCopyWith<$Res> get plate;
  @override
  $CuttingPlanCopyWith<$Res>? get cuttingPlan;
}

/// @nodoc
class __$$ProjectImplCopyWithImpl<$Res>
    extends _$ProjectCopyWithImpl<$Res, _$ProjectImpl>
    implements _$$ProjectImplCopyWith<$Res> {
  __$$ProjectImplCopyWithImpl(
      _$ProjectImpl _value, $Res Function(_$ProjectImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? externalWidth = null,
    Object? externalHeight = null,
    Object? externalDepth = null,
    Object? shelfCount = null,
    Object? material = null,
    Object? plate = null,
    Object? sawKerf = null,
    Object? parts = null,
    Object? cuttingPlan = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_$ProjectImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      externalWidth: null == externalWidth
          ? _value.externalWidth
          : externalWidth // ignore: cast_nullable_to_non_nullable
              as double,
      externalHeight: null == externalHeight
          ? _value.externalHeight
          : externalHeight // ignore: cast_nullable_to_non_nullable
              as double,
      externalDepth: null == externalDepth
          ? _value.externalDepth
          : externalDepth // ignore: cast_nullable_to_non_nullable
              as double,
      shelfCount: null == shelfCount
          ? _value.shelfCount
          : shelfCount // ignore: cast_nullable_to_non_nullable
              as int,
      material: null == material
          ? _value.material
          : material // ignore: cast_nullable_to_non_nullable
              as Material,
      plate: null == plate
          ? _value.plate
          : plate // ignore: cast_nullable_to_non_nullable
              as Plate,
      sawKerf: null == sawKerf
          ? _value.sawKerf
          : sawKerf // ignore: cast_nullable_to_non_nullable
              as double,
      parts: null == parts
          ? _value._parts
          : parts // ignore: cast_nullable_to_non_nullable
              as List<Part>,
      cuttingPlan: freezed == cuttingPlan
          ? _value.cuttingPlan
          : cuttingPlan // ignore: cast_nullable_to_non_nullable
              as CuttingPlan?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProjectImpl extends _Project {
  const _$ProjectImpl(
      {@HiveField(0) required this.id,
      @HiveField(1) this.name = 'Yeni Raf',
      @HiveField(2) required this.externalWidth,
      @HiveField(3) required this.externalHeight,
      @HiveField(4) required this.externalDepth,
      @HiveField(5) required this.shelfCount,
      @HiveField(6) required this.material,
      @HiveField(7) required this.plate,
      @HiveField(8) required this.sawKerf,
      @HiveField(9) final List<Part> parts = const [],
      @HiveField(10) this.cuttingPlan,
      @HiveField(11) this.createdAt})
      : _parts = parts,
        super._();

  factory _$ProjectImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProjectImplFromJson(json);

  /// Benzersiz proje kimliği
  @override
  @HiveField(0)
  final String id;

  /// Proje adı
  @override
  @JsonKey()
  @HiveField(1)
  final String name;

  /// Dış genişlik (mm)
  @override
  @HiveField(2)
  final double externalWidth;

  /// Dış yükseklik (mm)
  @override
  @HiveField(3)
  final double externalHeight;

  /// Dış derinlik (mm)
  @override
  @HiveField(4)
  final double externalDepth;

  /// Ara raf adedi (üst/alt hariç)
  @override
  @HiveField(5)
  final int shelfCount;

  /// Malzeme bilgisi
  @override
  @HiveField(6)
  final Material material;

  /// Plaka bilgisi
  @override
  @HiveField(7)
  final Plate plate;

  /// Testere kesim payı (mm)
  @override
  @HiveField(8)
  final double sawKerf;

  /// Hesaplanan parçalar
  final List<Part> _parts;

  /// Hesaplanan parçalar
  @override
  @JsonKey()
  @HiveField(9)
  List<Part> get parts {
    if (_parts is EqualUnmodifiableListView) return _parts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_parts);
  }

  /// Kesim planı (hesaplandıysa)
  @override
  @HiveField(10)
  final CuttingPlan? cuttingPlan;

  /// Oluşturulma tarihi
  @override
  @HiveField(11)
  final DateTime? createdAt;

  @override
  String toString() {
    return 'Project(id: $id, name: $name, externalWidth: $externalWidth, externalHeight: $externalHeight, externalDepth: $externalDepth, shelfCount: $shelfCount, material: $material, plate: $plate, sawKerf: $sawKerf, parts: $parts, cuttingPlan: $cuttingPlan, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProjectImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.externalWidth, externalWidth) ||
                other.externalWidth == externalWidth) &&
            (identical(other.externalHeight, externalHeight) ||
                other.externalHeight == externalHeight) &&
            (identical(other.externalDepth, externalDepth) ||
                other.externalDepth == externalDepth) &&
            (identical(other.shelfCount, shelfCount) ||
                other.shelfCount == shelfCount) &&
            (identical(other.material, material) ||
                other.material == material) &&
            (identical(other.plate, plate) || other.plate == plate) &&
            (identical(other.sawKerf, sawKerf) || other.sawKerf == sawKerf) &&
            const DeepCollectionEquality().equals(other._parts, _parts) &&
            (identical(other.cuttingPlan, cuttingPlan) ||
                other.cuttingPlan == cuttingPlan) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      externalWidth,
      externalHeight,
      externalDepth,
      shelfCount,
      material,
      plate,
      sawKerf,
      const DeepCollectionEquality().hash(_parts),
      cuttingPlan,
      createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProjectImplCopyWith<_$ProjectImpl> get copyWith =>
      __$$ProjectImplCopyWithImpl<_$ProjectImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProjectImplToJson(
      this,
    );
  }
}

abstract class _Project extends Project {
  const factory _Project(
      {@HiveField(0) required final String id,
      @HiveField(1) final String name,
      @HiveField(2) required final double externalWidth,
      @HiveField(3) required final double externalHeight,
      @HiveField(4) required final double externalDepth,
      @HiveField(5) required final int shelfCount,
      @HiveField(6) required final Material material,
      @HiveField(7) required final Plate plate,
      @HiveField(8) required final double sawKerf,
      @HiveField(9) final List<Part> parts,
      @HiveField(10) final CuttingPlan? cuttingPlan,
      @HiveField(11) final DateTime? createdAt}) = _$ProjectImpl;
  const _Project._() : super._();

  factory _Project.fromJson(Map<String, dynamic> json) = _$ProjectImpl.fromJson;

  @override

  /// Benzersiz proje kimliği
  @HiveField(0)
  String get id;
  @override

  /// Proje adı
  @HiveField(1)
  String get name;
  @override

  /// Dış genişlik (mm)
  @HiveField(2)
  double get externalWidth;
  @override

  /// Dış yükseklik (mm)
  @HiveField(3)
  double get externalHeight;
  @override

  /// Dış derinlik (mm)
  @HiveField(4)
  double get externalDepth;
  @override

  /// Ara raf adedi (üst/alt hariç)
  @HiveField(5)
  int get shelfCount;
  @override

  /// Malzeme bilgisi
  @HiveField(6)
  Material get material;
  @override

  /// Plaka bilgisi
  @HiveField(7)
  Plate get plate;
  @override

  /// Testere kesim payı (mm)
  @HiveField(8)
  double get sawKerf;
  @override

  /// Hesaplanan parçalar
  @HiveField(9)
  List<Part> get parts;
  @override

  /// Kesim planı (hesaplandıysa)
  @HiveField(10)
  CuttingPlan? get cuttingPlan;
  @override

  /// Oluşturulma tarihi
  @HiveField(11)
  DateTime? get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$ProjectImplCopyWith<_$ProjectImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
