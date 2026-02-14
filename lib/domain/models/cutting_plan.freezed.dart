// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cutting_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CuttingPlan _$CuttingPlanFromJson(Map<String, dynamic> json) {
  return _CuttingPlan.fromJson(json);
}

/// @nodoc
mixin _$CuttingPlan {
  /// Plaka yerleşimleri
  @HiveField(0)
  List<PlateLayout> get plates => throw _privateConstructorUsedError;

  /// Toplam kullanılan plaka sayısı
  @HiveField(1)
  int get totalPlatesUsed => throw _privateConstructorUsedError;

  /// Toplam parça alanı (m²)
  @HiveField(2)
  double get totalPartsArea => throw _privateConstructorUsedError;

  /// Toplam plaka alanı (m²)
  @HiveField(3)
  double get totalPlateArea => throw _privateConstructorUsedError;

  /// Toplam fire alanı (m²)
  @HiveField(4)
  double get totalWasteArea => throw _privateConstructorUsedError;

  /// Fire oranı (%)
  @HiveField(5)
  double get wastePercentage => throw _privateConstructorUsedError;

  /// Verimlilik (%)
  @HiveField(6)
  double get efficiency => throw _privateConstructorUsedError;

  /// Toplam maliyet (TL)
  @HiveField(7)
  double get totalCost => throw _privateConstructorUsedError;

  /// Sığmayan parçalar
  @HiveField(8)
  List<Part> get unplacedParts => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CuttingPlanCopyWith<CuttingPlan> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CuttingPlanCopyWith<$Res> {
  factory $CuttingPlanCopyWith(
          CuttingPlan value, $Res Function(CuttingPlan) then) =
      _$CuttingPlanCopyWithImpl<$Res, CuttingPlan>;
  @useResult
  $Res call(
      {@HiveField(0) List<PlateLayout> plates,
      @HiveField(1) int totalPlatesUsed,
      @HiveField(2) double totalPartsArea,
      @HiveField(3) double totalPlateArea,
      @HiveField(4) double totalWasteArea,
      @HiveField(5) double wastePercentage,
      @HiveField(6) double efficiency,
      @HiveField(7) double totalCost,
      @HiveField(8) List<Part> unplacedParts});
}

/// @nodoc
class _$CuttingPlanCopyWithImpl<$Res, $Val extends CuttingPlan>
    implements $CuttingPlanCopyWith<$Res> {
  _$CuttingPlanCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? plates = null,
    Object? totalPlatesUsed = null,
    Object? totalPartsArea = null,
    Object? totalPlateArea = null,
    Object? totalWasteArea = null,
    Object? wastePercentage = null,
    Object? efficiency = null,
    Object? totalCost = null,
    Object? unplacedParts = null,
  }) {
    return _then(_value.copyWith(
      plates: null == plates
          ? _value.plates
          : plates // ignore: cast_nullable_to_non_nullable
              as List<PlateLayout>,
      totalPlatesUsed: null == totalPlatesUsed
          ? _value.totalPlatesUsed
          : totalPlatesUsed // ignore: cast_nullable_to_non_nullable
              as int,
      totalPartsArea: null == totalPartsArea
          ? _value.totalPartsArea
          : totalPartsArea // ignore: cast_nullable_to_non_nullable
              as double,
      totalPlateArea: null == totalPlateArea
          ? _value.totalPlateArea
          : totalPlateArea // ignore: cast_nullable_to_non_nullable
              as double,
      totalWasteArea: null == totalWasteArea
          ? _value.totalWasteArea
          : totalWasteArea // ignore: cast_nullable_to_non_nullable
              as double,
      wastePercentage: null == wastePercentage
          ? _value.wastePercentage
          : wastePercentage // ignore: cast_nullable_to_non_nullable
              as double,
      efficiency: null == efficiency
          ? _value.efficiency
          : efficiency // ignore: cast_nullable_to_non_nullable
              as double,
      totalCost: null == totalCost
          ? _value.totalCost
          : totalCost // ignore: cast_nullable_to_non_nullable
              as double,
      unplacedParts: null == unplacedParts
          ? _value.unplacedParts
          : unplacedParts // ignore: cast_nullable_to_non_nullable
              as List<Part>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CuttingPlanImplCopyWith<$Res>
    implements $CuttingPlanCopyWith<$Res> {
  factory _$$CuttingPlanImplCopyWith(
          _$CuttingPlanImpl value, $Res Function(_$CuttingPlanImpl) then) =
      __$$CuttingPlanImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) List<PlateLayout> plates,
      @HiveField(1) int totalPlatesUsed,
      @HiveField(2) double totalPartsArea,
      @HiveField(3) double totalPlateArea,
      @HiveField(4) double totalWasteArea,
      @HiveField(5) double wastePercentage,
      @HiveField(6) double efficiency,
      @HiveField(7) double totalCost,
      @HiveField(8) List<Part> unplacedParts});
}

/// @nodoc
class __$$CuttingPlanImplCopyWithImpl<$Res>
    extends _$CuttingPlanCopyWithImpl<$Res, _$CuttingPlanImpl>
    implements _$$CuttingPlanImplCopyWith<$Res> {
  __$$CuttingPlanImplCopyWithImpl(
      _$CuttingPlanImpl _value, $Res Function(_$CuttingPlanImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? plates = null,
    Object? totalPlatesUsed = null,
    Object? totalPartsArea = null,
    Object? totalPlateArea = null,
    Object? totalWasteArea = null,
    Object? wastePercentage = null,
    Object? efficiency = null,
    Object? totalCost = null,
    Object? unplacedParts = null,
  }) {
    return _then(_$CuttingPlanImpl(
      plates: null == plates
          ? _value._plates
          : plates // ignore: cast_nullable_to_non_nullable
              as List<PlateLayout>,
      totalPlatesUsed: null == totalPlatesUsed
          ? _value.totalPlatesUsed
          : totalPlatesUsed // ignore: cast_nullable_to_non_nullable
              as int,
      totalPartsArea: null == totalPartsArea
          ? _value.totalPartsArea
          : totalPartsArea // ignore: cast_nullable_to_non_nullable
              as double,
      totalPlateArea: null == totalPlateArea
          ? _value.totalPlateArea
          : totalPlateArea // ignore: cast_nullable_to_non_nullable
              as double,
      totalWasteArea: null == totalWasteArea
          ? _value.totalWasteArea
          : totalWasteArea // ignore: cast_nullable_to_non_nullable
              as double,
      wastePercentage: null == wastePercentage
          ? _value.wastePercentage
          : wastePercentage // ignore: cast_nullable_to_non_nullable
              as double,
      efficiency: null == efficiency
          ? _value.efficiency
          : efficiency // ignore: cast_nullable_to_non_nullable
              as double,
      totalCost: null == totalCost
          ? _value.totalCost
          : totalCost // ignore: cast_nullable_to_non_nullable
              as double,
      unplacedParts: null == unplacedParts
          ? _value._unplacedParts
          : unplacedParts // ignore: cast_nullable_to_non_nullable
              as List<Part>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CuttingPlanImpl extends _CuttingPlan {
  const _$CuttingPlanImpl(
      {@HiveField(0) required final List<PlateLayout> plates,
      @HiveField(1) required this.totalPlatesUsed,
      @HiveField(2) required this.totalPartsArea,
      @HiveField(3) required this.totalPlateArea,
      @HiveField(4) required this.totalWasteArea,
      @HiveField(5) required this.wastePercentage,
      @HiveField(6) required this.efficiency,
      @HiveField(7) required this.totalCost,
      @HiveField(8) final List<Part> unplacedParts = const []})
      : _plates = plates,
        _unplacedParts = unplacedParts,
        super._();

  factory _$CuttingPlanImpl.fromJson(Map<String, dynamic> json) =>
      _$$CuttingPlanImplFromJson(json);

  /// Plaka yerleşimleri
  final List<PlateLayout> _plates;

  /// Plaka yerleşimleri
  @override
  @HiveField(0)
  List<PlateLayout> get plates {
    if (_plates is EqualUnmodifiableListView) return _plates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_plates);
  }

  /// Toplam kullanılan plaka sayısı
  @override
  @HiveField(1)
  final int totalPlatesUsed;

  /// Toplam parça alanı (m²)
  @override
  @HiveField(2)
  final double totalPartsArea;

  /// Toplam plaka alanı (m²)
  @override
  @HiveField(3)
  final double totalPlateArea;

  /// Toplam fire alanı (m²)
  @override
  @HiveField(4)
  final double totalWasteArea;

  /// Fire oranı (%)
  @override
  @HiveField(5)
  final double wastePercentage;

  /// Verimlilik (%)
  @override
  @HiveField(6)
  final double efficiency;

  /// Toplam maliyet (TL)
  @override
  @HiveField(7)
  final double totalCost;

  /// Sığmayan parçalar
  final List<Part> _unplacedParts;

  /// Sığmayan parçalar
  @override
  @JsonKey()
  @HiveField(8)
  List<Part> get unplacedParts {
    if (_unplacedParts is EqualUnmodifiableListView) return _unplacedParts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_unplacedParts);
  }

  @override
  String toString() {
    return 'CuttingPlan(plates: $plates, totalPlatesUsed: $totalPlatesUsed, totalPartsArea: $totalPartsArea, totalPlateArea: $totalPlateArea, totalWasteArea: $totalWasteArea, wastePercentage: $wastePercentage, efficiency: $efficiency, totalCost: $totalCost, unplacedParts: $unplacedParts)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CuttingPlanImpl &&
            const DeepCollectionEquality().equals(other._plates, _plates) &&
            (identical(other.totalPlatesUsed, totalPlatesUsed) ||
                other.totalPlatesUsed == totalPlatesUsed) &&
            (identical(other.totalPartsArea, totalPartsArea) ||
                other.totalPartsArea == totalPartsArea) &&
            (identical(other.totalPlateArea, totalPlateArea) ||
                other.totalPlateArea == totalPlateArea) &&
            (identical(other.totalWasteArea, totalWasteArea) ||
                other.totalWasteArea == totalWasteArea) &&
            (identical(other.wastePercentage, wastePercentage) ||
                other.wastePercentage == wastePercentage) &&
            (identical(other.efficiency, efficiency) ||
                other.efficiency == efficiency) &&
            (identical(other.totalCost, totalCost) ||
                other.totalCost == totalCost) &&
            const DeepCollectionEquality()
                .equals(other._unplacedParts, _unplacedParts));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_plates),
      totalPlatesUsed,
      totalPartsArea,
      totalPlateArea,
      totalWasteArea,
      wastePercentage,
      efficiency,
      totalCost,
      const DeepCollectionEquality().hash(_unplacedParts));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CuttingPlanImplCopyWith<_$CuttingPlanImpl> get copyWith =>
      __$$CuttingPlanImplCopyWithImpl<_$CuttingPlanImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CuttingPlanImplToJson(
      this,
    );
  }
}

abstract class _CuttingPlan extends CuttingPlan {
  const factory _CuttingPlan(
      {@HiveField(0) required final List<PlateLayout> plates,
      @HiveField(1) required final int totalPlatesUsed,
      @HiveField(2) required final double totalPartsArea,
      @HiveField(3) required final double totalPlateArea,
      @HiveField(4) required final double totalWasteArea,
      @HiveField(5) required final double wastePercentage,
      @HiveField(6) required final double efficiency,
      @HiveField(7) required final double totalCost,
      @HiveField(8) final List<Part> unplacedParts}) = _$CuttingPlanImpl;
  const _CuttingPlan._() : super._();

  factory _CuttingPlan.fromJson(Map<String, dynamic> json) =
      _$CuttingPlanImpl.fromJson;

  @override

  /// Plaka yerleşimleri
  @HiveField(0)
  List<PlateLayout> get plates;
  @override

  /// Toplam kullanılan plaka sayısı
  @HiveField(1)
  int get totalPlatesUsed;
  @override

  /// Toplam parça alanı (m²)
  @HiveField(2)
  double get totalPartsArea;
  @override

  /// Toplam plaka alanı (m²)
  @HiveField(3)
  double get totalPlateArea;
  @override

  /// Toplam fire alanı (m²)
  @HiveField(4)
  double get totalWasteArea;
  @override

  /// Fire oranı (%)
  @HiveField(5)
  double get wastePercentage;
  @override

  /// Verimlilik (%)
  @HiveField(6)
  double get efficiency;
  @override

  /// Toplam maliyet (TL)
  @HiveField(7)
  double get totalCost;
  @override

  /// Sığmayan parçalar
  @HiveField(8)
  List<Part> get unplacedParts;
  @override
  @JsonKey(ignore: true)
  _$$CuttingPlanImplCopyWith<_$CuttingPlanImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
