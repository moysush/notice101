import 'package:dio/dio.dart';
import 'package:notice101/features/notices/data/notice_dto.dart';

/// Talks HTTP (through Dio). Knows nothing about local storage.
class NoticeRemoteSource {
  const NoticeRemoteSource(this._dio);

  final Dio _dio;

  Future<NoticeFeedDto> fetchNotices() async {
    final response = await _dio.get<Map<String, dynamic>>('/notices');
    return NoticeFeedDto.fromJson(response.data!);
  }

  Future<void> markRead(String id) async {
    await _dio.post<Map<String, dynamic>>('/notices/$id/read');
  }

  Future<void> markAllRead() async {
    await _dio.post<Map<String, dynamic>>('/notices/read-all');
  }
}
