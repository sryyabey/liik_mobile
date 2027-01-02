import 'dart:convert';

import 'package:flutter/material.dart';

import '../auth.dart';
import '../config.dart';
import '../billing/plan_widgets.dart';
import '../widgets/studio_scaffold.dart';
import 'ai_activity_widgets.dart';

class AiBatchPage extends StatefulWidget {
  const AiBatchPage({super.key, required this.id});
  final String id;

  @override
  State<AiBatchPage> createState() => _AiBatchPageState();
}

class _AiBatchPageState extends State<AiBatchPage> {
  late Future<List<Map<String, dynamic>>> _changes = _load();
  final Set<String> _selected = {};
  Map<String, String> _results = {};
  bool _busy = false;

  String t(String en, String pt, String id, String ar) =>
      aiText(context, en, pt, id, ar);

  Future<List<Map<String, dynamic>>> _load() async {
    final response = await authGet(
        Uri.parse('$apiBaseUrl/api/ai-activity/batches/${widget.id}'));
    if (response.statusCode != 200) throw Exception('Cannot load batch');
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return ((data['data'] as Map)['changes'] as List)
        .map((e) => Map<String, dynamic>.from(e as Map))
        .toList();
  }

  bool _actionable(Map<String, dynamic> change) {
    final expiry = DateTime.tryParse('${change['expires_at'] ?? ''}');
    return change['status'] == 'pending' &&
        expiry != null &&
        expiry.isAfter(DateTime.now()) &&
        change['operation'] != 'theme.custom';
  }

  String _confirmationLabel(Map<String, dynamic> item) {
    final after = item['after'];
    final name = item['customer_name'] ?? (after is Map ? after['name'] : null);
    final title = aiOperation(context, '${item['operation']}');
    return name is String && name.trim().isNotEmpty ? '$title — $name' : title;
  }

  Future<void> _decide(List<Map<String, dynamic>> changes, bool approve) async {
    final chosen = changes
        .where((item) => _selected.contains(item['id']) && _actionable(item))
        .toList();
    if (chosen.isEmpty) return;
    final decision = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
              title: Text(approve
                  ? t(
                      'Approve selected changes?',
                      'Aprovar alterações selecionadas?',
                      'Setujui perubahan terpilih?',
                      'الموافقة على التغييرات المحددة؟')
                  : t(
                      'Reject selected changes?',
                      'Rejeitar alterações selecionadas?',
                      'Tolak perubahan terpilih?',
                      'رفض التغييرات المحددة؟')),
              content: SizedBox(
                  width: double.maxFinite,
                  child: SingleChildScrollView(
                      child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                        Text(t(
                            '${chosen.length} selected:',
                            '${chosen.length} selecionadas:',
                            '${chosen.length} dipilih:',
                            '${chosen.length} محددة:')),
                        const SizedBox(height: 8),
                        for (final item in chosen)
                          Text('• ${_confirmationLabel(item)}'),
                      ]))),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: Text(t('Cancel', 'Cancelar', 'Batal', 'إلغاء'))),
                FilledButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: Text(approve
                        ? t('Approve', 'Aprovar', 'Setujui', 'موافقة')
                        : t('Reject', 'Rejeitar', 'Tolak', 'رفض')))
              ],
            ));
    if (decision != true || !mounted) return;
    setState(() => _busy = true);
    try {
      final response = await authPost(
          Uri.parse(
              '$apiBaseUrl/api/ai-activity/batches/${widget.id}/${approve ? 'approve' : 'reject'}'),
          headers: {
            'Accept': 'application/json',
            'Content-Type': 'application/json'
          },
          body: jsonEncode({
            'confirmed': true,
            'changes': [
              for (final item in chosen)
                {'id': item['id'], 'review_digest': item['review_digest']}
            ]
          }));
      if (response.statusCode != 200) throw Exception('Decision failed');
      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      final results = ((decoded['data'] as Map)['results'] as List);
      if (!mounted) return;
      setState(() {
        _results = {
          for (final item in results) '${item['id']}': '${item['status']}'
        };
        _selected.clear();
        _changes = _load();
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _selected.clear();
        _changes = _load();
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(t(
              'Could not confirm the result. Refresh and review again.',
              'Não foi possível confirmar o resultado. Atualize e revise novamente.',
              'Hasil tidak dapat dipastikan. Muat ulang dan tinjau lagi.',
              'تعذر تأكيد النتيجة. حدّث وراجع مجددًا.'))));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => StudioScaffold(
        appBar: AppBar(
            title: Text(t('Review changes', 'Revisar alterações',
                'Tinjau perubahan', 'مراجعة التغييرات'))),
        body: FutureBuilder<List<Map<String, dynamic>>>(
            future: _changes,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError || !snapshot.hasData) {
                return Center(
                    child: TextButton(
                        onPressed: () => setState(() => _changes = _load()),
                        child: Text(t(
                            'Could not load. Retry',
                            'Não foi possível carregar. Tentar novamente',
                            'Gagal memuat. Coba lagi',
                            'تعذر التحميل. حاول مجددًا'))));
              }
              final changes = snapshot.data!;
              final applied =
                  _results.values.where((status) => status == 'applied').length;
              final rejected = _results.values
                  .where((status) => status == 'cancelled')
                  .length;
              final needsReview = _results.values
                  .where((status) => status == 'needs_review')
                  .length;
              final planLimit = _results.values
                  .where((status) => status == 'plan_limit')
                  .length;
              final count = changes
                  .where((item) =>
                      _selected.contains(item['id']) && _actionable(item))
                  .length;
              return ListView(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                  children: [
                    if (_results.isNotEmpty) ...[
                      AiPanel(
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                            Text(t('Results', 'Resultados', 'Hasil', 'النتائج'),
                                style: Theme.of(context).textTheme.titleMedium),
                            if (applied > 0)
                              Text(t(
                                  '$applied applied',
                                  '$applied aplicadas',
                                  '$applied diterapkan',
                                  '$applied تم تطبيقها')),
                            if (rejected > 0)
                              Text(t(
                                  '$rejected rejected',
                                  '$rejected rejeitadas',
                                  '$rejected ditolak',
                                  '$rejected تم رفضها')),
                            if (needsReview > 0)
                              Text(t(
                                  '$needsReview need another review',
                                  '$needsReview precisam de nova revisão',
                                  '$needsReview perlu ditinjau lagi',
                                  '$needsReview تحتاج إلى مراجعة')),
                            if (planLimit > 0) ...[
                              Text(t(
                                  '$planLimit could not be applied because the monthly MCP limit was reached.',
                                  '$planLimit não foram aplicadas porque o limite mensal de MCP foi atingido.',
                                  '$planLimit tidak diterapkan karena batas MCP bulanan tercapai.',
                                  'لم يتم تطبيق $planLimit بسبب بلوغ حد MCP الشهري.')),
                              TextButton(
                                  onPressed: () =>
                                      showPlanUpgrade(context, limit: true),
                                  child: Text(t('View Premium', 'Ver Premium',
                                      'Lihat Premium', 'عرض Premium'))),
                            ],
                          ])),
                      const SizedBox(height: 16),
                    ],
                    Text(
                        t(
                            'Review each change and select the ones you want to act on.',
                            'Revise cada alteração e selecione as desejadas.',
                            'Tinjau setiap perubahan dan pilih yang diinginkan.',
                            'راجع كل تغيير وحدد ما تريد اتخاذ إجراء بشأنه.'),
                        style: Theme.of(context).textTheme.bodyMedium),
                    const SizedBox(height: 16),
                    for (final item in changes) ...[
                      AiPanel(
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                            Row(children: [
                              Expanded(
                                  child: Text(
                                      aiOperation(
                                          context, '${item['operation']}'),
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(
                                              fontWeight: FontWeight.w700))),
                              AiStatusChip(status: '${item['status']}')
                            ]),
                            if (_results[item['id']] == 'needs_review')
                              Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: Text(
                                      t(
                                          'Could not apply; review again.',
                                          'Não foi possível aplicar; revise novamente.',
                                          'Tidak dapat diterapkan; tinjau lagi.',
                                          'تعذر التطبيق؛ راجع مجددًا.'),
                                      style: TextStyle(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .error))),
                            if (_results[item['id']] == 'plan_limit')
                              Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: Text(t(
                                      'Not applied: monthly MCP limit reached.',
                                      'Não aplicada: limite mensal de MCP atingido.',
                                      'Tidak diterapkan: batas MCP bulanan tercapai.',
                                      'لم يُطبق: تم بلوغ حد MCP الشهري.'))),
                            if (item['customer_name'] != null)
                              Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: Text('${item['customer_name']}')),
                            const SizedBox(height: 12),
                            AiDataPanel(
                                title: t('Before', 'Antes', 'Sebelum', 'قبل'),
                                data: item['before']),
                            const SizedBox(height: 8),
                            AiDataPanel(
                                title: t('Proposed', 'Proposto', 'Usulan',
                                    'المقترح'),
                                data: item['after']),
                            if (_actionable(item))
                              CheckboxListTile(
                                  contentPadding: EdgeInsets.zero,
                                  controlAffinity:
                                      ListTileControlAffinity.leading,
                                  title: Text(t(
                                      'Select this change',
                                      'Selecionar esta alteração',
                                      'Pilih perubahan ini',
                                      'تحديد هذا التغيير')),
                                  value: _selected.contains(item['id']),
                                  onChanged: _busy
                                      ? null
                                      : (value) => setState(() {
                                            if (value == true) {
                                              _selected.add('${item['id']}');
                                            } else {
                                              _selected.remove(item['id']);
                                            }
                                          })),
                            if (item['status'] == 'pending' &&
                                !_actionable(item))
                              Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: Text(t(
                                      'Unavailable for mobile approval. Review its status or use Studio.',
                                      'Indisponível para aprovação no celular. Verifique o estado ou use o Studio.',
                                      'Tidak tersedia untuk persetujuan seluler. Periksa status atau gunakan Studio.',
                                      'غير متاح للموافقة على الهاتف. راجع الحالة أو استخدم Studio.'))),
                          ])),
                      const SizedBox(height: 12),
                    ],
                    FilledButton(
                        onPressed: _busy || count == 0
                            ? null
                            : () => _decide(changes, true),
                        child: Text(t(
                            'Approve selected ($count)',
                            'Aprovar selecionadas ($count)',
                            'Setujui terpilih ($count)',
                            'الموافقة على المحدد ($count)'))),
                    const SizedBox(height: 8),
                    OutlinedButton(
                        onPressed: _busy || count == 0
                            ? null
                            : () => _decide(changes, false),
                        child: Text(t(
                            'Reject selected ($count)',
                            'Rejeitar selecionadas ($count)',
                            'Tolak terpilih ($count)',
                            'رفض المحدد ($count)'))),
                  ]);
            }),
      );
}
