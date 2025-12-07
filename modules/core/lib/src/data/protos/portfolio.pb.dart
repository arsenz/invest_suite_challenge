// This is a generated file - do not edit.
//
// Generated from portfolio.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'portfolio.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'portfolio.pbenum.dart';

/// Represents a single financial asset (Stock, ETF, etc.)
class Asset extends $pb.GeneratedMessage {
  factory Asset({
    $core.String? id,
    $core.String? symbol,
    $core.String? name,
    Money? currentPrice,
    Money? priceChangePercentage,
    AssetType? type,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (symbol != null) result.symbol = symbol;
    if (name != null) result.name = name;
    if (currentPrice != null) result.currentPrice = currentPrice;
    if (priceChangePercentage != null)
      result.priceChangePercentage = priceChangePercentage;
    if (type != null) result.type = type;
    return result;
  }

  Asset._();

  factory Asset.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Asset.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Asset',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'portfolio'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'symbol')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOM<Money>(4, _omitFieldNames ? '' : 'currentPrice',
        subBuilder: Money.create)
    ..aOM<Money>(5, _omitFieldNames ? '' : 'priceChangePercentage',
        subBuilder: Money.create)
    ..aE<AssetType>(6, _omitFieldNames ? '' : 'type',
        enumValues: AssetType.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Asset clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Asset copyWith(void Function(Asset) updates) =>
      super.copyWith((message) => updates(message as Asset)) as Asset;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Asset create() => Asset._();
  @$core.override
  Asset createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Asset getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Asset>(create);
  static Asset? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get symbol => $_getSZ(1);
  @$pb.TagNumber(2)
  set symbol($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSymbol() => $_has(1);
  @$pb.TagNumber(2)
  void clearSymbol() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  Money get currentPrice => $_getN(3);
  @$pb.TagNumber(4)
  set currentPrice(Money value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasCurrentPrice() => $_has(3);
  @$pb.TagNumber(4)
  void clearCurrentPrice() => $_clearField(4);
  @$pb.TagNumber(4)
  Money ensureCurrentPrice() => $_ensure(3);

  @$pb.TagNumber(5)
  Money get priceChangePercentage => $_getN(4);
  @$pb.TagNumber(5)
  set priceChangePercentage(Money value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasPriceChangePercentage() => $_has(4);
  @$pb.TagNumber(5)
  void clearPriceChangePercentage() => $_clearField(5);
  @$pb.TagNumber(5)
  Money ensurePriceChangePercentage() => $_ensure(4);

  @$pb.TagNumber(6)
  AssetType get type => $_getN(5);
  @$pb.TagNumber(6)
  set type(AssetType value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasType() => $_has(5);
  @$pb.TagNumber(6)
  void clearType() => $_clearField(6);
}

/// Represents a historical data point for the chart
class PricePoint extends $pb.GeneratedMessage {
  factory PricePoint({
    $fixnum.Int64? timestamp,
    Money? value,
  }) {
    final result = create();
    if (timestamp != null) result.timestamp = timestamp;
    if (value != null) result.value = value;
    return result;
  }

  PricePoint._();

  factory PricePoint.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PricePoint.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PricePoint',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'portfolio'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'timestamp')
    ..aOM<Money>(2, _omitFieldNames ? '' : 'value', subBuilder: Money.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PricePoint clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PricePoint copyWith(void Function(PricePoint) updates) =>
      super.copyWith((message) => updates(message as PricePoint)) as PricePoint;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PricePoint create() => PricePoint._();
  @$core.override
  PricePoint createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static PricePoint getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PricePoint>(create);
  static PricePoint? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get timestamp => $_getI64(0);
  @$pb.TagNumber(1)
  set timestamp($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTimestamp() => $_has(0);
  @$pb.TagNumber(1)
  void clearTimestamp() => $_clearField(1);

  @$pb.TagNumber(2)
  Money get value => $_getN(1);
  @$pb.TagNumber(2)
  set value(Money value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasValue() => $_has(1);
  @$pb.TagNumber(2)
  void clearValue() => $_clearField(2);
  @$pb.TagNumber(2)
  Money ensureValue() => $_ensure(1);
}

class Money extends $pb.GeneratedMessage {
  factory Money({
    $fixnum.Int64? amount,
    $core.int? decimalPoints,
    Currency? currency,
  }) {
    final result = create();
    if (amount != null) result.amount = amount;
    if (decimalPoints != null) result.decimalPoints = decimalPoints;
    if (currency != null) result.currency = currency;
    return result;
  }

  Money._();

  factory Money.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Money.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Money',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'portfolio'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'amount')
    ..aI(2, _omitFieldNames ? '' : 'decimalPoints')
    ..aE<Currency>(3, _omitFieldNames ? '' : 'currency',
        enumValues: Currency.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Money clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Money copyWith(void Function(Money) updates) =>
      super.copyWith((message) => updates(message as Money)) as Money;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Money create() => Money._();
  @$core.override
  Money createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Money getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Money>(create);
  static Money? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get amount => $_getI64(0);
  @$pb.TagNumber(1)
  set amount($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAmount() => $_has(0);
  @$pb.TagNumber(1)
  void clearAmount() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get decimalPoints => $_getIZ(1);
  @$pb.TagNumber(2)
  set decimalPoints($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDecimalPoints() => $_has(1);
  @$pb.TagNumber(2)
  void clearDecimalPoints() => $_clearField(2);

  @$pb.TagNumber(3)
  Currency get currency => $_getN(2);
  @$pb.TagNumber(3)
  set currency(Currency value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasCurrency() => $_has(2);
  @$pb.TagNumber(3)
  void clearCurrency() => $_clearField(3);
}

/// Response for the Portfolio Overview
class PortfolioOverview extends $pb.GeneratedMessage {
  factory PortfolioOverview({
    Money? totalBalance,
    Money? totalGainLoss,
    $core.Iterable<Asset>? assets,
    $core.Iterable<PricePoint>? history,
  }) {
    final result = create();
    if (totalBalance != null) result.totalBalance = totalBalance;
    if (totalGainLoss != null) result.totalGainLoss = totalGainLoss;
    if (assets != null) result.assets.addAll(assets);
    if (history != null) result.history.addAll(history);
    return result;
  }

  PortfolioOverview._();

  factory PortfolioOverview.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PortfolioOverview.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PortfolioOverview',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'portfolio'),
      createEmptyInstance: create)
    ..aOM<Money>(1, _omitFieldNames ? '' : 'totalBalance',
        subBuilder: Money.create)
    ..aOM<Money>(2, _omitFieldNames ? '' : 'totalGainLoss',
        subBuilder: Money.create)
    ..pPM<Asset>(3, _omitFieldNames ? '' : 'assets', subBuilder: Asset.create)
    ..pPM<PricePoint>(4, _omitFieldNames ? '' : 'history',
        subBuilder: PricePoint.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PortfolioOverview clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PortfolioOverview copyWith(void Function(PortfolioOverview) updates) =>
      super.copyWith((message) => updates(message as PortfolioOverview))
          as PortfolioOverview;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PortfolioOverview create() => PortfolioOverview._();
  @$core.override
  PortfolioOverview createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static PortfolioOverview getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PortfolioOverview>(create);
  static PortfolioOverview? _defaultInstance;

  @$pb.TagNumber(1)
  Money get totalBalance => $_getN(0);
  @$pb.TagNumber(1)
  set totalBalance(Money value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTotalBalance() => $_has(0);
  @$pb.TagNumber(1)
  void clearTotalBalance() => $_clearField(1);
  @$pb.TagNumber(1)
  Money ensureTotalBalance() => $_ensure(0);

  @$pb.TagNumber(2)
  Money get totalGainLoss => $_getN(1);
  @$pb.TagNumber(2)
  set totalGainLoss(Money value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasTotalGainLoss() => $_has(1);
  @$pb.TagNumber(2)
  void clearTotalGainLoss() => $_clearField(2);
  @$pb.TagNumber(2)
  Money ensureTotalGainLoss() => $_ensure(1);

  @$pb.TagNumber(3)
  $pb.PbList<Asset> get assets => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<PricePoint> get history => $_getList(3);
}

class Empty extends $pb.GeneratedMessage {
  factory Empty() => create();

  Empty._();

  factory Empty.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Empty.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Empty',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'portfolio'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Empty clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Empty copyWith(void Function(Empty) updates) =>
      super.copyWith((message) => updates(message as Empty)) as Empty;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Empty create() => Empty._();
  @$core.override
  Empty createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Empty getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Empty>(create);
  static Empty? _defaultInstance;
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
