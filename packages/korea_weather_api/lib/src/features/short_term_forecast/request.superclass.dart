// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// ignore_for_file: invalid_annotation_target

part of 'request.dart';

// **************************************************************************
// SuperclassGenerator
// **************************************************************************

class $GridForecastRequest {
  const $GridForecastRequest({
    required this.serviceKey,
    required this.pageNo,
    required this.numOfRows,
    required this.dataType,
    required this.baseDateTime,
    required this.nx,
    required this.ny,
  });

  final String serviceKey;
  final int pageNo;
  final int numOfRows;
  final DataType dataType;
  final DateTime baseDateTime;
  final int nx;
  final int ny;
}

class $ForecastVersionRequest {
  const $ForecastVersionRequest({
    required this.serviceKey,
    required this.pageNo,
    required this.numOfRows,
    required this.dataType,
    required this.baseDateTime,
    required this.fileType,
  });

  final String serviceKey;
  final int pageNo;
  final int numOfRows;
  final DataType dataType;
  final DateTime baseDateTime;
  final ForecastFileType fileType;
}
