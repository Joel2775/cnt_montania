import 'package:flutter_test/flutter_test.dart';

import 'package:cnt_aplicacion/app/app.dart';
import 'package:cnt_aplicacion/core/supabase/supabase_client.dart';

void main() {
  testWidgets('Muestra selección de rol', (WidgetTester tester) async {
    await tester.pumpWidget(const CntApp(supabase: AppSupabaseClient(null)));

    expect(find.text('Entrar como andinista'), findsOneWidget);
    expect(find.text('Entrar como rescatista'), findsOneWidget);
  });

  testWidgets('Salir del rol de andinista vuelve al inicio', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CntApp(supabase: AppSupabaseClient(null)));
    final climberEntry = find.text('Entrar como andinista');
    await tester.ensureVisible(climberEntry);
    await tester.tap(climberEntry);
    await tester.pumpAndSettle();

    expect(find.text('REAL'), findsNWidgets(2));
    expect(find.text('Acelerómetro (con gravedad)'), findsOneWidget);

    await tester.tap(find.text('Salir'));
    await tester.pumpAndSettle();

    expect(find.text('Entrar como andinista'), findsOneWidget);
  });
}
