import 'package:material_ui/material_ui.dart';
import '../models/money.dart';

class SummaryCard extends StatelessWidget {
  final int assetsCents;
  final int owedCents;
  final int netWorthCents;
  
  const SummaryCard({
    super.key,
    required this.assetsCents,
    required this.owedCents,
    required this.netWorthCents,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Net worth', style: textTheme.labelLarge),
            const SizedBox(height: 4),
            Text(
              Money(netWorthCents).format(),
              style: textTheme.headlineLarge,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _Stat(label: 'I have', cents: assetsCents)),
                Expanded(child: _Stat(label: 'I owe', cents: owedCents)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final int cents;

  const _Stat({required this.label, required this.cents});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: textTheme.labelMedium),
        Text(Money(cents).format(), style: textTheme.titleMedium),
      ],
    );
  }
}