// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plate_layout.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PlateLayout _$PlateLayoutFromJson(Map<String, dynamic> json) {
  return _PlateLayout.fromJson(json);
}

/// @nodoc
mixin _$PlateLayout {
  /// Plaka indeksi (0-indexed)
  @HiveField(0)
  int get plateId => throw _privateConstructorUsedError;

  /// Yerleştirilmiş parçalar
  @HiveField(1)
  List<PlacedPiece> get placedPieces => throw _privateConstructorUsedError;

  /// Boş dikdörtgenler (bin packing için)
  @HiveField(2)
  List<Rectangle> get freeRectangles => throw _privateConstructorUsedError;

  /// Kullanılan alan (mm²)
  @HiveField(3)
  double get usedArea => throw _privateConstructorUsedError;

  /// Fire alanı (mm²)
  @HiveField(4)
  double get wasteArea => throw _privateConstructorUsedError;

  /// Yeniden kullanılabilir parçalar (Firez)
  @HiveField(5)
  List<Rectangle> get firezRectangles => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PlateLayoutCopyWith<PlateLayout> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlateLayoutCopyWith<$Res> {
  factory $PlateLayoutCopyWith(
          PlateLayout value, $Res Function(PlateLayout) then) =
      _$PlateLayoutCopyWithImpl<$Res, PlateLayout>;
  @useResult
  $Res call(
      {@HiveField(0) int plateId,
      @HiveField(1) List<PlacedPiece> placedPieces,
      @HiveField(2) List<Rectangle> freeRectangles,
      @HiveField(3) double usedArea,
      @HiveField(4) double wasteArea,
      @HiveField(5) List<Rectangle> firezRectangles});
}

/// @nodoc
class _$PlateLayoutCopyWithImpl<$Res, $Val extends PlateLayout>
    implements $PlateLayoutCopyWith<$Res> {
  _$PlateLayoutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? plateId = null,
    Object? placedPieces = null,
    Object? freeRectangles = null,
    Object? usedArea = null,
    Object? wasteArea = null,
    Object? firezRectangles = null,
  }) {
    return _then(_value.copyWith(
      plateId: null == plateId
          ? _value.plateId
          : plateId // ignore: cast_nullable_to_non_nullable
              as int,
      placedPieces: null == placedPieces
          ? _value.placedPieces
          : placedPieces // ignore: cast_nullable_to_non_nullable
              as List<PlacedPiece>,
      freeRectangles: null == freeRectangles
          ? _value.freeRectangles
          : freeRectangles // ignore: cast_nullable_to_non_nullable
              as List<Rectangle>,
      usedArea: null == usedArea
          ? _value.usedArea
          : usedArea // ignore: cast_nullable_to_non_nullable
              as double,
      wasteArea: null == wasteArea
          ? _value.wasteArea
          : wasteArea // ignore: cast_nullable_to_non_nullable
              as double,
      firezRectangles: null == firezRectangles
          ? _value.firezRectangles
          : firezRectangles // ignore: cast_nullable_to_non_nullable
              as List<Rectangle>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PlateLayoutImplCopyWith<$Res>
    implements $PlateLayoutCopyWith<$Res> {
  factory _$$PlateLayoutImplCopyWith(
          _$PlateLayoutImpl value, $Res Function(_$PlateLayoutImpl) then) =
      __$$PlateLayoutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) int plateId,
      @HiveField(1) List<PlacedPiece> placedPieces,
      @HiveField(2) List<Rectangle> freeRectangles,
      @HiveField(3) double usedArea,
      @HiveField(4) double wasteArea,
      @HiveField(5) List<Rectangle> firezRectangles});
}

/// @nodoc
class __$$PlateLayoutImplCopyWithImpl<$Res>
    extends _$PlateLayoutCopyWithImpl<$Res, _$PlateLayoutImpl>
    implements _$$PlateLayoutImplCopyWith<$Res> {
  __$$PlateLayoutImplCopyWithImpl(
      _$PlateLayoutImpl _value, $Res Function(_$PlateLayoutImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? plateId = null,
    Object? placedPieces = null,
    Object? freeRectangles = null,
    Object? usedArea = null,
    Object? wasteArea = null,
    Object? firezRectangles = null,
  }) {
    return _then(_$PlateLayoutImpl(
      plateId: null == plateId
          ? _value.plateId
          : plateId // ignore: cast_nullable_to_non_nullable
              as int,
      placedPieces: null == placedPieces
          ? _value._placedPieces
          : placedPieces // ignore: cast_nullable_to_non_nullable
              as List<PlacedPiece>,
      freeRectangles: null == freeRectangles
          ? _value._freeRectangles
          : freeRectangles // ignore: cast_nullable_to_non_nullable
              as List<Rectangle>,
      usedArea: null == usedArea
          ? _value.usedArea
          : usedArea // ignore: cast_nullable_to_non_nullable
              as double,
      wasteArea: null == wasteArea
          ? _value.wasteArea
          : wasteArea // ignore: cast_nullable_to_non_nullable
              as double,
      firezRectangles: null == firezRectangles
          ? _value._firezRectangles
          : firezRectangles // ignore: cast_nullable_to_non_nullable
              as List<Rectangle>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PlateLayoutImpl extends _PlateLayout {
  const _$PlateLayoutImpl(
      {@HiveField(0) required this.plateId,
      @HiveField(1) final List<PlacedPiece> placedPieces = const [],
      @HiveField(2) final List<Rectangle> freeRectangles = const [],
      @HiveField(3) this.usedArea = 0.0,
      @HiveField(4) this.wasteArea = 0.0,
      @HiveField(5) final List<Rectangle> firezRectangles = const []})
      : _placedPieces = placedPieces,
        _freeRectangles = freeRectangles,
        _firezRectangles = firezRectangles,
        super._();

  factory _$PlateLayoutImpl.fromJson(Map<String, dynamic> json) =>
      _$$PlateLayoutImplFromJson(json);

  /// Plaka indeksi (0-indexed)
  @override
  @HiveField(0)
  final int plateId;

  /// Yerleştirilmiş parçalar
  final List<PlacedPiece> _placedPieces;

  /// Yerleştirilmiş parçalar
  @override
  @JsonKey()
  @HiveField(1)
  List<PlacedPiece> get placedPieces {
    if (_placedPieces is EqualUnmodifiableListView) return _placedPieces;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_placedPieces);
  }

  /// Boş dikdörtgenler (bin packing için)
  final List<Rectangle> _freeRectangles;

  /// Boş dikdörtgenler (bin packing için)
  @override
  @JsonKey()
  @HiveField(2)
  List<Rectangle> get freeRectangles {
    if (_freeRectangles is EqualUnmodifiableListView) return _freeRectangles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_freeRectangles);
  }

  /// Kullanılan alan (mm²)
  @override
  @JsonKey()
  @HiveField(3)
  final double usedArea;

  /// Fire alanı (mm²)
  @override
  @JsonKey()
  @HiveField(4)
  final double wasteArea;

  /// Yeniden kullanılabilir parçalar (Firez)
  final List<Rectangle> _firezRectangles;

  /// Yeniden kullanılabilir parçalar (Firez)
  @override
  @JsonKey()
  @HiveField(5)
  List<Rectangle> get firezRectangles {
    if (_firezRectangles is EqualUnmodifiableListView) return _firezRectangles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_firezRectangles);
  }

  @override
  String toString() {
    return 'PlateLayout(plateId: $plateId, placedPieces: $placedPieces, freeRectangles: $freeRectangles, usedArea: $usedArea, wasteArea: $wasteArea, firezRectangles: $firezRectangles)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlateLayoutImpl &&
            (identical(other.plateId, plateId) || other.plateId == plateId) &&
            const DeepCollectionEquality()
                .equals(other._placedPieces, _placedPieces) &&
            const DeepCollectionEquality()
                .equals(other._freeRectangles, _freeRectangles) &&
            (identical(other.usedArea, usedArea) ||
                other.usedArea == usedArea) &&
            (identical(other.wasteArea, wasteArea) ||
                other.wasteArea == wasteArea) &&
            const DeepCollectionEquality()
                .equals(other._firezRectangles, _firezRectangles));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      plateId,
      const DeepCollectionEquality().hash(_placedPieces),
      const DeepCollectionEquality().hash(_freeRectangles),
      usedArea,
      wasteArea,
      const DeepCollectionEquality().hash(_firezRectangles));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PlateLayoutImplCopyWith<_$PlateLayoutImpl> get copyWith =>
      __$$PlateLayoutImplCopyWithImpl<_$PlateLayoutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PlateLayoutImplToJson(
      this,
    );
  }
}

abstract class _PlateLayout extends PlateLayout {
  const factory _PlateLayout(
      {@HiveField(0) required final int plateId,
      @HiveField(1) final List<PlacedPiece> placedPieces,
      @HiveField(2) final List<Rectangle> freeRectangles,
      @HiveField(3) final double usedArea,
      @HiveField(4) final double wasteArea,
      @HiveField(5) final List<Rectangle> firezRectangles}) = _$PlateLayoutImpl;
  const _PlateLayout._() : super._();

  factory _PlateLayout.fromJson(Map<String, dynamic> json) =
      _$PlateLayoutImpl.fromJson;

  @override

  /// Plaka indeksi (0-indexed)
  @HiveField(0)
  int get plateId;
  @override

  /// Yerleştirilmiş parçalar
  @HiveField(1)
  List<PlacedPiece> get placedPieces;
  @override

  /// Boş dikdörtgenler (bin packing için)
  @HiveField(2)
  List<Rectangle> get freeRectangles;
  @override

  /// Kullanılan alan (mm²)
  @HiveField(3)
  double get usedArea;
  @override

  /// Fire alanı (mm²)
  @HiveField(4)
  double get wasteArea;
  @override

  /// Yeniden kullanılabilir parçalar (Firez)
  @HiveField(5)
  List<Rectangle> get firezRectangles;
  @override
  @JsonKey(ignore: true)
  _$$PlateLayoutImplCopyWith<_$PlateLayoutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
