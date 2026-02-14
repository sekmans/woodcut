// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'desk_wizard_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DeskWizardState _$DeskWizardStateFromJson(Map<String, dynamic> json) {
  return _DeskWizardState.fromJson(json);
}

/// @nodoc
mixin _$DeskWizardState {
  int get currentStep => throw _privateConstructorUsedError;
  DeskUserType? get userType => throw _privateConstructorUsedError;
  DeskLayout? get layout => throw _privateConstructorUsedError;
  Dimensions get dimensions => throw _privateConstructorUsedError;
  bool get wantsDrawers => throw _privateConstructorUsedError;
  MaterialTier get material => throw _privateConstructorUsedError;
  List<ValidationWarning> get warnings => throw _privateConstructorUsedError;
  DeskRecipe? get generatedRecipe => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DeskWizardStateCopyWith<DeskWizardState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeskWizardStateCopyWith<$Res> {
  factory $DeskWizardStateCopyWith(
          DeskWizardState value, $Res Function(DeskWizardState) then) =
      _$DeskWizardStateCopyWithImpl<$Res, DeskWizardState>;
  @useResult
  $Res call(
      {int currentStep,
      DeskUserType? userType,
      DeskLayout? layout,
      Dimensions dimensions,
      bool wantsDrawers,
      MaterialTier material,
      List<ValidationWarning> warnings,
      DeskRecipe? generatedRecipe});

  $DimensionsCopyWith<$Res> get dimensions;
  $DeskRecipeCopyWith<$Res>? get generatedRecipe;
}

/// @nodoc
class _$DeskWizardStateCopyWithImpl<$Res, $Val extends DeskWizardState>
    implements $DeskWizardStateCopyWith<$Res> {
  _$DeskWizardStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentStep = null,
    Object? userType = freezed,
    Object? layout = freezed,
    Object? dimensions = null,
    Object? wantsDrawers = null,
    Object? material = null,
    Object? warnings = null,
    Object? generatedRecipe = freezed,
  }) {
    return _then(_value.copyWith(
      currentStep: null == currentStep
          ? _value.currentStep
          : currentStep // ignore: cast_nullable_to_non_nullable
              as int,
      userType: freezed == userType
          ? _value.userType
          : userType // ignore: cast_nullable_to_non_nullable
              as DeskUserType?,
      layout: freezed == layout
          ? _value.layout
          : layout // ignore: cast_nullable_to_non_nullable
              as DeskLayout?,
      dimensions: null == dimensions
          ? _value.dimensions
          : dimensions // ignore: cast_nullable_to_non_nullable
              as Dimensions,
      wantsDrawers: null == wantsDrawers
          ? _value.wantsDrawers
          : wantsDrawers // ignore: cast_nullable_to_non_nullable
              as bool,
      material: null == material
          ? _value.material
          : material // ignore: cast_nullable_to_non_nullable
              as MaterialTier,
      warnings: null == warnings
          ? _value.warnings
          : warnings // ignore: cast_nullable_to_non_nullable
              as List<ValidationWarning>,
      generatedRecipe: freezed == generatedRecipe
          ? _value.generatedRecipe
          : generatedRecipe // ignore: cast_nullable_to_non_nullable
              as DeskRecipe?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $DimensionsCopyWith<$Res> get dimensions {
    return $DimensionsCopyWith<$Res>(_value.dimensions, (value) {
      return _then(_value.copyWith(dimensions: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $DeskRecipeCopyWith<$Res>? get generatedRecipe {
    if (_value.generatedRecipe == null) {
      return null;
    }

    return $DeskRecipeCopyWith<$Res>(_value.generatedRecipe!, (value) {
      return _then(_value.copyWith(generatedRecipe: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DeskWizardStateImplCopyWith<$Res>
    implements $DeskWizardStateCopyWith<$Res> {
  factory _$$DeskWizardStateImplCopyWith(_$DeskWizardStateImpl value,
          $Res Function(_$DeskWizardStateImpl) then) =
      __$$DeskWizardStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int currentStep,
      DeskUserType? userType,
      DeskLayout? layout,
      Dimensions dimensions,
      bool wantsDrawers,
      MaterialTier material,
      List<ValidationWarning> warnings,
      DeskRecipe? generatedRecipe});

  @override
  $DimensionsCopyWith<$Res> get dimensions;
  @override
  $DeskRecipeCopyWith<$Res>? get generatedRecipe;
}

/// @nodoc
class __$$DeskWizardStateImplCopyWithImpl<$Res>
    extends _$DeskWizardStateCopyWithImpl<$Res, _$DeskWizardStateImpl>
    implements _$$DeskWizardStateImplCopyWith<$Res> {
  __$$DeskWizardStateImplCopyWithImpl(
      _$DeskWizardStateImpl _value, $Res Function(_$DeskWizardStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentStep = null,
    Object? userType = freezed,
    Object? layout = freezed,
    Object? dimensions = null,
    Object? wantsDrawers = null,
    Object? material = null,
    Object? warnings = null,
    Object? generatedRecipe = freezed,
  }) {
    return _then(_$DeskWizardStateImpl(
      currentStep: null == currentStep
          ? _value.currentStep
          : currentStep // ignore: cast_nullable_to_non_nullable
              as int,
      userType: freezed == userType
          ? _value.userType
          : userType // ignore: cast_nullable_to_non_nullable
              as DeskUserType?,
      layout: freezed == layout
          ? _value.layout
          : layout // ignore: cast_nullable_to_non_nullable
              as DeskLayout?,
      dimensions: null == dimensions
          ? _value.dimensions
          : dimensions // ignore: cast_nullable_to_non_nullable
              as Dimensions,
      wantsDrawers: null == wantsDrawers
          ? _value.wantsDrawers
          : wantsDrawers // ignore: cast_nullable_to_non_nullable
              as bool,
      material: null == material
          ? _value.material
          : material // ignore: cast_nullable_to_non_nullable
              as MaterialTier,
      warnings: null == warnings
          ? _value._warnings
          : warnings // ignore: cast_nullable_to_non_nullable
              as List<ValidationWarning>,
      generatedRecipe: freezed == generatedRecipe
          ? _value.generatedRecipe
          : generatedRecipe // ignore: cast_nullable_to_non_nullable
              as DeskRecipe?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DeskWizardStateImpl implements _DeskWizardState {
  const _$DeskWizardStateImpl(
      {this.currentStep = 0,
      this.userType,
      this.layout,
      this.dimensions = const Dimensions(),
      this.wantsDrawers = false,
      this.material = MaterialTier.standard,
      final List<ValidationWarning> warnings = const [],
      this.generatedRecipe = null})
      : _warnings = warnings;

  factory _$DeskWizardStateImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeskWizardStateImplFromJson(json);

  @override
  @JsonKey()
  final int currentStep;
  @override
  final DeskUserType? userType;
  @override
  final DeskLayout? layout;
  @override
  @JsonKey()
  final Dimensions dimensions;
  @override
  @JsonKey()
  final bool wantsDrawers;
  @override
  @JsonKey()
  final MaterialTier material;
  final List<ValidationWarning> _warnings;
  @override
  @JsonKey()
  List<ValidationWarning> get warnings {
    if (_warnings is EqualUnmodifiableListView) return _warnings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_warnings);
  }

  @override
  @JsonKey()
  final DeskRecipe? generatedRecipe;

  @override
  String toString() {
    return 'DeskWizardState(currentStep: $currentStep, userType: $userType, layout: $layout, dimensions: $dimensions, wantsDrawers: $wantsDrawers, material: $material, warnings: $warnings, generatedRecipe: $generatedRecipe)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeskWizardStateImpl &&
            (identical(other.currentStep, currentStep) ||
                other.currentStep == currentStep) &&
            (identical(other.userType, userType) ||
                other.userType == userType) &&
            (identical(other.layout, layout) || other.layout == layout) &&
            (identical(other.dimensions, dimensions) ||
                other.dimensions == dimensions) &&
            (identical(other.wantsDrawers, wantsDrawers) ||
                other.wantsDrawers == wantsDrawers) &&
            (identical(other.material, material) ||
                other.material == material) &&
            const DeepCollectionEquality().equals(other._warnings, _warnings) &&
            (identical(other.generatedRecipe, generatedRecipe) ||
                other.generatedRecipe == generatedRecipe));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      currentStep,
      userType,
      layout,
      dimensions,
      wantsDrawers,
      material,
      const DeepCollectionEquality().hash(_warnings),
      generatedRecipe);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DeskWizardStateImplCopyWith<_$DeskWizardStateImpl> get copyWith =>
      __$$DeskWizardStateImplCopyWithImpl<_$DeskWizardStateImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeskWizardStateImplToJson(
      this,
    );
  }
}

abstract class _DeskWizardState implements DeskWizardState {
  const factory _DeskWizardState(
      {final int currentStep,
      final DeskUserType? userType,
      final DeskLayout? layout,
      final Dimensions dimensions,
      final bool wantsDrawers,
      final MaterialTier material,
      final List<ValidationWarning> warnings,
      final DeskRecipe? generatedRecipe}) = _$DeskWizardStateImpl;

  factory _DeskWizardState.fromJson(Map<String, dynamic> json) =
      _$DeskWizardStateImpl.fromJson;

  @override
  int get currentStep;
  @override
  DeskUserType? get userType;
  @override
  DeskLayout? get layout;
  @override
  Dimensions get dimensions;
  @override
  bool get wantsDrawers;
  @override
  MaterialTier get material;
  @override
  List<ValidationWarning> get warnings;
  @override
  DeskRecipe? get generatedRecipe;
  @override
  @JsonKey(ignore: true)
  _$$DeskWizardStateImplCopyWith<_$DeskWizardStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Dimensions _$DimensionsFromJson(Map<String, dynamic> json) {
  return _Dimensions.fromJson(json);
}

/// @nodoc
mixin _$Dimensions {
  int get width => throw _privateConstructorUsedError; // cm
  int get depth => throw _privateConstructorUsedError;
  int get height => throw _privateConstructorUsedError;
  int? get secondaryWidth => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DimensionsCopyWith<Dimensions> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DimensionsCopyWith<$Res> {
  factory $DimensionsCopyWith(
          Dimensions value, $Res Function(Dimensions) then) =
      _$DimensionsCopyWithImpl<$Res, Dimensions>;
  @useResult
  $Res call({int width, int depth, int height, int? secondaryWidth});
}

/// @nodoc
class _$DimensionsCopyWithImpl<$Res, $Val extends Dimensions>
    implements $DimensionsCopyWith<$Res> {
  _$DimensionsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? width = null,
    Object? depth = null,
    Object? height = null,
    Object? secondaryWidth = freezed,
  }) {
    return _then(_value.copyWith(
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as int,
      depth: null == depth
          ? _value.depth
          : depth // ignore: cast_nullable_to_non_nullable
              as int,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as int,
      secondaryWidth: freezed == secondaryWidth
          ? _value.secondaryWidth
          : secondaryWidth // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DimensionsImplCopyWith<$Res>
    implements $DimensionsCopyWith<$Res> {
  factory _$$DimensionsImplCopyWith(
          _$DimensionsImpl value, $Res Function(_$DimensionsImpl) then) =
      __$$DimensionsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int width, int depth, int height, int? secondaryWidth});
}

/// @nodoc
class __$$DimensionsImplCopyWithImpl<$Res>
    extends _$DimensionsCopyWithImpl<$Res, _$DimensionsImpl>
    implements _$$DimensionsImplCopyWith<$Res> {
  __$$DimensionsImplCopyWithImpl(
      _$DimensionsImpl _value, $Res Function(_$DimensionsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? width = null,
    Object? depth = null,
    Object? height = null,
    Object? secondaryWidth = freezed,
  }) {
    return _then(_$DimensionsImpl(
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as int,
      depth: null == depth
          ? _value.depth
          : depth // ignore: cast_nullable_to_non_nullable
              as int,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as int,
      secondaryWidth: freezed == secondaryWidth
          ? _value.secondaryWidth
          : secondaryWidth // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DimensionsImpl implements _Dimensions {
  const _$DimensionsImpl(
      {this.width = 120,
      this.depth = 60,
      this.height = 75,
      this.secondaryWidth = null});

  factory _$DimensionsImpl.fromJson(Map<String, dynamic> json) =>
      _$$DimensionsImplFromJson(json);

  @override
  @JsonKey()
  final int width;
// cm
  @override
  @JsonKey()
  final int depth;
  @override
  @JsonKey()
  final int height;
  @override
  @JsonKey()
  final int? secondaryWidth;

  @override
  String toString() {
    return 'Dimensions(width: $width, depth: $depth, height: $height, secondaryWidth: $secondaryWidth)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DimensionsImpl &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.depth, depth) || other.depth == depth) &&
            (identical(other.height, height) || other.height == height) &&
            (identical(other.secondaryWidth, secondaryWidth) ||
                other.secondaryWidth == secondaryWidth));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, width, depth, height, secondaryWidth);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DimensionsImplCopyWith<_$DimensionsImpl> get copyWith =>
      __$$DimensionsImplCopyWithImpl<_$DimensionsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DimensionsImplToJson(
      this,
    );
  }
}

abstract class _Dimensions implements Dimensions {
  const factory _Dimensions(
      {final int width,
      final int depth,
      final int height,
      final int? secondaryWidth}) = _$DimensionsImpl;

  factory _Dimensions.fromJson(Map<String, dynamic> json) =
      _$DimensionsImpl.fromJson;

  @override
  int get width;
  @override // cm
  int get depth;
  @override
  int get height;
  @override
  int? get secondaryWidth;
  @override
  @JsonKey(ignore: true)
  _$$DimensionsImplCopyWith<_$DimensionsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ValidationWarning _$ValidationWarningFromJson(Map<String, dynamic> json) {
  return _ValidationWarning.fromJson(json);
}

/// @nodoc
mixin _$ValidationWarning {
  WarningType get type => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String? get suggestion => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ValidationWarningCopyWith<ValidationWarning> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ValidationWarningCopyWith<$Res> {
  factory $ValidationWarningCopyWith(
          ValidationWarning value, $Res Function(ValidationWarning) then) =
      _$ValidationWarningCopyWithImpl<$Res, ValidationWarning>;
  @useResult
  $Res call({WarningType type, String message, String? suggestion});
}

/// @nodoc
class _$ValidationWarningCopyWithImpl<$Res, $Val extends ValidationWarning>
    implements $ValidationWarningCopyWith<$Res> {
  _$ValidationWarningCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? message = null,
    Object? suggestion = freezed,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as WarningType,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      suggestion: freezed == suggestion
          ? _value.suggestion
          : suggestion // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ValidationWarningImplCopyWith<$Res>
    implements $ValidationWarningCopyWith<$Res> {
  factory _$$ValidationWarningImplCopyWith(_$ValidationWarningImpl value,
          $Res Function(_$ValidationWarningImpl) then) =
      __$$ValidationWarningImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({WarningType type, String message, String? suggestion});
}

/// @nodoc
class __$$ValidationWarningImplCopyWithImpl<$Res>
    extends _$ValidationWarningCopyWithImpl<$Res, _$ValidationWarningImpl>
    implements _$$ValidationWarningImplCopyWith<$Res> {
  __$$ValidationWarningImplCopyWithImpl(_$ValidationWarningImpl _value,
      $Res Function(_$ValidationWarningImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? message = null,
    Object? suggestion = freezed,
  }) {
    return _then(_$ValidationWarningImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as WarningType,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      suggestion: freezed == suggestion
          ? _value.suggestion
          : suggestion // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ValidationWarningImpl implements _ValidationWarning {
  const _$ValidationWarningImpl(
      {required this.type, required this.message, this.suggestion});

  factory _$ValidationWarningImpl.fromJson(Map<String, dynamic> json) =>
      _$$ValidationWarningImplFromJson(json);

  @override
  final WarningType type;
  @override
  final String message;
  @override
  final String? suggestion;

  @override
  String toString() {
    return 'ValidationWarning(type: $type, message: $message, suggestion: $suggestion)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ValidationWarningImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.suggestion, suggestion) ||
                other.suggestion == suggestion));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, type, message, suggestion);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ValidationWarningImplCopyWith<_$ValidationWarningImpl> get copyWith =>
      __$$ValidationWarningImplCopyWithImpl<_$ValidationWarningImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ValidationWarningImplToJson(
      this,
    );
  }
}

abstract class _ValidationWarning implements ValidationWarning {
  const factory _ValidationWarning(
      {required final WarningType type,
      required final String message,
      final String? suggestion}) = _$ValidationWarningImpl;

  factory _ValidationWarning.fromJson(Map<String, dynamic> json) =
      _$ValidationWarningImpl.fromJson;

  @override
  WarningType get type;
  @override
  String get message;
  @override
  String? get suggestion;
  @override
  @JsonKey(ignore: true)
  _$$ValidationWarningImplCopyWith<_$ValidationWarningImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
