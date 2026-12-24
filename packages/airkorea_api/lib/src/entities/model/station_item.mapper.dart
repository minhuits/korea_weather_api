// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'station_item.dart';

class StationItemMapper extends ClassMapperBase<StationItem> {
  StationItemMapper._();

  static StationItemMapper? _instance;
  static StationItemMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = StationItemMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'StationItem';

  static String _$stationName(StationItem v) => v.stationName;
  static const Field<StationItem, String> _f$stationName = Field(
    'stationName',
    _$stationName,
  );
  static String? _$address(StationItem v) => v.address;
  static const Field<StationItem, String> _f$address = Field(
    'address',
    _$address,
    key: r'addr',
    opt: true,
    hook: AirKoreaNullableStringHook(),
  );
  static int? _$installedYear(StationItem v) => v.installedYear;
  static const Field<StationItem, int> _f$installedYear = Field(
    'installedYear',
    _$installedYear,
    key: r'year',
    opt: true,
    hook: AirKoreaNullableIntHook(),
  );
  static String? _$measuredItems(StationItem v) => v.measuredItems;
  static const Field<StationItem, String> _f$measuredItems = Field(
    'measuredItems',
    _$measuredItems,
    key: r'item',
    opt: true,
    hook: AirKoreaNullableStringHook(),
  );
  static String? _$networkName(StationItem v) => v.networkName;
  static const Field<StationItem, String> _f$networkName = Field(
    'networkName',
    _$networkName,
    key: r'mangName',
    opt: true,
    hook: AirKoreaNullableStringHook(),
  );
  static double? _$latitude(StationItem v) => v.latitude;
  static const Field<StationItem, double> _f$latitude = Field(
    'latitude',
    _$latitude,
    key: r'dmX',
    opt: true,
    hook: AirKoreaNullableDoubleHook(),
  );
  static double? _$longitude(StationItem v) => v.longitude;
  static const Field<StationItem, double> _f$longitude = Field(
    'longitude',
    _$longitude,
    key: r'dmY',
    opt: true,
    hook: AirKoreaNullableDoubleHook(),
  );

  @override
  final MappableFields<StationItem> fields = const {
    #stationName: _f$stationName,
    #address: _f$address,
    #installedYear: _f$installedYear,
    #measuredItems: _f$measuredItems,
    #networkName: _f$networkName,
    #latitude: _f$latitude,
    #longitude: _f$longitude,
  };

  static StationItem _instantiate(DecodingData data) {
    return StationItem(
      stationName: data.dec(_f$stationName),
      address: data.dec(_f$address),
      installedYear: data.dec(_f$installedYear),
      measuredItems: data.dec(_f$measuredItems),
      networkName: data.dec(_f$networkName),
      latitude: data.dec(_f$latitude),
      longitude: data.dec(_f$longitude),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static StationItem fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<StationItem>(map);
  }

  static StationItem fromJson(String json) {
    return ensureInitialized().decodeJson<StationItem>(json);
  }
}

mixin StationItemMappable {
  String toJson() {
    return StationItemMapper.ensureInitialized().encodeJson<StationItem>(
      this as StationItem,
    );
  }

  Map<String, dynamic> toMap() {
    return StationItemMapper.ensureInitialized().encodeMap<StationItem>(
      this as StationItem,
    );
  }

  StationItemCopyWith<StationItem, StationItem, StationItem> get copyWith =>
      _StationItemCopyWithImpl<StationItem, StationItem>(
        this as StationItem,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return StationItemMapper.ensureInitialized().stringifyValue(
      this as StationItem,
    );
  }

  @override
  bool operator ==(Object other) {
    return StationItemMapper.ensureInitialized().equalsValue(
      this as StationItem,
      other,
    );
  }

  @override
  int get hashCode {
    return StationItemMapper.ensureInitialized().hashValue(this as StationItem);
  }
}

extension StationItemValueCopy<$R, $Out>
    on ObjectCopyWith<$R, StationItem, $Out> {
  StationItemCopyWith<$R, StationItem, $Out> get $asStationItem =>
      $base.as((v, t, t2) => _StationItemCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class StationItemCopyWith<$R, $In extends StationItem, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    String? stationName,
    String? address,
    int? installedYear,
    String? measuredItems,
    String? networkName,
    double? latitude,
    double? longitude,
  });
  StationItemCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _StationItemCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, StationItem, $Out>
    implements StationItemCopyWith<$R, StationItem, $Out> {
  _StationItemCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<StationItem> $mapper =
      StationItemMapper.ensureInitialized();
  @override
  $R call({
    String? stationName,
    Object? address = $none,
    Object? installedYear = $none,
    Object? measuredItems = $none,
    Object? networkName = $none,
    Object? latitude = $none,
    Object? longitude = $none,
  }) => $apply(
    FieldCopyWithData({
      if (stationName != null) #stationName: stationName,
      if (address != $none) #address: address,
      if (installedYear != $none) #installedYear: installedYear,
      if (measuredItems != $none) #measuredItems: measuredItems,
      if (networkName != $none) #networkName: networkName,
      if (latitude != $none) #latitude: latitude,
      if (longitude != $none) #longitude: longitude,
    }),
  );
  @override
  StationItem $make(CopyWithData data) => StationItem(
    stationName: data.get(#stationName, or: $value.stationName),
    address: data.get(#address, or: $value.address),
    installedYear: data.get(#installedYear, or: $value.installedYear),
    measuredItems: data.get(#measuredItems, or: $value.measuredItems),
    networkName: data.get(#networkName, or: $value.networkName),
    latitude: data.get(#latitude, or: $value.latitude),
    longitude: data.get(#longitude, or: $value.longitude),
  );

  @override
  StationItemCopyWith<$R2, StationItem, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _StationItemCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

