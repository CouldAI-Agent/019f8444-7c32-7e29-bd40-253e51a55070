import 'package:flutter/material.dart';
import '../models/strategy.dart';
import '../data/strategies_data.dart';
import 'strategy_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Strategy> strategies = [];
  
  @override
  void initState() {
    super.initState();
    strategies = getStrategies();
  }

  void _toggleStrategyCompletion(int index) {
    setState(() {
      strategies[index].isCompleted = !strategies[index].isCompleted;
    });
  }

  @override
  Widget build(BuildContext context) {
    final completedCount = strategies.where((s) => s.isCompleted).length;
    final progress = strategies.isEmpty ? 0.0 : completedCount / strategies.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('30 استراتيجية لزيادة المبيعات', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Column(
        children: [
          _buildDashboard(completedCount, progress),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: strategies.length,
              itemBuilder: (context, index) {
                final strategy = strategies[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    leading: CircleAvatar(
                      backgroundColor: strategy.isCompleted 
                          ? Theme.of(context).colorScheme.secondary 
                          : Colors.grey.shade300,
                      child: Icon(
                        strategy.isCompleted ? Icons.check : Icons.lightbulb_outline,
                        color: strategy.isCompleted ? Colors.white : Colors.grey.shade700,
                      ),
                    ),
                    title: Text(
                      strategy.title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        decoration: strategy.isCompleted ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    subtitle: Text(
                      strategy.shortDescription,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => StrategyDetailScreen(
                            strategy: strategy,
                          ),
                        ),
                      );
                      if (result == true) {
                        _toggleStrategyCompletion(index);
                      }
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDashboard(int completedCount, double progress) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade300),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'معدل التنفيذ:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                '$completedCount / ${strategies.length}',
                style: TextStyle(
                  fontSize: 18, 
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 12,
              backgroundColor: Colors.grey.shade300,
              valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).colorScheme.secondary),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            progress == 1.0 
                ? 'عمل رائع! لقد طبقت جميع الاستراتيجيات.' 
                : 'استمر في تطبيق الاستراتيجيات لزيادة مبيعاتك!',
            style: TextStyle(color: Colors.grey.shade700),
          ),
        ],
      ),
    );
  }
}
