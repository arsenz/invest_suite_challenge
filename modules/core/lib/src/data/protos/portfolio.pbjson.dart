// This is a generated file - do not edit.
//
// Generated from portfolio.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use assetTypeDescriptor instead')
const AssetType$json = {
  '1': 'AssetType',
  '2': [
    {'1': 'STOCK', '2': 0},
    {'1': 'ETF', '2': 1},
    {'1': 'CRYPTO', '2': 2},
  ],
};

/// Descriptor for `AssetType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List assetTypeDescriptor = $convert.base64Decode(
    'CglBc3NldFR5cGUSCQoFU1RPQ0sQABIHCgNFVEYQARIKCgZDUllQVE8QAg==');

@$core.Deprecated('Use currencyDescriptor instead')
const Currency$json = {
  '1': 'Currency',
  '2': [
    {'1': 'USD', '2': 0},
    {'1': 'EUR', '2': 1},
  ],
};

/// Descriptor for `Currency`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List currencyDescriptor =
    $convert.base64Decode('CghDdXJyZW5jeRIHCgNVU0QQABIHCgNFVVIQAQ==');

@$core.Deprecated('Use assetDescriptor instead')
const Asset$json = {
  '1': 'Asset',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'symbol', '3': 2, '4': 1, '5': 9, '10': 'symbol'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {
      '1': 'current_price',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.portfolio.Money',
      '10': 'currentPrice'
    },
    {
      '1': 'price_change_percentage',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.portfolio.Money',
      '10': 'priceChangePercentage'
    },
    {
      '1': 'type',
      '3': 6,
      '4': 1,
      '5': 14,
      '6': '.portfolio.AssetType',
      '10': 'type'
    },
  ],
};

/// Descriptor for `Asset`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List assetDescriptor = $convert.base64Decode(
    'CgVBc3NldBIOCgJpZBgBIAEoCVICaWQSFgoGc3ltYm9sGAIgASgJUgZzeW1ib2wSEgoEbmFtZR'
    'gDIAEoCVIEbmFtZRI1Cg1jdXJyZW50X3ByaWNlGAQgASgLMhAucG9ydGZvbGlvLk1vbmV5Ugxj'
    'dXJyZW50UHJpY2USSAoXcHJpY2VfY2hhbmdlX3BlcmNlbnRhZ2UYBSABKAsyEC5wb3J0Zm9saW'
    '8uTW9uZXlSFXByaWNlQ2hhbmdlUGVyY2VudGFnZRIoCgR0eXBlGAYgASgOMhQucG9ydGZvbGlv'
    'LkFzc2V0VHlwZVIEdHlwZQ==');

@$core.Deprecated('Use pricePointDescriptor instead')
const PricePoint$json = {
  '1': 'PricePoint',
  '2': [
    {'1': 'timestamp', '3': 1, '4': 1, '5': 3, '10': 'timestamp'},
    {
      '1': 'value',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.portfolio.Money',
      '10': 'value'
    },
  ],
};

/// Descriptor for `PricePoint`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pricePointDescriptor = $convert.base64Decode(
    'CgpQcmljZVBvaW50EhwKCXRpbWVzdGFtcBgBIAEoA1IJdGltZXN0YW1wEiYKBXZhbHVlGAIgAS'
    'gLMhAucG9ydGZvbGlvLk1vbmV5UgV2YWx1ZQ==');

@$core.Deprecated('Use moneyDescriptor instead')
const Money$json = {
  '1': 'Money',
  '2': [
    {'1': 'amount', '3': 1, '4': 1, '5': 3, '10': 'amount'},
    {'1': 'decimal_points', '3': 2, '4': 1, '5': 5, '10': 'decimalPoints'},
    {
      '1': 'currency',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.portfolio.Currency',
      '10': 'currency'
    },
  ],
};

/// Descriptor for `Money`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List moneyDescriptor = $convert.base64Decode(
    'CgVNb25leRIWCgZhbW91bnQYASABKANSBmFtb3VudBIlCg5kZWNpbWFsX3BvaW50cxgCIAEoBV'
    'INZGVjaW1hbFBvaW50cxIvCghjdXJyZW5jeRgDIAEoDjITLnBvcnRmb2xpby5DdXJyZW5jeVII'
    'Y3VycmVuY3k=');

@$core.Deprecated('Use portfolioOverviewDescriptor instead')
const PortfolioOverview$json = {
  '1': 'PortfolioOverview',
  '2': [
    {
      '1': 'total_balance',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.portfolio.Money',
      '10': 'totalBalance'
    },
    {
      '1': 'total_gain_loss',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.portfolio.Money',
      '10': 'totalGainLoss'
    },
    {
      '1': 'assets',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.portfolio.Asset',
      '10': 'assets'
    },
    {
      '1': 'history',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.portfolio.PricePoint',
      '10': 'history'
    },
  ],
};

/// Descriptor for `PortfolioOverview`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List portfolioOverviewDescriptor = $convert.base64Decode(
    'ChFQb3J0Zm9saW9PdmVydmlldxI1Cg10b3RhbF9iYWxhbmNlGAEgASgLMhAucG9ydGZvbGlvLk'
    '1vbmV5Ugx0b3RhbEJhbGFuY2USOAoPdG90YWxfZ2Fpbl9sb3NzGAIgASgLMhAucG9ydGZvbGlv'
    'Lk1vbmV5Ug10b3RhbEdhaW5Mb3NzEigKBmFzc2V0cxgDIAMoCzIQLnBvcnRmb2xpby5Bc3NldF'
    'IGYXNzZXRzEi8KB2hpc3RvcnkYBCADKAsyFS5wb3J0Zm9saW8uUHJpY2VQb2ludFIHaGlzdG9y'
    'eQ==');

@$core.Deprecated('Use emptyDescriptor instead')
const Empty$json = {
  '1': 'Empty',
};

/// Descriptor for `Empty`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List emptyDescriptor =
    $convert.base64Decode('CgVFbXB0eQ==');
