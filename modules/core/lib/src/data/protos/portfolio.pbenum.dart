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

import 'package:protobuf/protobuf.dart' as $pb;

class AssetType extends $pb.ProtobufEnum {
  static const AssetType STOCK = AssetType._(0, _omitEnumNames ? '' : 'STOCK');
  static const AssetType ETF = AssetType._(1, _omitEnumNames ? '' : 'ETF');
  static const AssetType CRYPTO =
      AssetType._(2, _omitEnumNames ? '' : 'CRYPTO');

  static const $core.List<AssetType> values = <AssetType>[
    STOCK,
    ETF,
    CRYPTO,
  ];

  static final $core.List<AssetType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static AssetType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const AssetType._(super.value, super.name);
}

class Currency extends $pb.ProtobufEnum {
  static const Currency USD = Currency._(0, _omitEnumNames ? '' : 'USD');
  static const Currency EUR = Currency._(1, _omitEnumNames ? '' : 'EUR');

  static const $core.List<Currency> values = <Currency>[
    USD,
    EUR,
  ];

  static final $core.List<Currency?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static Currency? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Currency._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
