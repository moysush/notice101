import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice101/features/notices/domain/entities/localized_text.dart';
import 'package:notice101/features/notices/domain/entities/notice.dart';
import 'package:notice101/features/notices/domain/entities/notice_feed.dart';
import 'package:notice101/features/notices/domain/failures/notice_failure.dart';
import 'package:notice101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice101/features/notices/presentation/controllers/notices_controller.dart';
import 'package:notice101/features/notices/presentation/providers/notice_providers.dart';

Notice _notice(String id, {bool isRead = false}) {
  return Notice(
    id: id,
    category: NoticeCategory.general,
    title: const LocalizedText(en: 'Title', bn: 'শিরোনাম'),
    body: const LocalizedText(en: 'Body', bn: 'বিবরণ'),
    publishedAt: DateTime(2026, 12, 12),
    isRead: isRead,
  );
}

/// A repository we fully control: it can hold a save open (gate) or fail it.
class FakeNoticeRepository implements NoticeRepository {
  FakeNoticeRepository(this.notices);

  final List<Notice> notices;
  bool failSaves = false;
  int markReadCalls = 0;
  int markUnreadCalls = 0;
  Completer<void>? gate;

  @override
  Future<NoticeFeed> fetchNotices() async {
    return NoticeFeed(serverTime: DateTime(2026, 12, 12, 12), notices: notices);
  }

  @override
  Future<void> markRead(String id) async {
    markReadCalls++;
    await _save();
  }

  @override
  Future<void> markUnread(String id) async {
    markUnreadCalls++;
    await _save();
  }

  @override
  Future<void> markAllRead(List<String> ids) => _save();

  Future<void> _save() async {
    await gate?.future;
    if (failSaves) throw const NoticeFailure();
  }
}

void main() {
  late FakeNoticeRepository repository;
  late ProviderContainer container;

  setUp(() async {
    repository = FakeNoticeRepository([
      _notice('a'),
      _notice('b'),
      _notice('c', isRead: true),
    ]);
    container = ProviderContainer(
      overrides: [noticeRepositoryProvider.overrideWith((ref) => repository)],
      retry: (_, _) => null,
    );
    addTearDown(container.dispose);
    // Keep the auto-dispose provider alive during the test.
    container.listen(noticesControllerProvider, (_, _) {});
    await container.read(noticesControllerProvider.future);
  });

  NoticesController controller() =>
      container.read(noticesControllerProvider.notifier);

  bool isRead(String id) => container
      .read(noticesControllerProvider)
      .value!
      .notices
      .firstWhere((n) => n.id == id)
      .isRead;

  test('markRead updates the list before the save finishes', () async {
    repository.gate = Completer<void>();

    final save = controller().markRead('a');
    expect(isRead('a'), isTrue); // optimistic

    repository.gate!.complete();
    expect(await save, isTrue);
    expect(isRead('a'), isTrue);
  });

  test('a failed save rolls the notice back to unread', () async {
    repository.failSaves = true;

    expect(await controller().markRead('a'), isFalse);
    expect(isRead('a'), isFalse);
  });

  test('a double tap sends only one save', () async {
    repository.gate = Completer<void>();

    final first = controller().markRead('a');
    final second = controller().markRead('a');
    repository.gate!.complete();
    await Future.wait([first, second]);

    expect(repository.markReadCalls, 1);
  });

  test('markUnread updates the list at once and saves', () async {
    repository.gate = Completer<void>();

    final save = controller().markUnread('c');
    expect(isRead('c'), isFalse); // optimistic

    repository.gate!.complete();
    expect(await save, isTrue);
    expect(isRead('c'), isFalse);
    expect(repository.markUnreadCalls, 1);
  });

  test('a failed markUnread rolls the notice back to read', () async {
    repository.failSaves = true;

    expect(await controller().markUnread('c'), isFalse);
    expect(isRead('c'), isTrue);
  });

  test('failed mark all read restores only what it changed', () async {
    repository.failSaves = true;

    expect(await controller().markAllRead(), isFalse);
    expect(isRead('a'), isFalse);
    expect(isRead('b'), isFalse);
    expect(isRead('c'), isTrue); // was already read before
  });
}
