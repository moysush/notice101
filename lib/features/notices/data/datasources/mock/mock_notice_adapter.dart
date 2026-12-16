import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:notice101/core/debug/debug_flags.dart';
import 'package:notice101/core/network/internet_checker.dart';

/// A fake server plugged into Dio. Dio sends its requests here instead of
/// to the network, so the rest of the app uses Dio exactly as with a real API.
///
/// | Call                        | Returns                          |
/// |-----------------------------|----------------------------------|
/// | GET  /notices               | { server_time, notices: [...] }  |
/// | GET  /notices?filter=unread | same shape, unread only          |
/// | POST /notices/{id}/read     | { id, is_read: true }            |
/// | POST /notices/{id}/unread   | { id, is_read: false }           |
/// | POST /notices/read-all      | { updated: `count` }              |
///
/// Read flags live in memory here, so after a successful save the next GET
/// returns the new state (until the app restarts).
class MockNoticeAdapter implements HttpClientAdapter {
  MockNoticeAdapter(this._flags, this._internet);

  /// The brief asks for 5 seconds so the skeleton is easy to see.
  /// Change this one value to make loading faster.
  static const loadDelay = Duration(seconds: 5);
  static const saveDelay = Duration(milliseconds: 600);
  static const _seedAsset = 'assets/mock/notices.json';
  static final _setReadPath = RegExp(r'^/notices/([^/]+)/(read|unread)$');

  final DebugFlags _flags;
  final InternetChecker _internet;

  String? _serverTime;
  List<Map<String, dynamic>>? _notices;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final notices = await _loadNotices();
    final method = options.method.toUpperCase();
    final path = options.uri.path;

    if (method == 'GET' && path == '/notices') {
      return _getNotices(options, notices);
    }
    if (method == 'POST' && path == '/notices/read-all') {
      return _markAllRead(options, notices);
    }
    final readMatch = _setReadPath.firstMatch(path);
    if (method == 'POST' && readMatch != null) {
      return _setRead(
        options,
        notices,
        readMatch.group(1)!,
        isRead: readMatch.group(2) == 'read',
      );
    }
    return _json(404, {'message': 'Not found'});
  }

  Future<ResponseBody> _getNotices(
    RequestOptions options,
    List<Map<String, dynamic>> notices,
  ) async {
    await Future<void>.delayed(loadDelay);
    await _failIfOffline(options);
    if (_flags.consumeFailNextLoad()) {
      return _json(503, {'message': 'Service unavailable'});
    }

    final unreadOnly = options.uri.queryParameters['filter'] == 'unread';
    final result = [
      for (final notice in notices)
        if (!unreadOnly || notice['is_read'] != true) notice,
    ];

    return _json(200, {
      'server_time': _serverTime,
      // Empty state: comment out the next line and uncomment the one after it
      // (or turn on "Return no notices" in the debug sheet).
      'notices': _flags.forceEmpty ? <Object>[] : result,
      // 'notices': <Object>[],
    });
  }

  Future<ResponseBody> _setRead(
    RequestOptions options,
    List<Map<String, dynamic>> notices,
    String id, {
    required bool isRead,
  }) async {
    await Future<void>.delayed(saveDelay);
    await _failIfOffline(options);
    if (_flags.consumeFailNextSave()) {
      return _json(500, {'message': 'Could not save'});
    }

    final notice = notices.where((n) => n['id'] == id).firstOrNull;
    if (notice == null) return _json(404, {'message': 'Notice not found'});

    notice['is_read'] = isRead;
    return _json(200, {'id': id, 'is_read': isRead});
  }

  Future<ResponseBody> _markAllRead(
    RequestOptions options,
    List<Map<String, dynamic>> notices,
  ) async {
    await Future<void>.delayed(saveDelay);
    await _failIfOffline(options);
    if (_flags.consumeFailNextSave()) {
      return _json(500, {'message': 'Could not save'});
    }

    var updated = 0;
    for (final notice in notices) {
      if (notice['is_read'] != true) {
        notice['is_read'] = true;
        updated++;
      }
    }
    return _json(200, {'updated': updated});
  }

  Future<void> _failIfOffline(RequestOptions options) async {
    if (!await _internet.hasConnection()) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'No internet connection',
      );
    }
  }

  /// Reads the JSON file once and keeps an editable copy in memory.
  Future<List<Map<String, dynamic>>> _loadNotices() async {
    final cached = _notices;
    if (cached != null) return cached;

    final raw = await rootBundle.loadString(_seedAsset);
    final json = jsonDecode(raw) as Map<String, dynamic>;
    _serverTime = json['server_time'] as String;
    final notices = [
      for (final item in json['notices'] as List<dynamic>)
        Map<String, dynamic>.of(item as Map<String, dynamic>),
    ];
    _notices = notices;
    return notices;
  }

  static ResponseBody _json(int statusCode, Object body) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
