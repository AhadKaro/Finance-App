import 'package:material_ui/material_ui.dart';
import '../data/sample_data.dart';
import '../widgets/transaction_tile.dart';

class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transactions')),
      body: ListView.builder(
        itemCount: sampleTransactions.length,
        itemBuilder: (context, index) {
          return TransactionTile(transaction: sampleTransactions[index], 
            accountNames: accountNames,);
        },
      ),
    );
  }
}