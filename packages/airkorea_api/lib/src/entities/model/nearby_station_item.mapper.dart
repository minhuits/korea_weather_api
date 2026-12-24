// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'nearby_station_item.dart';

class NearbyStationItemMapper extends ClassMapperBase<NearbyStationItem> {
  NearbyStationItemMapper._();

  static NearbyStationItemMapper? _instance;
  static NearbyStationItemMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = NearbyStationItemMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'NearbyStationItem';

  static String _$stationName(NearbyStationItem v) => v.stationName;
  static const Field<NearbyStationItem, String> _f$stationName = Field(
    'stationName',
    _$stationName,
  );
  static String? _$address(NearbyStationItem v) => v.address;
  static const Field<NearbyStationItem, String> _f$address = Field(
    'address',
    _$address,
    key: r'addr',
    opt: true,
    hook: AirKoreaNullableStringHook(),
  );
  static double? _$distanceKm(NearbyStationItem v) => v.distanceKm;
  static const Field<NearbyStationItem, double> _f$distanceKm = Field(
    'distanceKm',
    _$distanceKm,
    key: r'tm',
    opt: true,
    hook: AirKoreaNullableDoubleHook(),
  );

  @override
  final MappableFields<NearbyStationItem> fields = const {
    #stationName: _f$stationName,
    #address: _f$address,
    #distanceKm: _f$distanceKm,
  };

  static NearbyStationItem _instantiate(DecodingData data) {
    return NearbyStationItem(
      stationName: data.dec(_f$stationName),
      address: data.dec(_f$address),
      distanceKm: data.dec(_f$distanceKm),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static NearbyStationItem fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<NearbyStationItem>(map);
  }

  static NearbyStationItem fromJson(String json) {
    return ensureInitialized().decodeJson<NearbyStationItem>(json);
  }
}

mixin NearbyStationItemMappable {
  String toJson() {
    return NearbyStationItemMapper.ensureInitialized()
        .encodeJson<NearbyStationItem>(this as NearbyStationItem);
  }

  Map<String, dynamic> toMap() {
    return NearbyStationItemMapper.ensureInitialized()
        .encodeMap<NearbyStationItem>(this as NearbyStationItem);
  }

  NearbyStationItemCopyWith<
    NearbyStationItem,
    NearbyStationItem,
    NearbyStationItem
  >
  get copyWith =>
      _NearbyStationItemCopyWithImpl<NearbyStationItem, NearbyStationItem>(
        this as NearbyStationItem,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return NearbyStationItemMapper.ensureInitialized().stringifyValue(
      this as NearbyStationItem,
    );
  }

  @override
  bool operator ==(Object other) {
    return NearbyStationItemMapper.ensureInitialized().equalsValue(
      this as NearbyStationItem,
      other,
    );
  }

  @override
  int get hashCode {
    return NearbyStationItemMapper.ensureInitialized().hashValue(
      this as NearbyStationItem,
    );
  }
}

extension NearbyStationItemValueCopy<$R, $Out>
    on ObjectCopyWith<$R, NearbyStationItem, $Out> {
  NearbyStationItemCopyWith<$R, NearbyStationItem, $Out>
  get $asNearbyStationItem => $base.as(
    (v, t, t2) => _NearbyStationItemCopyWithImpl<$R, $Out>(v, t, t2),
  );
}

abstract class NearbyStationItemCopyWith<
  $R,
  $In extends NearbyStationItem,
  $Out
>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({String? stationName, String? address, double? distanceKm});
  NearbyStationItemCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _NearbyStationItemCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, NearbyStationItem, $Out>
    implements NearbyStationItemCopyWith<$R, NearbyStationItem, $Out> {
  _NearbyStationItemCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<NearbyStationItem> $mapper =
      NearbyStationItemMapper.ensureInitialized();
  @override
  $R call({
    String? stationName,
    Object? address = $none,
    Object? distanceKm = $none,
  }) => $apply(
    FieldCopyWithData({
      if (stationName != null) #stationName: stationName,
      if (address != $none) #address: address,
      if (distanceKm != $none) #distanceKm: distanceKm,
    }),
  );
  @override
  NearbyStationItem $make(CopyWithData data) => NearbyStationItem(
    stationName: data.get(#stationName, or: $value.stationName),
    address: data.get(#address, or: $value.address),
    distanceKm: data.get(#distanceKm, or: $value.distanceKm),
  );

  @override
  NearbyStationItemCopyWith<$R2, NearbyStationItem, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _NearbyStationItemCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

