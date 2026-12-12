/// The only error the UI ever sees. Raw network errors stay in the data
/// layer, so screens can show friendly messages instead.
class NoticeFailure implements Exception {
  const NoticeFailure([this.cause]);

  final Object? cause;

  @override
  String toString() => 'NoticeFailure($cause)';
}
