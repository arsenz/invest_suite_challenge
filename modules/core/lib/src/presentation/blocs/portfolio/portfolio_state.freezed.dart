// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'portfolio_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PortfolioState implements DiagnosticableTreeMixin {

 PortfolioStatus get portfolioStatus;
/// Create a copy of PortfolioState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PortfolioStateCopyWith<PortfolioState> get copyWith => _$PortfolioStateCopyWithImpl<PortfolioState>(this as PortfolioState, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PortfolioState'))
    ..add(DiagnosticsProperty('portfolioStatus', portfolioStatus));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PortfolioState&&(identical(other.portfolioStatus, portfolioStatus) || other.portfolioStatus == portfolioStatus));
}


@override
int get hashCode => Object.hash(runtimeType,portfolioStatus);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PortfolioState(portfolioStatus: $portfolioStatus)';
}


}

/// @nodoc
abstract mixin class $PortfolioStateCopyWith<$Res>  {
  factory $PortfolioStateCopyWith(PortfolioState value, $Res Function(PortfolioState) _then) = _$PortfolioStateCopyWithImpl;
@useResult
$Res call({
 PortfolioStatus portfolioStatus
});


$PortfolioStatusCopyWith<$Res> get portfolioStatus;

}
/// @nodoc
class _$PortfolioStateCopyWithImpl<$Res>
    implements $PortfolioStateCopyWith<$Res> {
  _$PortfolioStateCopyWithImpl(this._self, this._then);

  final PortfolioState _self;
  final $Res Function(PortfolioState) _then;

/// Create a copy of PortfolioState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? portfolioStatus = null,}) {
  return _then(_self.copyWith(
portfolioStatus: null == portfolioStatus ? _self.portfolioStatus : portfolioStatus // ignore: cast_nullable_to_non_nullable
as PortfolioStatus,
  ));
}
/// Create a copy of PortfolioState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PortfolioStatusCopyWith<$Res> get portfolioStatus {
  
  return $PortfolioStatusCopyWith<$Res>(_self.portfolioStatus, (value) {
    return _then(_self.copyWith(portfolioStatus: value));
  });
}
}


/// Adds pattern-matching-related methods to [PortfolioState].
extension PortfolioStatePatterns on PortfolioState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PortfolioState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PortfolioState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PortfolioState value)  $default,){
final _that = this;
switch (_that) {
case _PortfolioState():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PortfolioState value)?  $default,){
final _that = this;
switch (_that) {
case _PortfolioState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PortfolioStatus portfolioStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PortfolioState() when $default != null:
return $default(_that.portfolioStatus);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PortfolioStatus portfolioStatus)  $default,) {final _that = this;
switch (_that) {
case _PortfolioState():
return $default(_that.portfolioStatus);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PortfolioStatus portfolioStatus)?  $default,) {final _that = this;
switch (_that) {
case _PortfolioState() when $default != null:
return $default(_that.portfolioStatus);case _:
  return null;

}
}

}

/// @nodoc


class _PortfolioState extends PortfolioState with DiagnosticableTreeMixin {
  const _PortfolioState({required this.portfolioStatus}): super._();
  

@override final  PortfolioStatus portfolioStatus;

/// Create a copy of PortfolioState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PortfolioStateCopyWith<_PortfolioState> get copyWith => __$PortfolioStateCopyWithImpl<_PortfolioState>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PortfolioState'))
    ..add(DiagnosticsProperty('portfolioStatus', portfolioStatus));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PortfolioState&&(identical(other.portfolioStatus, portfolioStatus) || other.portfolioStatus == portfolioStatus));
}


@override
int get hashCode => Object.hash(runtimeType,portfolioStatus);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PortfolioState(portfolioStatus: $portfolioStatus)';
}


}

/// @nodoc
abstract mixin class _$PortfolioStateCopyWith<$Res> implements $PortfolioStateCopyWith<$Res> {
  factory _$PortfolioStateCopyWith(_PortfolioState value, $Res Function(_PortfolioState) _then) = __$PortfolioStateCopyWithImpl;
@override @useResult
$Res call({
 PortfolioStatus portfolioStatus
});


@override $PortfolioStatusCopyWith<$Res> get portfolioStatus;

}
/// @nodoc
class __$PortfolioStateCopyWithImpl<$Res>
    implements _$PortfolioStateCopyWith<$Res> {
  __$PortfolioStateCopyWithImpl(this._self, this._then);

  final _PortfolioState _self;
  final $Res Function(_PortfolioState) _then;

/// Create a copy of PortfolioState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? portfolioStatus = null,}) {
  return _then(_PortfolioState(
portfolioStatus: null == portfolioStatus ? _self.portfolioStatus : portfolioStatus // ignore: cast_nullable_to_non_nullable
as PortfolioStatus,
  ));
}

/// Create a copy of PortfolioState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PortfolioStatusCopyWith<$Res> get portfolioStatus {
  
  return $PortfolioStatusCopyWith<$Res>(_self.portfolioStatus, (value) {
    return _then(_self.copyWith(portfolioStatus: value));
  });
}
}

/// @nodoc
mixin _$PortfolioStatus implements DiagnosticableTreeMixin {




@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PortfolioStatus'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PortfolioStatus);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PortfolioStatus()';
}


}

/// @nodoc
class $PortfolioStatusCopyWith<$Res>  {
$PortfolioStatusCopyWith(PortfolioStatus _, $Res Function(PortfolioStatus) __);
}


/// Adds pattern-matching-related methods to [PortfolioStatus].
extension PortfolioStatusPatterns on PortfolioStatus {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PortfolioInitial value)?  initial,TResult Function( PortfolioLoading value)?  loading,TResult Function( PortfolioSuccess value)?  success,TResult Function( PortfolioFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PortfolioInitial() when initial != null:
return initial(_that);case PortfolioLoading() when loading != null:
return loading(_that);case PortfolioSuccess() when success != null:
return success(_that);case PortfolioFailure() when failure != null:
return failure(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PortfolioInitial value)  initial,required TResult Function( PortfolioLoading value)  loading,required TResult Function( PortfolioSuccess value)  success,required TResult Function( PortfolioFailure value)  failure,}){
final _that = this;
switch (_that) {
case PortfolioInitial():
return initial(_that);case PortfolioLoading():
return loading(_that);case PortfolioSuccess():
return success(_that);case PortfolioFailure():
return failure(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PortfolioInitial value)?  initial,TResult? Function( PortfolioLoading value)?  loading,TResult? Function( PortfolioSuccess value)?  success,TResult? Function( PortfolioFailure value)?  failure,}){
final _that = this;
switch (_that) {
case PortfolioInitial() when initial != null:
return initial(_that);case PortfolioLoading() when loading != null:
return loading(_that);case PortfolioSuccess() when success != null:
return success(_that);case PortfolioFailure() when failure != null:
return failure(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( PortfolioOverview portfolio)?  success,TResult Function( Exception exception)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PortfolioInitial() when initial != null:
return initial();case PortfolioLoading() when loading != null:
return loading();case PortfolioSuccess() when success != null:
return success(_that.portfolio);case PortfolioFailure() when failure != null:
return failure(_that.exception);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( PortfolioOverview portfolio)  success,required TResult Function( Exception exception)  failure,}) {final _that = this;
switch (_that) {
case PortfolioInitial():
return initial();case PortfolioLoading():
return loading();case PortfolioSuccess():
return success(_that.portfolio);case PortfolioFailure():
return failure(_that.exception);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( PortfolioOverview portfolio)?  success,TResult? Function( Exception exception)?  failure,}) {final _that = this;
switch (_that) {
case PortfolioInitial() when initial != null:
return initial();case PortfolioLoading() when loading != null:
return loading();case PortfolioSuccess() when success != null:
return success(_that.portfolio);case PortfolioFailure() when failure != null:
return failure(_that.exception);case _:
  return null;

}
}

}

/// @nodoc


class PortfolioInitial with DiagnosticableTreeMixin implements PortfolioStatus {
  const PortfolioInitial();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PortfolioStatus.initial'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PortfolioInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PortfolioStatus.initial()';
}


}




/// @nodoc


class PortfolioLoading with DiagnosticableTreeMixin implements PortfolioStatus {
  const PortfolioLoading();
  





@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PortfolioStatus.loading'))
    ;
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PortfolioLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PortfolioStatus.loading()';
}


}




/// @nodoc


class PortfolioSuccess with DiagnosticableTreeMixin implements PortfolioStatus {
  const PortfolioSuccess(this.portfolio);
  

 final  PortfolioOverview portfolio;

/// Create a copy of PortfolioStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PortfolioSuccessCopyWith<PortfolioSuccess> get copyWith => _$PortfolioSuccessCopyWithImpl<PortfolioSuccess>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PortfolioStatus.success'))
    ..add(DiagnosticsProperty('portfolio', portfolio));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PortfolioSuccess&&(identical(other.portfolio, portfolio) || other.portfolio == portfolio));
}


@override
int get hashCode => Object.hash(runtimeType,portfolio);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PortfolioStatus.success(portfolio: $portfolio)';
}


}

/// @nodoc
abstract mixin class $PortfolioSuccessCopyWith<$Res> implements $PortfolioStatusCopyWith<$Res> {
  factory $PortfolioSuccessCopyWith(PortfolioSuccess value, $Res Function(PortfolioSuccess) _then) = _$PortfolioSuccessCopyWithImpl;
@useResult
$Res call({
 PortfolioOverview portfolio
});




}
/// @nodoc
class _$PortfolioSuccessCopyWithImpl<$Res>
    implements $PortfolioSuccessCopyWith<$Res> {
  _$PortfolioSuccessCopyWithImpl(this._self, this._then);

  final PortfolioSuccess _self;
  final $Res Function(PortfolioSuccess) _then;

/// Create a copy of PortfolioStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? portfolio = null,}) {
  return _then(PortfolioSuccess(
null == portfolio ? _self.portfolio : portfolio // ignore: cast_nullable_to_non_nullable
as PortfolioOverview,
  ));
}


}

/// @nodoc


class PortfolioFailure with DiagnosticableTreeMixin implements PortfolioStatus {
  const PortfolioFailure(this.exception);
  

 final  Exception exception;

/// Create a copy of PortfolioStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PortfolioFailureCopyWith<PortfolioFailure> get copyWith => _$PortfolioFailureCopyWithImpl<PortfolioFailure>(this, _$identity);


@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PortfolioStatus.failure'))
    ..add(DiagnosticsProperty('exception', exception));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PortfolioFailure&&(identical(other.exception, exception) || other.exception == exception));
}


@override
int get hashCode => Object.hash(runtimeType,exception);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PortfolioStatus.failure(exception: $exception)';
}


}

/// @nodoc
abstract mixin class $PortfolioFailureCopyWith<$Res> implements $PortfolioStatusCopyWith<$Res> {
  factory $PortfolioFailureCopyWith(PortfolioFailure value, $Res Function(PortfolioFailure) _then) = _$PortfolioFailureCopyWithImpl;
@useResult
$Res call({
 Exception exception
});




}
/// @nodoc
class _$PortfolioFailureCopyWithImpl<$Res>
    implements $PortfolioFailureCopyWith<$Res> {
  _$PortfolioFailureCopyWithImpl(this._self, this._then);

  final PortfolioFailure _self;
  final $Res Function(PortfolioFailure) _then;

/// Create a copy of PortfolioStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? exception = null,}) {
  return _then(PortfolioFailure(
null == exception ? _self.exception : exception // ignore: cast_nullable_to_non_nullable
as Exception,
  ));
}


}

// dart format on
