import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:show_questions/main.dart';

void main() {
  testWidgets('renders fenced code on separate lines with its indentation', (
    tester,
  ) async {
    const input = r'''
\p antes do código em C
```
void main() {
    printf("%d\n", 10);
}
```
depois do código em C
\i Resposta
''';
    final question = QuestionParser.parse(input, 60).single;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: MarkdownLatexText(text: question.question!)),
      ),
    );

    final before = find.text('antes do código em C');
    final after = find.text('depois do código em C');
    final code = find.byWidgetPredicate(
      (widget) =>
          widget is RichText &&
          widget.text.toPlainText() ==
              'void main() {\n    printf("%d\\n", 10);\n}',
    );

    expect(before, findsOneWidget);
    expect(code, findsOneWidget);
    expect(after, findsOneWidget);
    expect(tester.getTopLeft(before).dy, lessThan(tester.getTopLeft(code).dy));
    expect(tester.getTopLeft(code).dy, lessThan(tester.getTopLeft(after).dy));
    final codeSpan = tester.widget<RichText>(code).text;
    expect(codeSpan.toStringDeep(), contains('monospace'));
  });

  testWidgets('renders triple backticks on one line as a code block', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: MarkdownLatexText(
            text: 'Antes ```um código qualquer``` depois',
          ),
        ),
      ),
    );

    expect(find.text('Antes'), findsOneWidget);
    expect(find.text('um código qualquer'), findsOneWidget);
    expect(find.text('depois'), findsOneWidget);
  });
}
