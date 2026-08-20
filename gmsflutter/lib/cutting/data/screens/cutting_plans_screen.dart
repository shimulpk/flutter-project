import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gmsflutter/cutting/data/provider/cutting_provider.dart';
import 'package:gmsflutter/cutting/data/screens/add_day_wise_production_screen.dart';



class CuttingPlansScreen extends ConsumerWidget {
  const CuttingPlansScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plansAsync = ref.watch(allCuttingPlansProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cutting Plans'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.invalidate(allCuttingPlansProvider),
          ),
        ],
      ),
      body: plansAsync.when(
        data: (plans) {
          if (plans.isEmpty) {
            return const Center(child: Text('No cutting plans found.'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: plans.length,
            itemBuilder: (context, index) {
              final plan = plans[index];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 6),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Style: ${plan.styleNo ?? 'N/A'}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Chip(
                            label: Text(plan.status ?? 'PENDING'),
                            backgroundColor: Colors.blue.shade50,
                          ),
                        ],
                      ),
                      Text('PO: ${plan.poNumber ?? '-'} | Buyer: ${plan.buyerName ?? '-'}'),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: ((plan.progress ?? 0) / 100).clamp(0.0, 1.0),
                        backgroundColor: Colors.grey.shade200,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Planned: ${plan.plannedPieces ?? 0}'),
                          Text('Cut: ${plan.actualCutPieces ?? 0}'),
                          Text('Remaining: ${plan.remainingPieces ?? 0}'),
                        ],
                      ),
                      const Divider(),
                      Align(
                        alignment: Alignment.centerRight,
                        child: OutlinedButton.icon(
                          onPressed: () {
                            if (plan.id != null) {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => AddDayWiseProductionScreen(
                                    cuttingPlanId: plan.id!,
                                  ),
                                ),
                              );
                            }
                          },
                          icon: const Icon(Icons.add),
                          label: const Text('Add Production'),
                        ),
                      )
                    ],
                  ),
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(
          child: Text('Error: ${err.toString()}'),
        ),
      ),
    );
  }
}