// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'desk_recipe.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DeskRecipe _$DeskRecipeFromJson(Map<String, dynamic> json) {
  return _DeskRecipe.fromJson(json);
}

/// @nodoc
mixin _$DeskRecipe {
  String get id => throw _privateConstructorUsedError; // UUID
  List<WizardPart> get parts => throw _privateConstructorUsedError;
  HardwareList get hardware => throw _privateConstructorUsedError;
  List<ValidationWarning> get warnings => throw _privateConstructorUsedError;
  CostEstimate get estimate => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DeskRecipeCopyWith<DeskRecipe> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeskRecipeCopyWith<$Res> {
  factory $DeskRecipeCopyWith(
          DeskRecipe value, $Res Function(DeskRecipe) then) =
      _$DeskRecipeCopyWithImpl<$Res, DeskRecipe>;
  @useResult
  $Res call(
      {String id,
      List<WizardPart> parts,
      HardwareList hardware,
      List<ValidationWarning> warnings,
      CostEstimate estimate,
      DateTime createdAt});

  $HardwareListCopyWith<$Res> get hardware;
  $CostEstimateCopyWith<$Res> get estimate;
}

/// @nodoc
class _$DeskRecipeCopyWithImpl<$Res, $Val extends DeskRecipe>
    implements $DeskRecipeCopyWith<$Res> {
  _$DeskRecipeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? parts = null,
    Object? hardware = null,
    Object? warnings = null,
    Object? estimate = null,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      parts: null == parts
          ? _value.parts
          : parts // ignore: cast_nullable_to_non_nullable
              as List<WizardPart>,
      hardware: null == hardware
          ? _value.hardware
          : hardware // ignore: cast_nullable_to_non_nullable
              as HardwareList,
      warnings: null == warnings
          ? _value.warnings
          : warnings // ignore: cast_nullable_to_non_nullable
              as List<ValidationWarning>,
      estimate: null == estimate
          ? _value.estimate
          : estimate // ignore: cast_nullable_to_non_nullable
              as CostEstimate,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $HardwareListCopyWith<$Res> get hardware {
    return $HardwareListCopyWith<$Res>(_value.hardware, (value) {
      return _then(_value.copyWith(hardware: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $CostEstimateCopyWith<$Res> get estimate {
    return $CostEstimateCopyWith<$Res>(_value.estimate, (value) {
      return _then(_value.copyWith(estimate: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DeskRecipeImplCopyWith<$Res>
    implements $DeskRecipeCopyWith<$Res> {
  factory _$$DeskRecipeImplCopyWith(
          _$DeskRecipeImpl value, $Res Function(_$DeskRecipeImpl) then) =
      __$$DeskRecipeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      List<WizardPart> parts,
      HardwareList hardware,
      List<ValidationWarning> warnings,
      CostEstimate estimate,
      DateTime createdAt});

  @override
  $HardwareListCopyWith<$Res> get hardware;
  @override
  $CostEstimateCopyWith<$Res> get estimate;
}

/// @nodoc
class __$$DeskRecipeImplCopyWithImpl<$Res>
    extends _$DeskRecipeCopyWithImpl<$Res, _$DeskRecipeImpl>
    implements _$$DeskRecipeImplCopyWith<$Res> {
  __$$DeskRecipeImplCopyWithImpl(
      _$DeskRecipeImpl _value, $Res Function(_$DeskRecipeImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? parts = null,
    Object? hardware = null,
    Object? warnings = null,
    Object? estimate = null,
    Object? createdAt = null,
  }) {
    return _then(_$DeskRecipeImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      parts: null == parts
          ? _value._parts
          : parts // ignore: cast_nullable_to_non_nullable
              as List<WizardPart>,
      hardware: null == hardware
          ? _value.hardware
          : hardware // ignore: cast_nullable_to_non_nullable
              as HardwareList,
      warnings: null == warnings
          ? _value._warnings
          : warnings // ignore: cast_nullable_to_non_nullable
              as List<ValidationWarning>,
      estimate: null == estimate
          ? _value.estimate
          : estimate // ignore: cast_nullable_to_non_nullable
              as CostEstimate,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeskRecipeImpl implements _DeskRecipe {
  const _$DeskRecipeImpl(
      {required this.id,
      required final List<WizardPart> parts,
      required this.hardware,
      required final List<ValidationWarning> warnings,
      required this.estimate,
      required this.createdAt})
      : _parts = parts,
        _warnings = warnings;

  factory _$DeskRecipeImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeskRecipeImplFromJson(json);

  @override
  final String id;
// UUID
  final List<WizardPart> _parts;
// UUID
  @override
  List<WizardPart> get parts {
    if (_parts is EqualUnmodifiableListView) return _parts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_parts);
  }

  @override
  final HardwareList hardware;
  final List<ValidationWarning> _warnings;
  @override
  List<ValidationWarning> get warnings {
    if (_warnings is EqualUnmodifiableListView) return _warnings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_warnings);
  }

  @override
  final CostEstimate estimate;
  @override
  final DateTime createdAt;

  @override
  String toString() {
    return 'DeskRecipe(id: $id, parts: $parts, hardware: $hardware, warnings: $warnings, estimate: $estimate, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeskRecipeImpl &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(other._parts, _parts) &&
            (identical(other.hardware, hardware) ||
                other.hardware == hardware) &&
            const DeepCollectionEquality().equals(other._warnings, _warnings) &&
            (identical(other.estimate, estimate) ||
                other.estimate == estimate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      const DeepCollectionEquality().hash(_parts),
      hardware,
      const DeepCollectionEquality().hash(_warnings),
      estimate,
      createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DeskRecipeImplCopyWith<_$DeskRecipeImpl> get copyWith =>
      __$$DeskRecipeImplCopyWithImpl<_$DeskRecipeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeskRecipeImplToJson(
      this,
    );
  }
}

abstract class _DeskRecipe implements DeskRecipe {
  const factory _DeskRecipe(
      {required final String id,
      required final List<WizardPart> parts,
      required final HardwareList hardware,
      required final List<ValidationWarning> warnings,
      required final CostEstimate estimate,
      required final DateTime createdAt}) = _$DeskRecipeImpl;

  factory _DeskRecipe.fromJson(Map<String, dynamic> json) =
      _$DeskRecipeImpl.fromJson;

  @override
  String get id;
  @override // UUID
  List<WizardPart> get parts;
  @override
  HardwareList get hardware;
  @override
  List<ValidationWarning> get warnings;
  @override
  CostEstimate get estimate;
  @override
  DateTime get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$DeskRecipeImplCopyWith<_$DeskRecipeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WizardPart _$WizardPartFromJson(Map<String, dynamic> json) {
  return _WizardPart.fromJson(json);
}

/// @nodoc
mixin _$WizardPart {
  String get name => throw _privateConstructorUsedError;
  int get width => throw _privateConstructorUsedError;
  int get length => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;
  MaterialTier get material => throw _privateConstructorUsedError;
  bool get needsEdgeBanding => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $WizardPartCopyWith<WizardPart> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WizardPartCopyWith<$Res> {
  factory $WizardPartCopyWith(
          WizardPart value, $Res Function(WizardPart) then) =
      _$WizardPartCopyWithImpl<$Res, WizardPart>;
  @useResult
  $Res call(
      {String name,
      int width,
      int length,
      int quantity,
      MaterialTier material,
      bool needsEdgeBanding,
      String? notes});
}

/// @nodoc
class _$WizardPartCopyWithImpl<$Res, $Val extends WizardPart>
    implements $WizardPartCopyWith<$Res> {
  _$WizardPartCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? width = null,
    Object? length = null,
    Object? quantity = null,
    Object? material = null,
    Object? needsEdgeBanding = null,
    Object? notes = freezed,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as int,
      length: null == length
          ? _value.length
          : length // ignore: cast_nullable_to_non_nullable
              as int,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      material: null == material
          ? _value.material
          : material // ignore: cast_nullable_to_non_nullable
              as MaterialTier,
      needsEdgeBanding: null == needsEdgeBanding
          ? _value.needsEdgeBanding
          : needsEdgeBanding // ignore: cast_nullable_to_non_nullable
              as bool,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WizardPartImplCopyWith<$Res>
    implements $WizardPartCopyWith<$Res> {
  factory _$$WizardPartImplCopyWith(
          _$WizardPartImpl value, $Res Function(_$WizardPartImpl) then) =
      __$$WizardPartImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String name,
      int width,
      int length,
      int quantity,
      MaterialTier material,
      bool needsEdgeBanding,
      String? notes});
}

/// @nodoc
class __$$WizardPartImplCopyWithImpl<$Res>
    extends _$WizardPartCopyWithImpl<$Res, _$WizardPartImpl>
    implements _$$WizardPartImplCopyWith<$Res> {
  __$$WizardPartImplCopyWithImpl(
      _$WizardPartImpl _value, $Res Function(_$WizardPartImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? width = null,
    Object? length = null,
    Object? quantity = null,
    Object? material = null,
    Object? needsEdgeBanding = null,
    Object? notes = freezed,
  }) {
    return _then(_$WizardPartImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as int,
      length: null == length
          ? _value.length
          : length // ignore: cast_nullable_to_non_nullable
              as int,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      material: null == material
          ? _value.material
          : material // ignore: cast_nullable_to_non_nullable
              as MaterialTier,
      needsEdgeBanding: null == needsEdgeBanding
          ? _value.needsEdgeBanding
          : needsEdgeBanding // ignore: cast_nullable_to_non_nullable
              as bool,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WizardPartImpl implements _WizardPart {
  const _$WizardPartImpl(
      {required this.name,
      required this.width,
      required this.length,
      required this.quantity,
      required this.material,
      this.needsEdgeBanding = false,
      this.notes});

  factory _$WizardPartImpl.fromJson(Map<String, dynamic> json) =>
      _$$WizardPartImplFromJson(json);

  @override
  final String name;
  @override
  final int width;
  @override
  final int length;
  @override
  final int quantity;
  @override
  final MaterialTier material;
  @override
  @JsonKey()
  final bool needsEdgeBanding;
  @override
  final String? notes;

  @override
  String toString() {
    return 'WizardPart(name: $name, width: $width, length: $length, quantity: $quantity, material: $material, needsEdgeBanding: $needsEdgeBanding, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WizardPartImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.length, length) || other.length == length) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.material, material) ||
                other.material == material) &&
            (identical(other.needsEdgeBanding, needsEdgeBanding) ||
                other.needsEdgeBanding == needsEdgeBanding) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, name, width, length, quantity,
      material, needsEdgeBanding, notes);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WizardPartImplCopyWith<_$WizardPartImpl> get copyWith =>
      __$$WizardPartImplCopyWithImpl<_$WizardPartImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WizardPartImplToJson(
      this,
    );
  }
}

abstract class _WizardPart implements WizardPart {
  const factory _WizardPart(
      {required final String name,
      required final int width,
      required final int length,
      required final int quantity,
      required final MaterialTier material,
      final bool needsEdgeBanding,
      final String? notes}) = _$WizardPartImpl;

  factory _WizardPart.fromJson(Map<String, dynamic> json) =
      _$WizardPartImpl.fromJson;

  @override
  String get name;
  @override
  int get width;
  @override
  int get length;
  @override
  int get quantity;
  @override
  MaterialTier get material;
  @override
  bool get needsEdgeBanding;
  @override
  String? get notes;
  @override
  @JsonKey(ignore: true)
  _$$WizardPartImplCopyWith<_$WizardPartImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

HardwareList _$HardwareListFromJson(Map<String, dynamic> json) {
  return _HardwareList.fromJson(json);
}

/// @nodoc
mixin _$HardwareList {
  int get screws4x50 => throw _privateConstructorUsedError;
  int get lBrackets => throw _privateConstructorUsedError;
  double get edgeBandingMeters => throw _privateConstructorUsedError;
  List<String> get additionalItems => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $HardwareListCopyWith<HardwareList> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HardwareListCopyWith<$Res> {
  factory $HardwareListCopyWith(
          HardwareList value, $Res Function(HardwareList) then) =
      _$HardwareListCopyWithImpl<$Res, HardwareList>;
  @useResult
  $Res call(
      {int screws4x50,
      int lBrackets,
      double edgeBandingMeters,
      List<String> additionalItems});
}

/// @nodoc
class _$HardwareListCopyWithImpl<$Res, $Val extends HardwareList>
    implements $HardwareListCopyWith<$Res> {
  _$HardwareListCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? screws4x50 = null,
    Object? lBrackets = null,
    Object? edgeBandingMeters = null,
    Object? additionalItems = null,
  }) {
    return _then(_value.copyWith(
      screws4x50: null == screws4x50
          ? _value.screws4x50
          : screws4x50 // ignore: cast_nullable_to_non_nullable
              as int,
      lBrackets: null == lBrackets
          ? _value.lBrackets
          : lBrackets // ignore: cast_nullable_to_non_nullable
              as int,
      edgeBandingMeters: null == edgeBandingMeters
          ? _value.edgeBandingMeters
          : edgeBandingMeters // ignore: cast_nullable_to_non_nullable
              as double,
      additionalItems: null == additionalItems
          ? _value.additionalItems
          : additionalItems // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HardwareListImplCopyWith<$Res>
    implements $HardwareListCopyWith<$Res> {
  factory _$$HardwareListImplCopyWith(
          _$HardwareListImpl value, $Res Function(_$HardwareListImpl) then) =
      __$$HardwareListImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int screws4x50,
      int lBrackets,
      double edgeBandingMeters,
      List<String> additionalItems});
}

/// @nodoc
class __$$HardwareListImplCopyWithImpl<$Res>
    extends _$HardwareListCopyWithImpl<$Res, _$HardwareListImpl>
    implements _$$HardwareListImplCopyWith<$Res> {
  __$$HardwareListImplCopyWithImpl(
      _$HardwareListImpl _value, $Res Function(_$HardwareListImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? screws4x50 = null,
    Object? lBrackets = null,
    Object? edgeBandingMeters = null,
    Object? additionalItems = null,
  }) {
    return _then(_$HardwareListImpl(
      screws4x50: null == screws4x50
          ? _value.screws4x50
          : screws4x50 // ignore: cast_nullable_to_non_nullable
              as int,
      lBrackets: null == lBrackets
          ? _value.lBrackets
          : lBrackets // ignore: cast_nullable_to_non_nullable
              as int,
      edgeBandingMeters: null == edgeBandingMeters
          ? _value.edgeBandingMeters
          : edgeBandingMeters // ignore: cast_nullable_to_non_nullable
              as double,
      additionalItems: null == additionalItems
          ? _value._additionalItems
          : additionalItems // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HardwareListImpl implements _HardwareList {
  const _$HardwareListImpl(
      {this.screws4x50 = 0,
      this.lBrackets = 0,
      this.edgeBandingMeters = 0.0,
      final List<String> additionalItems = const []})
      : _additionalItems = additionalItems;

  factory _$HardwareListImpl.fromJson(Map<String, dynamic> json) =>
      _$$HardwareListImplFromJson(json);

  @override
  @JsonKey()
  final int screws4x50;
  @override
  @JsonKey()
  final int lBrackets;
  @override
  @JsonKey()
  final double edgeBandingMeters;
  final List<String> _additionalItems;
  @override
  @JsonKey()
  List<String> get additionalItems {
    if (_additionalItems is EqualUnmodifiableListView) return _additionalItems;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_additionalItems);
  }

  @override
  String toString() {
    return 'HardwareList(screws4x50: $screws4x50, lBrackets: $lBrackets, edgeBandingMeters: $edgeBandingMeters, additionalItems: $additionalItems)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HardwareListImpl &&
            (identical(other.screws4x50, screws4x50) ||
                other.screws4x50 == screws4x50) &&
            (identical(other.lBrackets, lBrackets) ||
                other.lBrackets == lBrackets) &&
            (identical(other.edgeBandingMeters, edgeBandingMeters) ||
                other.edgeBandingMeters == edgeBandingMeters) &&
            const DeepCollectionEquality()
                .equals(other._additionalItems, _additionalItems));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, screws4x50, lBrackets,
      edgeBandingMeters, const DeepCollectionEquality().hash(_additionalItems));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$HardwareListImplCopyWith<_$HardwareListImpl> get copyWith =>
      __$$HardwareListImplCopyWithImpl<_$HardwareListImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HardwareListImplToJson(
      this,
    );
  }
}

abstract class _HardwareList implements HardwareList {
  const factory _HardwareList(
      {final int screws4x50,
      final int lBrackets,
      final double edgeBandingMeters,
      final List<String> additionalItems}) = _$HardwareListImpl;

  factory _HardwareList.fromJson(Map<String, dynamic> json) =
      _$HardwareListImpl.fromJson;

  @override
  int get screws4x50;
  @override
  int get lBrackets;
  @override
  double get edgeBandingMeters;
  @override
  List<String> get additionalItems;
  @override
  @JsonKey(ignore: true)
  _$$HardwareListImplCopyWith<_$HardwareListImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CostEstimate _$CostEstimateFromJson(Map<String, dynamic> json) {
  return _CostEstimate.fromJson(json);
}

/// @nodoc
mixin _$CostEstimate {
  double get totalCost => throw _privateConstructorUsedError;
  double get materialCost => throw _privateConstructorUsedError;
  double get laborCost => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CostEstimateCopyWith<CostEstimate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CostEstimateCopyWith<$Res> {
  factory $CostEstimateCopyWith(
          CostEstimate value, $Res Function(CostEstimate) then) =
      _$CostEstimateCopyWithImpl<$Res, CostEstimate>;
  @useResult
  $Res call(
      {double totalCost,
      double materialCost,
      double laborCost,
      String currency});
}

/// @nodoc
class _$CostEstimateCopyWithImpl<$Res, $Val extends CostEstimate>
    implements $CostEstimateCopyWith<$Res> {
  _$CostEstimateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalCost = null,
    Object? materialCost = null,
    Object? laborCost = null,
    Object? currency = null,
  }) {
    return _then(_value.copyWith(
      totalCost: null == totalCost
          ? _value.totalCost
          : totalCost // ignore: cast_nullable_to_non_nullable
              as double,
      materialCost: null == materialCost
          ? _value.materialCost
          : materialCost // ignore: cast_nullable_to_non_nullable
              as double,
      laborCost: null == laborCost
          ? _value.laborCost
          : laborCost // ignore: cast_nullable_to_non_nullable
              as double,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CostEstimateImplCopyWith<$Res>
    implements $CostEstimateCopyWith<$Res> {
  factory _$$CostEstimateImplCopyWith(
          _$CostEstimateImpl value, $Res Function(_$CostEstimateImpl) then) =
      __$$CostEstimateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double totalCost,
      double materialCost,
      double laborCost,
      String currency});
}

/// @nodoc
class __$$CostEstimateImplCopyWithImpl<$Res>
    extends _$CostEstimateCopyWithImpl<$Res, _$CostEstimateImpl>
    implements _$$CostEstimateImplCopyWith<$Res> {
  __$$CostEstimateImplCopyWithImpl(
      _$CostEstimateImpl _value, $Res Function(_$CostEstimateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalCost = null,
    Object? materialCost = null,
    Object? laborCost = null,
    Object? currency = null,
  }) {
    return _then(_$CostEstimateImpl(
      totalCost: null == totalCost
          ? _value.totalCost
          : totalCost // ignore: cast_nullable_to_non_nullable
              as double,
      materialCost: null == materialCost
          ? _value.materialCost
          : materialCost // ignore: cast_nullable_to_non_nullable
              as double,
      laborCost: null == laborCost
          ? _value.laborCost
          : laborCost // ignore: cast_nullable_to_non_nullable
              as double,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CostEstimateImpl implements _CostEstimate {
  const _$CostEstimateImpl(
      {required this.totalCost,
      required this.materialCost,
      required this.laborCost,
      required this.currency});

  factory _$CostEstimateImpl.fromJson(Map<String, dynamic> json) =>
      _$$CostEstimateImplFromJson(json);

  @override
  final double totalCost;
  @override
  final double materialCost;
  @override
  final double laborCost;
  @override
  final String currency;

  @override
  String toString() {
    return 'CostEstimate(totalCost: $totalCost, materialCost: $materialCost, laborCost: $laborCost, currency: $currency)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CostEstimateImpl &&
            (identical(other.totalCost, totalCost) ||
                other.totalCost == totalCost) &&
            (identical(other.materialCost, materialCost) ||
                other.materialCost == materialCost) &&
            (identical(other.laborCost, laborCost) ||
                other.laborCost == laborCost) &&
            (identical(other.currency, currency) ||
                other.currency == currency));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, totalCost, materialCost, laborCost, currency);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CostEstimateImplCopyWith<_$CostEstimateImpl> get copyWith =>
      __$$CostEstimateImplCopyWithImpl<_$CostEstimateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CostEstimateImplToJson(
      this,
    );
  }
}

abstract class _CostEstimate implements CostEstimate {
  const factory _CostEstimate(
      {required final double totalCost,
      required final double materialCost,
      required final double laborCost,
      required final String currency}) = _$CostEstimateImpl;

  factory _CostEstimate.fromJson(Map<String, dynamic> json) =
      _$CostEstimateImpl.fromJson;

  @override
  double get totalCost;
  @override
  double get materialCost;
  @override
  double get laborCost;
  @override
  String get currency;
  @override
  @JsonKey(ignore: true)
  _$$CostEstimateImplCopyWith<_$CostEstimateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
