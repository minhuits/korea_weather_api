// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'air_forecast_item.dart';

class AirForecastItemMapper extends ClassMapperBase<AirForecastItem> {
  AirForecastItemMapper._();

  static AirForecastItemMapper? _instance;
  static AirForecastItemMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = AirForecastItemMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'AirForecastItem';

  static String? _$dataTime(AirForecastItem v) => v.dataTime;
  static const Field<AirForecastItem, String> _f$dataTime = Field(
    'dataTime',
    _$dataTime,
    opt: true,
    hook: AirKoreaNullableStringHook(),
  );
  static String? _$informCode(AirForecastItem v) => v.informCode;
  static const Field<AirForecastItem, String> _f$informCode = Field(
    'informCode',
    _$informCode,
    opt: true,
    hook: AirKoreaNullableStringHook(),
  );
  static String? _$forecastDate(AirForecastItem v) => v.forecastDate;
  static const Field<AirForecastItem, String> _f$forecastDate = Field(
    'forecastDate',
    _$forecastDate,
    key: r'informData',
    opt: true,
    hook: AirKoreaNullableStringHook(),
  );
  static String? _$overall(AirForecastItem v) => v.overall;
  static const Field<AirForecastItem, String> _f$overall = Field(
    'overall',
    _$overall,
    key: r'informOverall',
    opt: true,
    hook: AirKoreaNullableStringHook(),
  );
  static String? _$cause(AirForecastItem v) => v.cause;
  static const Field<AirForecastItem, String> _f$cause = Field(
    'cause',
    _$cause,
    key: r'informCause',
    opt: true,
    hook: AirKoreaNullableStringHook(),
  );
  static String? _$rawGrades(AirForecastItem v) => v.rawGrades;
  static const Field<AirForecastItem, String> _f$rawGrades = Field(
    'rawGrades',
    _$rawGrades,
    key: r'informGrade',
    opt: true,
    hook: AirKoreaNullableStringHook(),
  );
  static String? _$actionGuide(AirForecastItem v) => v.actionGuide;
  static const Field<AirForecastItem, String> _f$actionGuide = Field(
    'actionGuide',
    _$actionGuide,
    key: r'actionKnack',
    opt: true,
    hook: AirKoreaNullableStringHook(),
  );

  @override
  final MappableFields<AirForecastItem> fields = const {
    #dataTime: _f$dataTime,
    #informCode: _f$informCode,
    #forecastDate: _f$forecastDate,
    #overall: _f$overall,
    #cause: _f$cause,
    #rawGrades: _f$rawGrades,
    #actionGuide: _f$actionGuide,
  };

  static AirForecastItem _instantiate(DecodingData data) {
    return AirForecastItem(
      dataTime: data.dec(_f$dataTime),
      informCode: data.dec(_f$informCode),
      forecastDate: data.dec(_f$forecastDate),
      overall: data.dec(_f$overall),
      cause: data.dec(_f$cause),
      rawGrades: data.dec(_f$rawGrades),
      actionGuide: data.dec(_f$actionGuide),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static AirForecastItem fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<AirForecastItem>(map);
  }

  static AirForecastItem fromJson(String json) {
    return ensureInitialized().decodeJson<AirForecastItem>(json);
  }
}

mixin AirForecastItemMappable {
  String toJson() {
    return AirForecastItemMapper.ensureInitialized()
        .encodeJson<AirForecastItem>(this as AirForecastItem);
  }

  Map<String, dynamic> toMap() {
    return AirForecastItemMapper.ensureInitialized().encodeMap<AirForecastItem>(
      this as AirForecastItem,
    );
  }

  AirForecastItemCopyWith<AirForecastItem, AirForecastItem, AirForecastItem>
  get copyWith =>
      _AirForecastItemCopyWithImpl<AirForecastItem, AirForecastItem>(
        this as AirForecastItem,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return AirForecastItemMapper.ensureInitialized().stringifyValue(
      this as AirForecastItem,
    );
  }

  @override
  bool operator ==(Object other) {
    return AirForecastItemMapper.ensureInitialized().equalsValue(
      this as AirForecastItem,
      other,
    );
  }

  @override
  int get hashCode {
    return AirForecastItemMapper.ensureInitialized().hashValue(
      this as AirForecastItem,
    );
  }
}

extension AirForecastItemValueCopy<$R, $Out>
    on ObjectCopyWith<$R, AirForecastItem, $Out> {
  AirForecastItemCopyWith<$R, AirForecastItem, $Out> get $asAirForecastItem =>
      $base.as((v, t, t2) => _AirForecastItemCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class AirForecastItemCopyWith<$R, $In extends AirForecastItem, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    String? dataTime,
    String? informCode,
    String? forecastDate,
    String? overall,
    String? cause,
    String? rawGrades,
    String? actionGuide,
  });
  AirForecastItemCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _AirForecastItemCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, AirForecastItem, $Out>
    implements AirForecastItemCopyWith<$R, AirForecastItem, $Out> {
  _AirForecastItemCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<AirForecastItem> $mapper =
      AirForecastItemMapper.ensureInitialized();
  @override
  $R call({
    Object? dataTime = $none,
    Object? informCode = $none,
    Object? forecastDate = $none,
    Object? overall = $none,
    Object? cause = $none,
    Object? rawGrades = $none,
    Object? actionGuide = $none,
  }) => $apply(
    FieldCopyWithData({
      if (dataTime != $none) #dataTime: dataTime,
      if (informCode != $none) #informCode: informCode,
      if (forecastDate != $none) #forecastDate: forecastDate,
      if (overall != $none) #overall: overall,
      if (cause != $none) #cause: cause,
      if (rawGrades != $none) #rawGrades: rawGrades,
      if (actionGuide != $none) #actionGuide: actionGuide,
    }),
  );
  @override
  AirForecastItem $make(CopyWithData data) => AirForecastItem(
    dataTime: data.get(#dataTime, or: $value.dataTime),
    informCode: data.get(#informCode, or: $value.informCode),
    forecastDate: data.get(#forecastDate, or: $value.forecastDate),
    overall: data.get(#overall, or: $value.overall),
    cause: data.get(#cause, or: $value.cause),
    rawGrades: data.get(#rawGrades, or: $value.rawGrades),
    actionGuide: data.get(#actionGuide, or: $value.actionGuide),
  );

  @override
  AirForecastItemCopyWith<$R2, AirForecastItem, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _AirForecastItemCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

