// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// ignore_for_file: invalid_annotation_target

part of 'request.dart';

// **************************************************************************
// SuperclassGenerator
// **************************************************************************

class $StationRealtimeRequest {
  const $StationRealtimeRequest({
    required this.serviceKey,
    required this.returnType,
    required this.pageNo,
    required this.numOfRows,
    required this.stationName,
    required this.dataTerm,
    required this.ver,
  });

  final String serviceKey;
  final DataType returnType;
  final int pageNo;
  final int numOfRows;
  final String stationName;
  final AirDataTerm dataTerm;
  final String ver;
}

class $SidoRealtimeRequest {
  const $SidoRealtimeRequest({
    required this.serviceKey,
    required this.returnType,
    required this.pageNo,
    required this.numOfRows,
    required this.sidoName,
    required this.ver,
  });

  final String serviceKey;
  final DataType returnType;
  final int pageNo;
  final int numOfRows;
  final String sidoName;
  final String ver;
}

class $AirForecastRequest {
  const $AirForecastRequest({
    required this.serviceKey,
    required this.returnType,
    required this.pageNo,
    required this.numOfRows,
    this.searchDate,
    this.informCode,
  });

  final String serviceKey;
  final DataType returnType;
  final int pageNo;
  final int numOfRows;
  final DateTime? searchDate;
  final AirPollutantCode? informCode;
}
