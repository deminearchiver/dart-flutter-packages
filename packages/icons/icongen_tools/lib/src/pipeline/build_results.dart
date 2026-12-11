import 'package:icongen/icongen.dart';
import 'package:icongen_tools/pipeline.dart';
import 'package:meta/meta.dart';

@optionalTypeArgs
@immutable
class const PipelineSubsetResult<EntryType extends PipelineEntry>(
  final EntryType entry, {
  required super.bytes,
  required final SubsetFormat format,
  required final Uri asset,
}) extends SubsetResult {
  new fromSubsetResult(
    SubsetResult subsetResult, {
    required EntryType entry,
    required SubsetFormat format,
    required Uri asset,
  }) : this(entry, bytes: subsetResult.bytes, format: format, asset: asset);

  @override
  String toString() =>
      "PipelineSubsetResult<$EntryType>("
      "$entry, bytes: $bytes, format: $format, asset: $asset"
      ")";

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      runtimeType == other.runtimeType &&
          other is PipelineSubsetResult<EntryType> &&
          entry == other.entry &&
          bytes == other.bytes &&
          format == other.format &&
          asset == other.asset;

  @override
  int get hashCode => Object.hash(runtimeType, entry, bytes, format, asset);
}

@optionalTypeArgs
@immutable
class const PipelineBindingsResult<EntryType extends PipelineEntry>(
  final EntryType entry, {
  required super.code,
}) extends BindingsResult {
  new fromBindingsResult(
    BindingsResult bindingsResult, {
    required EntryType entry,
  }) : this(entry, code: bindingsResult.code);

  @override
  String toString() =>
      "PipelineBindingsResult<$EntryType>($entry, code: $code)";

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      runtimeType == other.runtimeType &&
          other is PipelineBindingsResult<EntryType> &&
          entry == other.entry &&
          code == other.code;

  @override
  int get hashCode => Object.hash(runtimeType, entry, code);
}
