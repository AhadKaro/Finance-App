import 'package:finance_app/services/balance_calculator.dart';
import 'package:material_ui/material_ui.dart';
import '../data/sample_data.dart';
import '../widgets/transaction_tile.dart';
import '../widgets/summary_card.dart';
import '../services/balance_calculator.dart';

class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transactions')),
      body: Column(
        children: [
          SummaryCard(
            assetsCents: totalAssets(sampleAccounts, sampleTransactions),
            owedCents: totalOwed(sampleAccounts, sampleTransactions),
            netWorthCents: netWorth(sampleAccounts, sampleTransactions),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: sampleTransactions.length,
              itemBuilder: (context, index) {
                return TransactionTile(transaction: sampleTransactions[index], 
                  accountNames: accountNames,);
              }
            ),
          ),
        ],
      ),
    );
  }
}