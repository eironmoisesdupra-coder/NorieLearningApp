import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:norie_learning/features/study/domain/offline_notes.dart';

const _quote = 'Plants  absorb sunlight.';
const _notes = '$_quote Plants release oxygen. Rain falls in April.';
const _question = 'What do plants emit?';

http.Response _reply(Object selection) => http.Response(
    jsonEncode({
      'message': {'content': jsonEncode(selection)},
    }),
    200);

Future<String?> _ask(http.Client client) => answerFromNotes(
      notes: _notes,
      question: _question,
      useDeviceModel: true,
      client: client,
    );

void main() {
  test('preserves exact wording and matches whole words without case', () {
    expect(findNotePassage(notes: _notes, question: 'What do PLANTS absorb?'),
        _quote);
    for (final question in [
      'What?',
      'What is rainwater?',
      'Plants?',
      _question
    ]) {
      expect(findNotePassage(notes: _notes, question: question), isNull);
    }
  });

  test('default, local hit, oversize and unrelated queries never send',
      () async {
    var calls = 0;
    final client = MockClient((_) async {
      calls++;
      return _reply({'source_index': 0});
    });
    expect(
        await answerFromNotes(
            notes: _notes, question: _question, client: client),
        isNull);
    expect(
        await answerFromNotes(
            notes: _notes,
            question: 'What do plants absorb?',
            useDeviceModel: true,
            client: client),
        _quote);
    for (final (notes, question) in [
      (_notes, 'Gravity?'),
      (_notes * 500, _question),
      (_notes, _question * 100)
    ]) {
      expect(
          await answerFromNotes(
              notes: notes,
              question: question,
              useDeviceModel: true,
              client: client),
          isNull);
    }
    expect(calls, 0);
  });

  test('only sends relevant candidates to loopback and ignores generated prose',
      () async {
    final client = MockClient((request) async {
      expect(request.url.toString(), 'http://127.0.0.1:11434/api/chat');
      expect(request.followRedirects, isFalse);
      final payload = jsonDecode(request.body);
      final data = jsonDecode(payload['messages'][1]['content']);
      final passages = data['passages'] as List;
      expect(passages.map((p) => p['text']),
          unorderedEquals([_quote, 'Plants release oxygen.']));
      final selected =
          passages.firstWhere((p) => p['text'] == 'Plants release oxygen.');
      return _reply({'source_index': selected['index'], 'answer': 'Invented'});
    });
    expect(await _ask(client), 'Plants release oxygen.');
  });

  test('abstains on malformed, oversized, redirected or unsupported answers',
      () async {
    for (final reply in [
      _reply({'answer': 'Invented'}),
      for (final value in [-1, 2, '0']) _reply({'source_index': value}),
      http.Response('bad JSON', 200),
      http.Response(' ' * 17000 + _reply({'source_index': 0}).body, 200),
      http.Response('', 302, headers: {'location': 'https://example.org'}),
    ]) {
      expect(await _ask(MockClient((_) async => reply)), isNull);
    }
    expect(
        await _ask(
            MockClient((_) async => throw http.ClientException('offline'))),
        isNull);
  });

  testWidgets('deadline includes waiting for response bytes', (tester) async {
    final stream = StreamController<List<int>>();
    final result = _ask(MockClient.streaming(
        (_, __) async => http.StreamedResponse(stream.stream, 200)));
    await tester.pump();
    await tester.pump(const Duration(seconds: 16));
    expect(await result, isNull);
    await stream.close();
  });
}
