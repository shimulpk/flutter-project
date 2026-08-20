import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gmsflutter/core/network/api_client.dart';
import 'package:gmsflutter/cutting/data/models/day_wise_cutting_production_request.dart';
import 'package:gmsflutter/cutting/data/provider/cutting_provider.dart';


class AddDayWiseProductionScreen extends ConsumerStatefulWidget {
  const AddDayWiseProductionScreen({super.key, required this.cuttingPlanId});

  final int cuttingPlanId;

  @override
  ConsumerState<AddDayWiseProductionScreen> createState() =>
      _AddDayWiseProductionScreenState();
}

class _AddDayWiseProductionScreenState
    extends ConsumerState<AddDayWiseProductionScreen> {
  final _formKey = GlobalKey<FormState>();

  final _actualCutCtrl = TextEditingController();
  final _rejectCtrl = TextEditingController(text: '0');
  final _dateCtrl = TextEditingController(
    text: DateTime.now().toIso8601String().split('T')[0],
  );

  bool _submitting = false;
  String? _error;

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _submitting = true;
      _error = null;
    });

    final request = DayWiseCuttingProductionRequest(
      cuttingPlanId: widget.cuttingPlanId,
      date: _dateCtrl.text.trim(),
      actualCutPieces: int.tryParse(_actualCutCtrl.text) ?? 0,
      rejectPieces: int.tryParse(_rejectCtrl.text) ?? 0,
    );

    try {
      await ref
          .read(cuttingRepositoryProvider)
          .saveDayWiseCuttingProduction(request);

      // Refresh providers
      ref.invalidate(allCuttingPlansProvider);
      ref.invalidate(cuttingDashboardProvider);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Production saved successfully!')),
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      setState(() => _error = apiErrorMessage(e));
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  void dispose() {
    _actualCutCtrl.dispose();
    _rejectCtrl.dispose();
    _dateCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Entry Daily Production')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (_error != null)
                Container(
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.red.shade200),
                  ),
                  child: Text(_error!, style: TextStyle(color: Colors.red.shade900)),
                ),
              TextFormField(
                controller: _dateCtrl,
                decoration: const InputDecoration(
                  labelText: 'Date (YYYY-MM-DD)',
                  prefixIcon: Icon(Icons.calendar_today),
                ),
                validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Date is required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _actualCutCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Actual Cut Pieces',
                  prefixIcon: Icon(Icons.content_cut),
                ),
                validator: (v) {
                  final val = int.tryParse(v ?? '');
                  return (val == null || val <= 0)
                      ? 'Enter valid cut pieces.'
                      : null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _rejectCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Reject Pieces',
                  prefixIcon: Icon(Icons.cancel_outlined),
                ),
                validator: (v) {
                  final val = int.tryParse(v ?? '');
                  return (val == null || val < 0)
                      ? 'Enter valid reject pieces.'
                      : null;
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _submitting ? null : _submit,
                icon: _submitting
                    ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
                    : const Icon(Icons.save),
                label: Text(_submitting ? 'Saving...' : 'Save Production'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}