// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'air_measurement_item.dart';

class AirMeasurementItemMapper extends ClassMapperBase<AirMeasurementItem> {
  AirMeasurementItemMapper._();

  static AirMeasurementItemMapper? _instance;
  static AirMeasurementItemMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = AirMeasurementItemMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'AirMeasurementItem';

  static String? _$stationName(AirMeasurementItem v) => v.stationName;
  static const Field<AirMeasurementItem, String> _f$stationName = Field(
    'stationName',
    _$stationName,
    opt: true,
    hook: AirKoreaNullableStringHook(),
  );
  static String? _$sidoName(AirMeasurementItem v) => v.sidoName;
  static const Field<AirMeasurementItem, String> _f$sidoName = Field(
    'sidoName',
    _$sidoName,
    opt: true,
    hook: AirKoreaNullableStringHook(),
  );
  static String? _$dataTime(AirMeasurementItem v) => v.dataTime;
  static const Field<AirMeasurementItem, String> _f$dataTime = Field(
    'dataTime',
    _$dataTime,
    opt: true,
    hook: AirKoreaNullableStringHook(),
  );
  static String? _$networkName(AirMeasurementItem v) => v.networkName;
  static const Field<AirMeasurementItem, String> _f$networkName = Field(
    'networkName',
    _$networkName,
    key: r'mangName',
    opt: true,
    hook: AirKoreaNullableStringHook(),
  );
  static int? _$pm10(AirMeasurementItem v) => v.pm10;
  static const Field<AirMeasurementItem, int> _f$pm10 = Field(
    'pm10',
    _$pm10,
    key: r'pm10Value',
    opt: true,
    hook: AirKoreaNullableIntHook(),
  );
  static int? _$pm25(AirMeasurementItem v) => v.pm25;
  static const Field<AirMeasurementItem, int> _f$pm25 = Field(
    'pm25',
    _$pm25,
    key: r'pm25Value',
    opt: true,
    hook: AirKoreaNullableIntHook(),
  );
  static int? _$khai(AirMeasurementItem v) => v.khai;
  static const Field<AirMeasurementItem, int> _f$khai = Field(
    'khai',
    _$khai,
    key: r'khaiValue',
    opt: true,
    hook: AirKoreaNullableIntHook(),
  );
  static double? _$so2(AirMeasurementItem v) => v.so2;
  static const Field<AirMeasurementItem, double> _f$so2 = Field(
    'so2',
    _$so2,
    key: r'so2Value',
    opt: true,
    hook: AirKoreaNullableDoubleHook(),
  );
  static double? _$co(AirMeasurementItem v) => v.co;
  static const Field<AirMeasurementItem, double> _f$co = Field(
    'co',
    _$co,
    key: r'coValue',
    opt: true,
    hook: AirKoreaNullableDoubleHook(),
  );
  static double? _$o3(AirMeasurementItem v) => v.o3;
  static const Field<AirMeasurementItem, double> _f$o3 = Field(
    'o3',
    _$o3,
    key: r'o3Value',
    opt: true,
    hook: AirKoreaNullableDoubleHook(),
  );
  static double? _$no2(AirMeasurementItem v) => v.no2;
  static const Field<AirMeasurementItem, double> _f$no2 = Field(
    'no2',
    _$no2,
    key: r'no2Value',
    opt: true,
    hook: AirKoreaNullableDoubleHook(),
  );
  static String? _$pm10GradeCode(AirMeasurementItem v) => v.pm10GradeCode;
  static const Field<AirMeasurementItem, String> _f$pm10GradeCode = Field(
    'pm10GradeCode',
    _$pm10GradeCode,
    key: r'pm10Grade',
    opt: true,
    hook: AirKoreaNullableStringHook(),
  );
  static String? _$pm25GradeCode(AirMeasurementItem v) => v.pm25GradeCode;
  static const Field<AirMeasurementItem, String> _f$pm25GradeCode = Field(
    'pm25GradeCode',
    _$pm25GradeCode,
    key: r'pm25Grade',
    opt: true,
    hook: AirKoreaNullableStringHook(),
  );
  static String? _$khaiGradeCode(AirMeasurementItem v) => v.khaiGradeCode;
  static const Field<AirMeasurementItem, String> _f$khaiGradeCode = Field(
    'khaiGradeCode',
    _$khaiGradeCode,
    key: r'khaiGrade',
    opt: true,
    hook: AirKoreaNullableStringHook(),
  );
  static String? _$so2GradeCode(AirMeasurementItem v) => v.so2GradeCode;
  static const Field<AirMeasurementItem, String> _f$so2GradeCode = Field(
    'so2GradeCode',
    _$so2GradeCode,
    key: r'so2Grade',
    opt: true,
    hook: AirKoreaNullableStringHook(),
  );
  static String? _$coGradeCode(AirMeasurementItem v) => v.coGradeCode;
  static const Field<AirMeasurementItem, String> _f$coGradeCode = Field(
    'coGradeCode',
    _$coGradeCode,
    key: r'coGrade',
    opt: true,
    hook: AirKoreaNullableStringHook(),
  );
  static String? _$o3GradeCode(AirMeasurementItem v) => v.o3GradeCode;
  static const Field<AirMeasurementItem, String> _f$o3GradeCode = Field(
    'o3GradeCode',
    _$o3GradeCode,
    key: r'o3Grade',
    opt: true,
    hook: AirKoreaNullableStringHook(),
  );
  static String? _$no2GradeCode(AirMeasurementItem v) => v.no2GradeCode;
  static const Field<AirMeasurementItem, String> _f$no2GradeCode = Field(
    'no2GradeCode',
    _$no2GradeCode,
    key: r'no2Grade',
    opt: true,
    hook: AirKoreaNullableStringHook(),
  );

  @override
  final MappableFields<AirMeasurementItem> fields = const {
    #stationName: _f$stationName,
    #sidoName: _f$sidoName,
    #dataTime: _f$dataTime,
    #networkName: _f$networkName,
    #pm10: _f$pm10,
    #pm25: _f$pm25,
    #khai: _f$khai,
    #so2: _f$so2,
    #co: _f$co,
    #o3: _f$o3,
    #no2: _f$no2,
    #pm10GradeCode: _f$pm10GradeCode,
    #pm25GradeCode: _f$pm25GradeCode,
    #khaiGradeCode: _f$khaiGradeCode,
    #so2GradeCode: _f$so2GradeCode,
    #coGradeCode: _f$coGradeCode,
    #o3GradeCode: _f$o3GradeCode,
    #no2GradeCode: _f$no2GradeCode,
  };

  static AirMeasurementItem _instantiate(DecodingData data) {
    return AirMeasurementItem(
      stationName: data.dec(_f$stationName),
      sidoName: data.dec(_f$sidoName),
      dataTime: data.dec(_f$dataTime),
      networkName: data.dec(_f$networkName),
      pm10: data.dec(_f$pm10),
      pm25: data.dec(_f$pm25),
      khai: data.dec(_f$khai),
      so2: data.dec(_f$so2),
      co: data.dec(_f$co),
      o3: data.dec(_f$o3),
      no2: data.dec(_f$no2),
      pm10GradeCode: data.dec(_f$pm10GradeCode),
      pm25GradeCode: data.dec(_f$pm25GradeCode),
      khaiGradeCode: data.dec(_f$khaiGradeCode),
      so2GradeCode: data.dec(_f$so2GradeCode),
      coGradeCode: data.dec(_f$coGradeCode),
      o3GradeCode: data.dec(_f$o3GradeCode),
      no2GradeCode: data.dec(_f$no2GradeCode),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static AirMeasurementItem fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<AirMeasurementItem>(map);
  }

  static AirMeasurementItem fromJson(String json) {
    return ensureInitialized().decodeJson<AirMeasurementItem>(json);
  }
}

mixin AirMeasurementItemMappable {
  String toJson() {
    return AirMeasurementItemMapper.ensureInitialized()
        .encodeJson<AirMeasurementItem>(this as AirMeasurementItem);
  }

  Map<String, dynamic> toMap() {
    return AirMeasurementItemMapper.ensureInitialized()
        .encodeMap<AirMeasurementItem>(this as AirMeasurementItem);
  }

  AirMeasurementItemCopyWith<
    AirMeasurementItem,
    AirMeasurementItem,
    AirMeasurementItem
  >
  get copyWith =>
      _AirMeasurementItemCopyWithImpl<AirMeasurementItem, AirMeasurementItem>(
        this as AirMeasurementItem,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return AirMeasurementItemMapper.ensureInitialized().stringifyValue(
      this as AirMeasurementItem,
    );
  }

  @override
  bool operator ==(Object other) {
    return AirMeasurementItemMapper.ensureInitialized().equalsValue(
      this as AirMeasurementItem,
      other,
    );
  }

  @override
  int get hashCode {
    return AirMeasurementItemMapper.ensureInitialized().hashValue(
      this as AirMeasurementItem,
    );
  }
}

extension AirMeasurementItemValueCopy<$R, $Out>
    on ObjectCopyWith<$R, AirMeasurementItem, $Out> {
  AirMeasurementItemCopyWith<$R, AirMeasurementItem, $Out>
  get $asAirMeasurementItem => $base.as(
    (v, t, t2) => _AirMeasurementItemCopyWithImpl<$R, $Out>(v, t, t2),
  );
}

abstract class AirMeasurementItemCopyWith<
  $R,
  $In extends AirMeasurementItem,
  $Out
>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    String? stationName,
    String? sidoName,
    String? dataTime,
    String? networkName,
    int? pm10,
    int? pm25,
    int? khai,
    double? so2,
    double? co,
    double? o3,
    double? no2,
    String? pm10GradeCode,
    String? pm25GradeCode,
    String? khaiGradeCode,
    String? so2GradeCode,
    String? coGradeCode,
    String? o3GradeCode,
    String? no2GradeCode,
  });
  AirMeasurementItemCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _AirMeasurementItemCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, AirMeasurementItem, $Out>
    implements AirMeasurementItemCopyWith<$R, AirMeasurementItem, $Out> {
  _AirMeasurementItemCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<AirMeasurementItem> $mapper =
      AirMeasurementItemMapper.ensureInitialized();
  @override
  $R call({
    Object? stationName = $none,
    Object? sidoName = $none,
    Object? dataTime = $none,
    Object? networkName = $none,
    Object? pm10 = $none,
    Object? pm25 = $none,
    Object? khai = $none,
    Object? so2 = $none,
    Object? co = $none,
    Object? o3 = $none,
    Object? no2 = $none,
    Object? pm10GradeCode = $none,
    Object? pm25GradeCode = $none,
    Object? khaiGradeCode = $none,
    Object? so2GradeCode = $none,
    Object? coGradeCode = $none,
    Object? o3GradeCode = $none,
    Object? no2GradeCode = $none,
  }) => $apply(
    FieldCopyWithData({
      if (stationName != $none) #stationName: stationName,
      if (sidoName != $none) #sidoName: sidoName,
      if (dataTime != $none) #dataTime: dataTime,
      if (networkName != $none) #networkName: networkName,
      if (pm10 != $none) #pm10: pm10,
      if (pm25 != $none) #pm25: pm25,
      if (khai != $none) #khai: khai,
      if (so2 != $none) #so2: so2,
      if (co != $none) #co: co,
      if (o3 != $none) #o3: o3,
      if (no2 != $none) #no2: no2,
      if (pm10GradeCode != $none) #pm10GradeCode: pm10GradeCode,
      if (pm25GradeCode != $none) #pm25GradeCode: pm25GradeCode,
      if (khaiGradeCode != $none) #khaiGradeCode: khaiGradeCode,
      if (so2GradeCode != $none) #so2GradeCode: so2GradeCode,
      if (coGradeCode != $none) #coGradeCode: coGradeCode,
      if (o3GradeCode != $none) #o3GradeCode: o3GradeCode,
      if (no2GradeCode != $none) #no2GradeCode: no2GradeCode,
    }),
  );
  @override
  AirMeasurementItem $make(CopyWithData data) => AirMeasurementItem(
    stationName: data.get(#stationName, or: $value.stationName),
    sidoName: data.get(#sidoName, or: $value.sidoName),
    dataTime: data.get(#dataTime, or: $value.dataTime),
    networkName: data.get(#networkName, or: $value.networkName),
    pm10: data.get(#pm10, or: $value.pm10),
    pm25: data.get(#pm25, or: $value.pm25),
    khai: data.get(#khai, or: $value.khai),
    so2: data.get(#so2, or: $value.so2),
    co: data.get(#co, or: $value.co),
    o3: data.get(#o3, or: $value.o3),
    no2: data.get(#no2, or: $value.no2),
    pm10GradeCode: data.get(#pm10GradeCode, or: $value.pm10GradeCode),
    pm25GradeCode: data.get(#pm25GradeCode, or: $value.pm25GradeCode),
    khaiGradeCode: data.get(#khaiGradeCode, or: $value.khaiGradeCode),
    so2GradeCode: data.get(#so2GradeCode, or: $value.so2GradeCode),
    coGradeCode: data.get(#coGradeCode, or: $value.coGradeCode),
    o3GradeCode: data.get(#o3GradeCode, or: $value.o3GradeCode),
    no2GradeCode: data.get(#no2GradeCode, or: $value.no2GradeCode),
  );

  @override
  AirMeasurementItemCopyWith<$R2, AirMeasurementItem, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _AirMeasurementItemCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

