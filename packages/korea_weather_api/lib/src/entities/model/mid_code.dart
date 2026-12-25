import 'package:equatable/equatable.dart';

/// Type-safe KMA station code union for 중기전망조회 (`getMidFcst`).
///
/// Use [MidStation] enum values for official stations, or
/// [MidStationCode.query] for a custom raw `stnId`.
sealed class MidStationCode {
  /// Official or raw KMA station code (`stnId`).
  String get code;

  /// Wraps a raw KMA station code (`stnId`) for direct querying.
  const factory MidStationCode.query(String code) = _QueryMidStationCode;
}

final class _QueryMidStationCode extends Equatable implements MidStationCode {
  const _QueryMidStationCode(this.code);

  @override
  final String code;

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [code];
}

/// Official KMA station IDs (`stnId`) for 중기전망조회 (`getMidFcst`).
enum MidStation implements MidStationCode {
  /// 전국 (`108`).
  nationwide('108', '전국'),

  /// 강원도 (`105`).
  gangwon('105', '강원도'),

  /// 서울·인천·경기도 (`109`).
  seoulIncheonGyeonggi('109', '서울·인천·경기도'),

  /// 충청북도 (`131`).
  chungbuk('131', '충청북도'),

  /// 대전·세종·충청남도 (`133`).
  daejeonSejongChungnam('133', '대전·세종·충청남도'),

  /// 대구·경상북도 (`143`).
  daeguGyeongbuk('143', '대구·경상북도'),

  /// 전북자치도 (`146`).
  jeonbuk('146', '전북자치도'),

  /// 광주·전라남도 (`156`).
  gwangjuJeonnam('156', '광주·전라남도'),

  /// 부산·울산·경상남도 (`159`).
  busanUlsanGyeongnam('159', '부산·울산·경상남도'),

  /// 제주도 (`184`).
  jeju('184', '제주도');

  const MidStation(this.code, this.label);

  /// Official KMA station code (`stnId`).
  @override
  final String code;

  /// Korean display name of the forecast station.
  final String label;

  /// Maps a raw `stnId` string to [MidStation], or `null` if unrecognized.
  static MidStation? fromCode(String? raw) {
    final normalized = raw?.trim();
    if (normalized == null || normalized.isEmpty) return null;
    for (final value in values) {
      if (value.code == normalized) return value;
    }
    return null;
  }
}

/// Type-safe KMA land forecast region code union for 중기육상예보조회 (`getMidLandFcst`).
///
/// Use [MidLandRegion] enum values for official land regions, or
/// [MidLandCode.query] for a custom raw `regId`.
sealed class MidLandCode {
  /// Official or raw KMA land region code (`regId`).
  String get code;

  /// Wraps a raw KMA land region code (`regId`) for direct querying.
  const factory MidLandCode.query(String code) = _QueryMidLandCode;
}

final class _QueryMidLandCode extends Equatable implements MidLandCode {
  const _QueryMidLandCode(this.code);

  @override
  final String code;

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [code];
}

/// Official KMA land forecast region codes (`regId`) for 중기육상예보조회 (`getMidLandFcst`).
enum MidLandRegion implements MidLandCode {
  /// 서울·인천·경기도 (`11B00000`).
  seoulIncheonGyeonggi('11B00000', '서울·인천·경기도'),

  /// 강원도영서 (`11D10000`).
  gangwonYeongseo('11D10000', '강원도영서'),

  /// 강원도영동 (`11D20000`).
  gangwonYeongdong('11D20000', '강원도영동'),

  /// 충청북도 (`11C10000`).
  chungbuk('11C10000', '충청북도'),

  /// 대전·세종·충청남도 (`11C20000`).
  daejeonSejongChungnam('11C20000', '대전·세종·충청남도'),

  /// 전북자치도 (`11F10000`).
  jeonbuk('11F10000', '전북자치도'),

  /// 광주·전라남도 (`11F20000`).
  gwangjuJeonnam('11F20000', '광주·전라남도'),

  /// 대구·경상북도 (`11H10000`).
  daeguGyeongbuk('11H10000', '대구·경상북도'),

  /// 부산·울산·경상남도 (`11H20000`).
  busanUlsanGyeongnam('11H20000', '부산·울산·경상남도'),

  /// 제주도 (`11G00000`).
  jeju('11G00000', '제주도');

  const MidLandRegion(this.code, this.label);

  /// Official KMA land region code (`regId`).
  @override
  final String code;

  /// Korean display name of the land forecast region.
  final String label;

  /// Maps a raw `regId` string to [MidLandRegion], or `null` if unrecognized.
  static MidLandRegion? fromCode(String? raw) {
    final normalized = raw?.trim();
    if (normalized == null || normalized.isEmpty) return null;
    for (final value in values) {
      if (value.code == normalized) return value;
    }
    return null;
  }
}

/// Type-safe KMA temperature forecast region code union for 중기기온조회 (`getMidTa`).
///
/// Use [MidTemperatureRegion] for major cities, or
/// [MidTemperatureCode.query] for any other KMA city `regId`.
sealed class MidTemperatureCode {
  /// Official or raw KMA temperature region code (`regId`).
  String get code;

  /// Wraps a raw KMA temperature region code (`regId`) for direct querying.
  const factory MidTemperatureCode.query(String code) =
      _QueryMidTemperatureCode;
}

final class _QueryMidTemperatureCode extends Equatable
    implements MidTemperatureCode {
  const _QueryMidTemperatureCode(this.code);

  @override
  final String code;

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [code];
}

/// Major KMA temperature forecast region codes (`regId`) for 중기기온조회 (`getMidTa`).
///
/// Covers major metropolitan cities and provincial capitals. For smaller cities
/// not listed here, pass `MidTemperatureCode.query('...')`.
enum MidTemperatureRegion implements MidTemperatureCode {
  /// 서울 (`11B10101`).
  seoul('11B10101', '서울'),

  /// 인천 (`11B20201`).
  incheon('11B20201', '인천'),

  /// 수원 (`11B20601`).
  suwon('11B20601', '수원'),

  /// 춘천 (`11D10301`).
  chuncheon('11D10301', '춘천'),

  /// 원주 (`11D10401`).
  wonju('11D10401', '원주'),

  /// 강릉 (`11D20501`).
  gangneung('11D20501', '강릉'),

  /// 청주 (`11C10301`).
  cheongju('11C10301', '청주'),

  /// 대전 (`11C20401`).
  daejeon('11C20401', '대전'),

  /// 세종 (`11C20404`).
  sejong('11C20404', '세종'),

  /// 홍성 (`11C20104`).
  hongseong('11C20104', '홍성'),

  /// 전주 (`11F10201`).
  jeonju('11F10201', '전주'),

  /// 여수 (`11F20401`).
  yeosu('11F20401', '여수'),

  /// 광주 (`11F20501`).
  gwangju('11F20501', '광주'),

  /// 목포 (`21F20801`).
  mokpo('21F20801', '목포'),

  /// 포항 (`11H10201`).
  pohang('11H10201', '포항'),

  /// 안동 (`11H10501`).
  andong('11H10501', '안동'),

  /// 대구 (`11H10701`).
  daegu('11H10701', '대구'),

  /// 울산 (`11H20101`).
  ulsan('11H20101', '울산'),

  /// 부산 (`11H20201`).
  busan('11H20201', '부산'),

  /// 창원 (`11H20301`).
  changwon('11H20301', '창원'),

  /// 제주 (`11G00201`).
  jeju('11G00201', '제주'),

  /// 서귀포 (`11G00401`).
  seogwipo('11G00401', '서귀포');

  const MidTemperatureRegion(this.code, this.label);

  /// Official KMA temperature region code (`regId`).
  @override
  final String code;

  /// Korean display name of the city.
  final String label;

  /// Maps a raw `regId` string to [MidTemperatureRegion], or `null` if unrecognized.
  static MidTemperatureRegion? fromCode(String? raw) {
    final normalized = raw?.trim();
    if (normalized == null || normalized.isEmpty) return null;
    for (final value in values) {
      if (value.code == normalized) return value;
    }
    return null;
  }
}

/// Type-safe KMA sea forecast region code union for 중기해상예보조회 (`getMidSeaFcst`).
///
/// Use [MidSeaRegion] enum values for official sea regions, or
/// [MidSeaCode.query] for a custom raw `regId`.
sealed class MidSeaCode {
  /// Official or raw KMA sea region code (`regId`).
  String get code;

  /// Wraps a raw KMA sea region code (`regId`) for direct querying.
  const factory MidSeaCode.query(String code) = _QueryMidSeaCode;
}

final class _QueryMidSeaCode extends Equatable implements MidSeaCode {
  const _QueryMidSeaCode(this.code);

  @override
  final String code;

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => [code];
}

/// Official KMA sea forecast region codes (`regId`) for 중기해상예보조회 (`getMidSeaFcst`).
enum MidSeaRegion implements MidSeaCode {
  /// 서해북부 (`12A10000`).
  westSeaNorth('12A10000', '서해북부'),

  /// 서해중부 (`12A20000`).
  westSeaCentral('12A20000', '서해중부'),

  /// 서해남부 (`12A30000`).
  westSeaSouth('12A30000', '서해남부'),

  /// 남해서부 (`12B10000`).
  southSeaWest('12B10000', '남해서부'),

  /// 제주도해상 (`12B10500`).
  jejuSea('12B10500', '제주도해상'),

  /// 남해동부 (`12B20000`).
  southSeaEast('12B20000', '남해동부'),

  /// 동해남부 (`12C10000`).
  eastSeaSouth('12C10000', '동해남부'),

  /// 동해중부 (`12C20000`).
  eastSeaCentral('12C20000', '동해중부'),

  /// 동해북부 (`12C30000`).
  eastSeaNorth('12C30000', '동해북부');

  const MidSeaRegion(this.code, this.label);

  /// Official KMA sea region code (`regId`).
  @override
  final String code;

  /// Korean display name of the sea forecast region.
  final String label;

  /// Maps a raw `regId` string to [MidSeaRegion], or `null` if unrecognized.
  static MidSeaRegion? fromCode(String? raw) {
    final normalized = raw?.trim();
    if (normalized == null || normalized.isEmpty) return null;
    for (final value in values) {
      if (value.code == normalized) return value;
    }
    return null;
  }
}
