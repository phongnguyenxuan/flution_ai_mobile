import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flution_ai/core/error/api_failures.dart';
import 'package:flution_ai/design_system/theme/light_theme.dart';
import 'package:flution_ai/features/voice_chat/data/models/voice_session_models.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/live_kit_access.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/session_detail.dart';
import 'package:flution_ai/features/voice_chat/domain/entities/session_message.dart';
import 'package:flution_ai/features/voice_chat/domain/repositories/voice_session_repository.dart';
import 'package:flution_ai/features/voice_chat/domain/services/room_signal.dart';
import 'package:flution_ai/features/voice_chat/domain/services/voice_room.dart';
import 'package:flution_ai/features/voice_chat/domain/services/voice_room_factory.dart';
import 'package:flution_ai/features/voice_chat/domain/usecases/check_credits_use_case.dart';
import 'package:flution_ai/features/voice_chat/domain/usecases/complete_session_use_case.dart';
import 'package:flution_ai/features/voice_chat/domain/usecases/create_session_use_case.dart';
import 'package:flution_ai/features/voice_chat/domain/usecases/generate_answer_idea_use_case.dart';
import 'package:flution_ai/features/voice_chat/domain/usecases/load_ai_context_use_case.dart';
import 'package:flution_ai/features/voice_chat/domain/usecases/load_live_kit_access_use_case.dart';
import 'package:flution_ai/features/voice_chat/domain/usecases/load_session_detail_use_case.dart';
import 'package:flution_ai/features/voice_chat/domain/usecases/load_session_messages_use_case.dart';
import 'package:flution_ai/features/voice_chat/domain/usecases/patch_transcript_use_case.dart';
import 'package:flution_ai/features/voice_chat/domain/usecases/save_ai_message_use_case.dart';
import 'package:flution_ai/features/voice_chat/domain/usecases/save_user_message_use_case.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/orb_state.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/session_connection.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/session_loader.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/transcript_recorder.dart';
import 'package:flution_ai/features/voice_chat/presentation/bloc/voice_session_cubit.dart';
import 'package:flution_ai/features/voice_chat/presentation/pages/voice_session_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeRoom implements VoiceRoom {
  final _signals = StreamController<RoomSignal>.broadcast(sync: true);
  final sent = <String>[];
  bool micDenied = false;
  bool micOn = false;

  void agent(String type, [Map<String, dynamic> payload = const {}]) =>
      _signals.add(AgentMessage(type, payload: payload));

  void emit(RoomSignal signal) => _signals.add(signal);

  @override
  Stream<RoomSignal> get signals => _signals.stream;

  @override
  Future<void> connect(LiveKitAccess access) async {}

  @override
  Future<void> setMicrophone(bool enabled) async {
    if (micDenied) throw Exception('denied');
    micOn = enabled;
  }

  @override
  Future<void> send(
    String type, [
    Map<String, dynamic> payload = const {},
  ]) async => sent.add(type);

  @override
  Future<void> dispose() async {}
}

class FakeRoomFactory implements VoiceRoomFactory {
  final VoiceRoom room;

  FakeRoomFactory(this.room);

  @override
  VoiceRoom create() => room;
}

VoiceSessionCubit buildCubit(
  VoiceSessionRepository repository,
  VoiceRoom room,
) => VoiceSessionCubit(
  SessionLoader(
    CreateSessionUseCase(repository),
    LoadSessionDetailUseCase(repository),
    LoadSessionMessagesUseCase(repository),
    LoadLiveKitAccessUseCase(repository),
  ),
  SessionConnection(FakeRoomFactory(room)),
  TranscriptRecorder(
    SaveUserMessageUseCase(repository),
    SaveAiMessageUseCase(repository),
    PatchTranscriptUseCase(repository),
  ),
  LoadAiContextUseCase(repository),
  CheckCreditsUseCase(repository),
  CompleteSessionUseCase(repository),
  GenerateAnswerIdeaUseCase(repository),
);

class FakeRepository implements VoiceSessionRepository {
  SessionDetail info = const SessionDetail(
    turnLimit: 2,
    wrapUpTurns: 1,
    turnsUsed: 0,
  );
  final saved = <String>[];
  bool completed = false;
  Completer<void>? holdUserSave;

  @override
  Future<Either<ApiFailure, String>> createSession({int? topicId}) async =>
      right('abc');

  @override
  Future<Either<ApiFailure, SessionDetail>> detail(String id) =>
  // Trễ như mạng thật để màn hình kịp lắng nghe
  Future.delayed(const Duration(milliseconds: 100), () => right(info));

  @override
  Future<Either<ApiFailure, List<SessionMessage>>> messages(String id) async =>
      right(const []);

  @override
  Future<Either<ApiFailure, Map<String, dynamic>>> aiContext(String id) async =>
      right({});

  @override
  Future<Either<ApiFailure, LiveKitAccess>> liveKitAccess(String id) async =>
      right(const LiveKitAccess(url: 'wss://x', token: 't'));

  @override
  Future<Either<ApiFailure, String?>> saveUserMessage(
    String id,
    String text,
  ) async {
    await holdUserSave?.future;
    saved.add('user:$text');
    return right('${saved.length}');
  }

  @override
  Future<Either<ApiFailure, String>> saveAiMessage(
    String id,
    String text,
  ) async {
    saved.add('ai:$text');
    return right('${saved.length}');
  }

  @override
  Future<Either<ApiFailure, Unit>> patchTranscript(
    String id,
    String messageId,
    String text,
  ) async => right(unit);

  @override
  Future<Either<ApiFailure, bool>> creditsDepleted() async => right(false);

  @override
  Future<Either<ApiFailure, Unit>> complete(String id) async {
    completed = true;
    return right(unit);
  }

  @override
  Stream<String> answerIdea(String id, String messageId) =>
      Stream.value('**Say** why');
}

void main() {
  const mic = Key('voice_session_mic');
  late FakeRoom room;
  late FakeRepository repository;
  late bool closed;

  setUp(() {
    room = FakeRoom();
    repository = FakeRepository();
    closed = false;
  });

  /// Màn có animation lặp vô hạn nên không dùng được `pumpAndSettle`
  Future<void> wait(WidgetTester tester, [int millis = 500]) async {
    for (var i = 0; i < millis ~/ 100; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<VoiceSessionCubit> open(WidgetTester tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final cubit = buildCubit(repository, room);
    unawaited(cubit.connect());
    await tester.pumpWidget(
      MaterialApp(
        theme: AppLightTheme.theme,
        home: BlocProvider.value(
          value: cubit,
          child: VoiceSessionPage(onCompleted: () => closed = true),
        ),
      ),
    );
    await wait(tester);
    return cubit;
  }

  /// Huỷ các timer còn chạy trước khi test kết thúc
  Future<void> close(WidgetTester tester, VoiceSessionCubit cubit) async {
    await tester.pumpWidget(const SizedBox());
    unawaited(cubit.close());
    await tester.pump();
  }

  void reply(String text) {
    room
      ..agent('response.chunk', {'text': text})
      ..agent('tts.transcript.delta', {'text': text})
      ..agent('response.text_done', {'full_text': text})
      ..agent('response.done', {'full_text': text});
  }

  Future<void> join(WidgetTester tester) async {
    room.emit(const AgentJoined());
    await wait(tester);
    room.agent('context.ready');
    reply('Hello');
    await wait(tester);
  }

  Future<void> speak(WidgetTester tester, String said) async {
    final press = await tester.press(find.byKey(mic));
    await wait(tester, 200);
    await press.up();
    await tester.pump();
    room.agent('transcript.final', {'text': said});
    await tester.pump();
  }

  testWidgets('một lượt: gửi lệnh đúng thứ tự, lưu câu người học trước', (
    tester,
  ) async {
    final cubit = await open(tester);
    expect(find.text('Connecting...'), findsOneWidget);
    await join(tester);
    expect(room.sent, ['context.setup']);
    expect(find.text('Hold to speak'), findsOneWidget);

    repository.holdUserSave = Completer();
    await speak(tester, 'Hi');
    expect(room.sent.skip(1), ['start.speaking', 'stop.speaking.and.reply']);
    expect(room.micOn, isFalse);

    // AI trả lời xong khi câu người học còn đang lưu
    reply('Nice');
    await tester.pump();
    repository.holdUserSave!.complete();
    await wait(tester);

    expect(repository.saved, ['ai:Hello', 'user:Hi', 'ai:Nice']);
    expect(cubit.state.messages.map((m) => m.text), ['Hello', 'Hi', 'Nice']);
    expect(cubit.state.turnCap?.turnsRemaining, 1);
    expect(find.text('Last turn'), findsOneWidget);
    expect(cubit.state.canEnd, isTrue);

    await close(tester, cubit);
  });

  testWidgets('kéo ra xa rồi thả thì huỷ, không gửi', (tester) async {
    final cubit = await open(tester);
    await join(tester);

    final press = await tester.press(find.byKey(mic));
    await tester.pump();
    await press.moveBy(const Offset(0, 200));
    await tester.pump();
    expect(find.text('Release to cancel'), findsOneWidget);
    await press.up();
    await wait(tester);

    expect(room.sent, isNot(contains('stop.speaking.and.reply')));
    expect(room.micOn, isFalse);

    await close(tester, cubit);
  });

  testWidgets('không nghe thấy gì thì báo và không lưu', (tester) async {
    final cubit = await open(tester);
    await join(tester);

    final press = await tester.press(find.byKey(mic));
    await tester.pump();
    await press.up();
    await tester.pump();
    room.agent('transcript.final', {'text': '', 'no_speech': true});
    await wait(tester);

    expect(find.text("I didn't catch that. Try again."), findsOneWidget);
    expect(repository.saved, ['ai:Hello']);
    await wait(tester, 2000);
    expect(find.text('Hold to speak'), findsOneWidget);

    await close(tester, cubit);
  });

  testWidgets('hết lượt thì mời xem nhận xét rồi kết thúc', (tester) async {
    final cubit = await open(tester);
    await join(tester);
    for (final said in ['One', 'Two']) {
      await speak(tester, said);
      reply('Ok');
      await wait(tester);
    }

    await tester.tap(find.widgetWithText(FilledButton, 'Get my feedback'));
    await wait(tester);
    await tester.tap(find.byKey(const Key('voice_session_confirm')));
    await wait(tester);

    expect(repository.completed, isTrue);
    expect(closed, isTrue);
    await close(tester, cubit);
  });

  testWidgets('bị từ chối micro thì hiện hướng dẫn, thử lại được', (
    tester,
  ) async {
    room.micDenied = true;
    final cubit = await open(tester);
    await join(tester);
    expect(find.text('Microphone access required'), findsOneWidget);

    room.micDenied = false;
    await tester.tap(find.text('Try again'));
    await wait(tester);
    expect(find.text('Microphone access required'), findsNothing);

    await close(tester, cubit);
  });

  testWidgets('agent không vào phòng thì cho thử lại', (tester) async {
    final cubit = await open(tester);
    await wait(tester, 11000);

    expect(find.text('AI agent is not available. Please retry.'), findsOne);
    expect(find.text('Retry'), findsOneWidget);

    await close(tester, cubit);
  });

  testWidgets('cuộc đã kết thúc thì đóng màn hình', (tester) async {
    repository.info = const SessionDetail(ended: true);
    final cubit = await open(tester);

    expect(closed, isTrue);
    expect(cubit.state.orb, OrbState.idle);
    await close(tester, cubit);
  });

  test('đọc response', () {
    final messages = messagesFromResponse({
      'result': {
        'data': [
          {'id': 2, 'content': 'b', 'role': 1},
          {'id': 1, 'content': 'a', 'role': 0},
        ],
      },
    });
    expect(messages.map((m) => (m.text, m.fromAi)), [
      ('a', true),
      ('b', false),
    ]);
    expect(ideaChunk('data: {"type":"chunk","content":"x"}'), 'x');
    expect(ideaChunk('data: {"type":"done"}'), isNull);
    expect(ideaChunk(': ping'), isNull);
  });
}
