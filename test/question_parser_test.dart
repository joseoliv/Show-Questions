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

  test('preserves comments inside fenced code and removes other comments', () {
    const content = r'''
\p Exemplo // comentário fora do código
```c
// comentário do código
printf("/* texto */");
```
\i Alternativa
''';

    final question = QuestionParser.parse(content, 60).single;

    expect(question.question, contains('// comentário do código'));
    expect(question.question, contains('printf("/* texto */");'));
    expect(question.question, isNot(contains('comentário fora do código')));
  });

  test('preserves comments in a single-line fenced code block', () {
    const content = r'''
\p Exemplo ```x // comentário``` texto
\i Alternativa
''';

    final question = QuestionParser.parse(content, 60).single;

    expect(question.question, 'Exemplo ```x // comentário``` texto');
  });
}
