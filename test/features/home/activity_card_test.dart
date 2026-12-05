import 'package:flution_ai/design_system/theme/light_theme.dart';
import 'package:flution_ai/features/home/domain/entities/home_entities.dart';
import 'package:flution_ai/features/home/presentation/widgets/activity_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('chạm vào ô thì xem được ngày đó, chạm lại thì ẩn', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppLightTheme.theme,
        home: Scaffold(
          body: ActivityCard(
            activity: ActivityHeatmap(
              // Đủ 24 tuần như API trả về
              days: [
                for (var i = 0; i < 168; i++)
                  (
                    date: DateTime(2026, 1, 4 + i),
                    count: i == 0 ? 2 : 0,
                    breakdown: i == 0 ? {'mock_test': 2} : <String, int>{},
                  ),
              ],
              activeDaysTotal: 1,
              hasActivity: true,
            ),
          ),
        ),
      ),
    );

    // Ô đầu tiên nằm ngay dưới hàng nhãn tháng
    final cell =
        tester.getTopLeft(find.byKey(const Key('activity_grid'))) +
        const Offset(5, 23);
    final detail = find.textContaining('2 sessions · Mock test ×2');

    await tester.tapAt(cell);
    await tester.pump();
    expect(detail, findsOneWidget);

    await tester.tapAt(cell);
    await tester.pump();
    expect(detail, findsNothing);
  });
}
