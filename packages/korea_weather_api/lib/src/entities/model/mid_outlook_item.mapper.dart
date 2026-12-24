// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'mid_outlook_item.dart';

class MidOutlookItemMapper extends ClassMapperBase<MidOutlookItem> {
  MidOutlookItemMapper._();

  static MidOutlookItemMapper? _instance;
  static MidOutlookItemMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = MidOutlookItemMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'MidOutlookItem';

  static String _$summary(MidOutlookItem v) => v.summary;
  static const Field<MidOutlookItem, String> _f$summary = Field(
    'summary',
    _$summary,
    key: r'wfSv',
  );

  @override
  final MappableFields<MidOutlookItem> fields = const {#summary: _f$summary};

  static MidOutlookItem _instantiate(DecodingData data) {
    return MidOutlookItem(summary: data.dec(_f$summary));
  }

  @override
  final Function instantiate = _instantiate;

  static MidOutlookItem fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<MidOutlookItem>(map);
  }

  static MidOutlookItem fromJson(String json) {
    return ensureInitialized().decodeJson<MidOutlookItem>(json);
  }
}

mixin MidOutlookItemMappable {
  String toJson() {
    return MidOutlookItemMapper.ensureInitialized().encodeJson<MidOutlookItem>(
      this as MidOutlookItem,
    );
  }

  Map<String, dynamic> toMap() {
    return MidOutlookItemMapper.ensureInitialized().encodeMap<MidOutlookItem>(
      this as MidOutlookItem,
    );
  }

  MidOutlookItemCopyWith<MidOutlookItem, MidOutlookItem, MidOutlookItem>
  get copyWith => _MidOutlookItemCopyWithImpl<MidOutlookItem, MidOutlookItem>(
    this as MidOutlookItem,
    $identity,
    $identity,
  );
  @override
  String toString() {
    return MidOutlookItemMapper.ensureInitialized().stringifyValue(
      this as MidOutlookItem,
    );
  }

  @override
  bool operator ==(Object other) {
    return MidOutlookItemMapper.ensureInitialized().equalsValue(
      this as MidOutlookItem,
      other,
    );
  }

  @override
  int get hashCode {
    return MidOutlookItemMapper.ensureInitialized().hashValue(
      this as MidOutlookItem,
    );
  }
}

extension MidOutlookItemValueCopy<$R, $Out>
    on ObjectCopyWith<$R, MidOutlookItem, $Out> {
  MidOutlookItemCopyWith<$R, MidOutlookItem, $Out> get $asMidOutlookItem =>
      $base.as((v, t, t2) => _MidOutlookItemCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class MidOutlookItemCopyWith<$R, $In extends MidOutlookItem, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({String? summary});
  MidOutlookItemCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _MidOutlookItemCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, MidOutlookItem, $Out>
    implements MidOutlookItemCopyWith<$R, MidOutlookItem, $Out> {
  _MidOutlookItemCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<MidOutlookItem> $mapper =
      MidOutlookItemMapper.ensureInitialized();
  @override
  $R call({String? summary}) =>
      $apply(FieldCopyWithData({if (summary != null) #summary: summary}));
  @override
  MidOutlookItem $make(CopyWithData data) =>
      MidOutlookItem(summary: data.get(#summary, or: $value.summary));

  @override
  MidOutlookItemCopyWith<$R2, MidOutlookItem, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _MidOutlookItemCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

