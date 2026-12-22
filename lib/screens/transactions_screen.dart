import 'package:finance_app/screens/add_transaction_screen.dart';
import 'package:material_ui/material_ui.dart';
import '../services/balance_calculator.dart';
import '../data/sample_data.dart';
import '../widgets/transaction_tile.dart';
import '../widgets/summary_card.dart';
import '../models/transaction.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  final List<Transaction> _transactions = [...sampleTransactions];

  List<Transaction> get _sortedTransactions {
        final sorted = [..._transactions];
        sorted.sort((a, b) {
          final byDate = b.date.compareTo(a.date);
          if (byDate != 0) return byDate;
          return b.id.compareTo(a.id);
        });
        return sorted;
  }

  Future<void> _openAddForm() async {
    final result = await Navigator.push<Transaction>(
      context,
      MaterialPageRoute(builder: (context) => const AddTransactionScreen()),
    );
    if (result != null && mounted) {
      setState(() => _transactions.add(result));
    }
  }

  @override
  Widget build(BuildContext context) {
    final transactions = _sortedTransactions;
    return Scaffold(
      appBar: AppBar(title: const Text('Transactions')),
      body: Column(
        children: [
          SummaryCard(
            assetsCents: totalAssets(sampleAccounts, _transactions),
            owedCents: totalOwed(sampleAccounts, _transactions),
            netWorthCents: netWorth(sampleAccounts, _transactions),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                return TransactionTile(transaction: transactions[index],
                  accountNames: accountNames,
                );
              }
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddForm,
        child: const Icon(Icons.add),
      ),
    );
  }
}