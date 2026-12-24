// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// ignore_for_file: invalid_annotation_target

part of 'request.dart';

// **************************************************************************
// SuperclassGenerator
// **************************************************************************

class $NearbyStationRequest {
  const $NearbyStationRequest({
    required this.serviceKey,
    required this.returnType,
    required this.pageNo,
    required this.numOfRows,
    required this.tmX,
    required this.tmY,
    required this.ver,
  });

  final String serviceKey;
  final DataType returnType;
  final int pageNo;
  final int numOfRows;
  final double tmX;
  final double tmY;
  final String ver;
}

class $StationListRequest {
  const $StationListRequest({
    required this.serviceKey,
    required this.returnType,
    required this.pageNo,
    required this.numOfRows,
    this.addr,
    this.stationName,
  });

  final String serviceKey;
  final DataType returnType;
  final int pageNo;
  final int numOfRows;
  final String? addr;
  final String? stationName;
}

class $TmCoordinateRequest {
  const $TmCoordinateRequest({
    required this.serviceKey,
    required this.returnType,
    required this.pageNo,
    required this.numOfRows,
    required this.umdName,
  });

  final String serviceKey;
  final DataType returnType;
  final int pageNo;
  final int numOfRows;
  final String umdName;
}
