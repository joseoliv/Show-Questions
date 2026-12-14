import 'package:flutter_test/flutter_test.dart';

import 'package:show_questions/main.dart';

void main() {
  test('removes single-line comments from questions and options', () {
    const content = r'''
\p Pergunta // comentário no cabeçalho
continuação
\i Alternativa // comentário na alternativa
''';

    final questions = QuestionParser.parse(content, 60);

    expect(questions, hasLength(1));
    expect(questions.single.question, 'Pergunta\ncontinuação');
    expect(questions.single.optionList!.single.option, 'Alternativa');
  });
}
