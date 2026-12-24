import 'package:test/test.dart';

import 'package:korea_data_core/korea_data_core.dart';

void main() {
  group('ResponseEnvelope', () {
    test('parses normal JSON list response', () {
      const jsonBody = '''
      {
        "response": {
          "header": {"resultCode": "00", "resultMsg": "NORMAL_SERVICE"},
          "body": {
            "dataType": "JSON",
            "items": {
              "item": [
                {"category": "T1H", "obsrValue": "12.1", "nx": 60, "ny": 127},
                {"category": "REH", "obsrValue": "80", "nx": 60, "ny": 127}
              ]
            },
            "pageNo": 1,
            "numOfRows": 10,
            "totalCount": 2
          }
        }
      }
      ''';

      final result = ResponseEnvelope.parseOrThrow<Map<String, dynamic>>(
        body: jsonBody,
        requestedType: DataType.json,
        fromJson: (m) => m,
      );

      expect(result.header.resultCode, '00');
      expect(result.pagination.totalCount, 2);
      expect(result.pagination.hasMore, isFalse);
      expect(result.dataType, DataType.json);
      expect(result.items, hasLength(2));
      expect(result.items.first['category'], 'T1H');
    });

    test('parses XML multi-item response via xml2json Parker', () {
      const xmlBody = '''
      <?xml version="1.0" encoding="UTF-8"?>
      <response>
        <header>
          <resultCode>00</resultCode>
          <resultMsg>NORMAL_SERVICE</resultMsg>
        </header>
        <body>
          <dataType>XML</dataType>
          <items>
            <item>
              <category>TMP</category>
              <fcstValue>12</fcstValue>
              <nx>60</nx>
              <ny>127</ny>
            </item>
            <item>
              <category>SKY</category>
              <fcstValue>3</fcstValue>
              <nx>60</nx>
              <ny>127</ny>
            </item>
          </items>
          <pageNo>1</pageNo>
          <numOfRows>10</numOfRows>
          <totalCount>25</totalCount>
        </body>
      </response>
      ''';

      final result = ResponseEnvelope.parseOrThrow<Map<String, dynamic>>(
        body: xmlBody,
        requestedType: DataType.xml,
        fromJson: (m) => m,
      );

      expect(result.dataType, DataType.xml);
      expect(result.pagination.pageNo, 1);
      expect(result.pagination.totalCount, 25);
      expect(result.pagination.hasMore, isTrue);
      expect(result.items, hasLength(2));
      expect(result.items.last['category'], 'SKY');
    });

    test(
      'normalizes single XML <item> (Map in Parker) into a 1-element List',
      () {
        const singleXml = '''
      <?xml version="1.0" encoding="UTF-8"?>
      <response>
        <header>
          <resultCode>00</resultCode>
          <resultMsg>NORMAL_SERVICE</resultMsg>
        </header>
        <body>
          <dataType>XML</dataType>
          <items>
            <item>
              <filetype>ODAM</filetype>
              <version>20261224050000</version>
            </item>
          </items>
          <pageNo>1</pageNo>
          <numOfRows>1</numOfRows>
          <totalCount>1</totalCount>
        </body>
      </response>
      ''';

        final result = ResponseEnvelope.parseOrThrow<Map<String, dynamic>>(
          body: singleXml,
          requestedType: DataType.xml,
          fromJson: (m) => m,
        );

        expect(result.items, hasLength(1));
        expect(result.items.first['filetype'], 'ODAM');
      },
    );

    test(
      'throws DataPortalException.api with DataPortalApiErrorCode.noData for 03',
      () {
        const noDataJson = '''
      {
        "response": {
          "header": {"resultCode": "03", "resultMsg": "NO_DATA"}
        }
      }
      ''';

        expect(
          () => ResponseEnvelope.parseOrThrow<Map<String, dynamic>>(
            body: noDataJson,
            requestedType: DataType.json,
            fromJson: (m) => m,
          ),
          throwsA(
            isA<DataPortalException>()
                .having((e) => e.type, 'type', DataPortalErrorType.api)
                .having(
                  (e) => e.apiErrorCode,
                  'apiErrorCode',
                  DataPortalApiErrorCode.noData,
                ),
          ),
        );
      },
    );

    test('parses gateway XML error even when JSON was requested', () {
      const gatewayXmlError = '''
      <OpenAPI_ServiceResponse>
        <cmmMsgHeader>
          <errMsg>SERVICE ERROR</errMsg>
          <returnAuthMsg>SERVICE_KEY_IS_NOT_REGISTERED_ERROR</returnAuthMsg>
          <returnReasonCode>30</returnReasonCode>
        </cmmMsgHeader>
      </OpenAPI_ServiceResponse>
      ''';

      expect(
        () => ResponseEnvelope.parseOrThrow<Map<String, dynamic>>(
          body: gatewayXmlError,
          requestedType: DataType.json,
          fromJson: (m) => m,
        ),
        throwsA(
          isA<DataPortalException>()
              .having((e) => e.type, 'type', DataPortalErrorType.api)
              .having(
                (e) => e.apiErrorCode,
                'apiErrorCode',
                DataPortalApiErrorCode.serviceKeyIsNotRegistered,
              ),
        ),
      );
    });
  });
}
