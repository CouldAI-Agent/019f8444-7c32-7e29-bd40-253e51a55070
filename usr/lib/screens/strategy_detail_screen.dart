import 'package:flutter/material.dart';
import '../models/strategy.dart';

class StrategyDetailScreen extends StatefulWidget {
  final Strategy strategy;

  const StrategyDetailScreen({super.key, required this.strategy});

  @override
  State<StrategyDetailScreen> createState() => _StrategyDetailScreenState();
}

class _StrategyDetailScreenState extends State<StrategyDetailScreen> {
  late bool _isCompleted;

  @override
  void initState() {
    super.initState();
    _isCompleted = widget.strategy.isCompleted;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل الاستراتيجية'),
        actions: [
          IconButton(
            icon: Icon(_isCompleted ? Icons.check_circle : Icons.check_circle_outline),
            color: _isCompleted ? Theme.of(context).colorScheme.secondary : null,
            tooltip: 'تحديد كمنجزة',
            onPressed: () {
              setState(() {
                _isCompleted = !_isCompleted;
              });
              // We'll pass true back if the status changed to trigger a rebuild in HomeScreen
              // We do this via PopScope or returning value on manual pop, 
              // for simplicity we update it immediately, but the clean way is passing state back.
              widget.strategy.isCompleted = _isCompleted;
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '${widget.strategy.id}',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    widget.strategy.title,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.blue.shade700),
                      const SizedBox(width: 8),
                      Text(
                        'نبذة مختصرة',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade900,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.strategy.shortDescription,
                    style: const TextStyle(fontSize: 16, height: 1.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'الشرح التفصيلي:',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              widget.strategy.detailedExplanation,
              style: const TextStyle(
                fontSize: 16,
                height: 1.8,
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              'خطوات التطبيق:',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...widget.strategy.actionSteps.map((step) => Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.play_arrow, size: 20, color: Theme.of(context).colorScheme.secondary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      step,
                      style: const TextStyle(fontSize: 16, height: 1.5),
                    ),
                  ),
                ],
              ),
            )),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    _isCompleted = !_isCompleted;
                    widget.strategy.isCompleted = _isCompleted;
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isCompleted 
                      ? Colors.grey.shade300 
                      : Theme.of(context).colorScheme.primary,
                  foregroundColor: _isCompleted ? Colors.black87 : Colors.white,
                ),
                icon: Icon(_isCompleted ? Icons.undo : Icons.check),
                label: Text(
                  _isCompleted ? 'تراجع عن الانتهاء' : 'لقد قمت بتطبيق هذه الاستراتيجية',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
