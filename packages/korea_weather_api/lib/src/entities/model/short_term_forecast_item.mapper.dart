// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'short_term_forecast_item.dart';

class ShortTermForecastItemMapper
    extends ClassMapperBase<ShortTermForecastItem> {
  ShortTermForecastItemMapper._();

  static ShortTermForecastItemMapper? _instance;
  static ShortTermForecastItemMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = ShortTermForecastItemMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'ShortTermForecastItem';

  static DateTime _$baseDateTime(ShortTermForecastItem v) => v.baseDateTime;
  static const Field<ShortTermForecastItem, DateTime> _f$baseDateTime = Field(
    'baseDateTime',
    _$baseDateTime,
  );
  static DateTime _$forecastDateTime(ShortTermForecastItem v) =>
      v.forecastDateTime;
  static const Field<ShortTermForecastItem, DateTime> _f$forecastDateTime =
      Field('forecastDateTime', _$forecastDateTime);
  static String _$category(ShortTermForecastItem v) => v.category;
  static const Field<ShortTermForecastItem, String> _f$category = Field(
    'category',
    _$category,
  );
  static String _$fcstValue(ShortTermForecastItem v) => v.fcstValue;
  static const Field<ShortTermForecastItem, String> _f$fcstValue = Field(
    'fcstValue',
    _$fcstValue,
  );
  static int _$nx(ShortTermForecastItem v) => v.nx;
  static const Field<ShortTermForecastItem, int> _f$nx = Field(
    'nx',
    _$nx,
    hook: FlexibleIntHook(),
  );
  static int _$ny(ShortTermForecastItem v) => v.ny;
  static const Field<ShortTermForecastItem, int> _f$ny = Field(
    'ny',
    _$ny,
    hook: FlexibleIntHook(),
  );

  @override
  final MappableFields<ShortTermForecastItem> fields = const {
    #baseDateTime: _f$baseDateTime,
    #forecastDateTime: _f$forecastDateTime,
    #category: _f$category,
    #fcstValue: _f$fcstValue,
    #nx: _f$nx,
    #ny: _f$ny,
  };

  @override
  final MappingHook hook = const KmaDateTimeHook();
  static ShortTermForecastItem _instantiate(DecodingData data) {
    return ShortTermForecastItem(
      baseDateTime: data.dec(_f$baseDateTime),
      forecastDateTime: data.dec(_f$forecastDateTime),
      category: data.dec(_f$category),
      fcstValue: data.dec(_f$fcstValue),
      nx: data.dec(_f$nx),
      ny: data.dec(_f$ny),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static ShortTermForecastItem fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<ShortTermForecastItem>(map);
  }

  static ShortTermForecastItem fromJson(String json) {
    return ensureInitialized().decodeJson<ShortTermForecastItem>(json);
  }
}

mixin ShortTermForecastItemMappable {
  String toJson() {
    return ShortTermForecastItemMapper.ensureInitialized()
        .encodeJson<ShortTermForecastItem>(this as ShortTermForecastItem);
  }

  Map<String, dynamic> toMap() {
    return ShortTermForecastItemMapper.ensureInitialized()
        .encodeMap<ShortTermForecastItem>(this as ShortTermForecastItem);
  }

  ShortTermForecastItemCopyWith<
    ShortTermForecastItem,
    ShortTermForecastItem,
    ShortTermForecastItem
  >
  get copyWith =>
      _ShortTermForecastItemCopyWithImpl<
        ShortTermForecastItem,
        ShortTermForecastItem
      >(this as ShortTermForecastItem, $identity, $identity);
  @override
  String toString() {
    return ShortTermForecastItemMapper.ensureInitialized().stringifyValue(
      this as ShortTermForecastItem,
    );
  }

  @override
  bool operator ==(Object other) {
    return ShortTermForecastItemMapper.ensureInitialized().equalsValue(
      this as ShortTermForecastItem,
      other,
    );
  }

  @override
  int get hashCode {
    return ShortTermForecastItemMapper.ensureInitialized().hashValue(
      this as ShortTermForecastItem,
    );
  }
}

extension ShortTermForecastItemValueCopy<$R, $Out>
    on ObjectCopyWith<$R, ShortTermForecastItem, $Out> {
  ShortTermForecastItemCopyWith<$R, ShortTermForecastItem, $Out>
  get $asShortTermForecastItem => $base.as(
    (v, t, t2) => _ShortTermForecastItemCopyWithImpl<$R, $Out>(v, t, t2),
  );
}

abstract class ShortTermForecastItemCopyWith<
  $R,
  $In extends ShortTermForecastItem,
  $Out
>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    DateTime? baseDateTime,
    DateTime? forecastDateTime,
    String? category,
    String? fcstValue,
    int? nx,
    int? ny,
  });
  ShortTermForecastItemCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _ShortTermForecastItemCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, ShortTermForecastItem, $Out>
    implements ShortTermForecastItemCopyWith<$R, ShortTermForecastItem, $Out> {
  _ShortTermForecastItemCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<ShortTermForecastItem> $mapper =
      ShortTermForecastItemMapper.ensureInitialized();
  @override
  $R call({
    DateTime? baseDateTime,
    DateTime? forecastDateTime,
    String? category,
    String? fcstValue,
    int? nx,
    int? ny,
  }) => $apply(
    FieldCopyWithData({
      if (baseDateTime != null) #baseDateTime: baseDateTime,
      if (forecastDateTime != null) #forecastDateTime: forecastDateTime,
      if (category != null) #category: category,
      if (fcstValue != null) #fcstValue: fcstValue,
      if (nx != null) #nx: nx,
      if (ny != null) #ny: ny,
    }),
  );
  @override
  ShortTermForecastItem $make(CopyWithData data) => ShortTermForecastItem(
    baseDateTime: data.get(#baseDateTime, or: $value.baseDateTime),
    forecastDateTime: data.get(#forecastDateTime, or: $value.forecastDateTime),
    category: data.get(#category, or: $value.category),
    fcstValue: data.get(#fcstValue, or: $value.fcstValue),
    nx: data.get(#nx, or: $value.nx),
    ny: data.get(#ny, or: $value.ny),
  );

  @override
  ShortTermForecastItemCopyWith<$R2, ShortTermForecastItem, $Out2>
  $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _ShortTermForecastItemCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

