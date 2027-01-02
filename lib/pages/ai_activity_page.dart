import 'dart:convert';

import 'package:flutter/material.dart';

import '../auth.dart';
import '../config.dart';
import '../billing/plan_widgets.dart';
import '../widgets/studio_scaffold.dart';
import 'ai_activity_widgets.dart';
import 'ai_batch_page.dart';
import 'ai_connections_page.dart';

class AiActivityPage extends StatefulWidget {
  const AiActivityPage({super.key, this.initialChangeId, this.initialBatchId});
  final String? initialChangeId;
  final String? initialBatchId;

  @override
  State<AiActivityPage> createState() => _AiActivityPageState();
}

class _AiActivityPageState extends State<AiActivityPage> {
  late Future<Map<String, dynamic>> _activity = _load();

  @override
  void initState() {
    super.initState();
    final id = widget.initialChangeId;
    final batch = widget.initialBatchId;
    if (id != null || batch != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (mounted) {
          await Navigator.of(context).push(MaterialPageRoute<void>(
              builder: (_) => batch != null
                  ? AiBatchPage(id: batch)
                  : _ChangeDetailPage(id: id!)));
          if (mounted) setState(() => _activity = _load());
        }
      });
    }
  }

  Future<Map<String, dynamic>> _load() async {
    final response = await authGet(Uri.parse('$apiBaseUrl/api/ai-activity'));
    if (response.statusCode != 200) throw Exception('Could not load activity');
    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    return decoded['data'] is Map<String, dynamic>
        ? decoded['data'] as Map<String, dynamic>
        : decoded;
  }

  String _text(String en, String pt, String id, String ar) {
    switch (Localizations.localeOf(context).languageCode) {
      case 'pt':
        return pt;
      case 'id':
        return id;
      case 'ar':
        return ar;
      default:
        return en;
    }
  }

  @override
  Widget build(BuildContext context) {
    final title = _text('AI activity', 'Atividade de IA', 'Aktivitas AI',
        'نشاط الذكاء الاصطناعي');
    return StudioScaffold(
      appBar: AppBar(title: Text(title)),
      body: FutureBuilder<Map<String, dynamic>>(
        future: _activity,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
                child: TextButton(
              onPressed: () => setState(() => _activity = _load()),
              child: Text(_text(
                  'Could not load. Retry',
                  'Não foi possível carregar. Tentar novamente',
                  'Gagal memuat. Coba lagi',
                  'تعذر التحميل. حاول مجددًا')),
            ));
          }
          final data = snapshot.data!;
          final changes = (data['changes'] as List? ?? []);
          final seenBatches = <String>{};
          final visibleChanges = changes.where((item) {
            final batch = item['mcp_batch_id'];
            return batch == null || seenBatches.add(batch.toString());
          }).toList();
          return RefreshIndicator(
            onRefresh: () async {
              setState(() => _activity = _load());
              await _activity;
            },
            child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                children: [
                  Text(_text('Changes', 'Alterações', 'Perubahan', 'التغييرات'),
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  Text(
                      _text(
                          'Review each change before approving or rejecting it.',
                          'Revise cada alteração antes de aprová-la ou rejeitá-la.',
                          'Tinjau setiap perubahan sebelum menyetujui atau menolaknya.',
                          'راجع كل تغيير قبل الموافقة عليه أو رفضه.'),
                      style: TextStyle(
                          color:
                              Theme.of(context).colorScheme.onSurfaceVariant)),
                  const SizedBox(height: 20),
                  if (data['mcp_plan'] is Map) ...[
                    AiPlanPanel(
                        plan: data['mcp_plan'] as Map,
                        onReturn: () {
                          if (mounted) setState(() => _activity = _load());
                        }),
                    const SizedBox(height: 16),
                  ],
                  if (changes.isEmpty)
                    AiPanel(
                        child: Text(_text('No changes yet', 'Nenhuma alteração',
                            'Belum ada perubahan', 'لا توجد تغييرات'))),
                  for (final item in visibleChanges)
                    Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: AiPanel(
                            padding: EdgeInsets.zero,
                            child: ListTile(
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                leading: CircleAvatar(
                                    backgroundColor: Theme.of(context)
                                        .colorScheme
                                        .primaryContainer,
                                    child: Icon(aiIcon('${item['operation']}'),
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onPrimaryContainer)),
                                title: Text(
                                    item['mcp_batch_id'] != null
                                        ? _text(
                                            'Grouped changes',
                                            'Alterações agrupadas',
                                            'Perubahan berkelompok',
                                            'تغييرات مجمعة')
                                        : aiOperation(
                                            context, '${item['operation']}'),
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w700)),
                                subtitle: Padding(
                                    padding: const EdgeInsets.only(top: 7),
                                    child: Align(
                                        alignment:
                                            AlignmentDirectional.centerStart,
                                        child: AiStatusChip(status: '${item['status']}'))),
                                trailing: const Icon(Icons.chevron_right_rounded),
                                onTap: () async {
                                  await Navigator.of(context).push(
                                      MaterialPageRoute<void>(
                                          builder: (_) =>
                                              item['mcp_batch_id'] != null
                                                  ? AiBatchPage(
                                                      id: item['mcp_batch_id']
                                                          .toString())
                                                  : _ChangeDetailPage(
                                                      id: item['id']
                                                          .toString())));
                                  if (mounted) {
                                    setState(() => _activity = _load());
                                  }
                                }))),
                  const SizedBox(height: 22),
                  AiPanel(
                      padding: EdgeInsets.zero,
                      child: ListTile(
                        leading: const Icon(Icons.hub_outlined),
                        title: Text(_text(
                            'Manage AI connections',
                            'Gerenciar conexões de IA',
                            'Kelola koneksi AI',
                            'إدارة اتصالات الذكاء الاصطناعي')),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                                builder: (_) => const AiConnectionsPage())),
                      )),
                ]),
          );
        },
      ),
    );
  }
}

class _ChangeDetailPage extends StatefulWidget {
  const _ChangeDetailPage({required this.id});
  final String id;

  @override
  State<_ChangeDetailPage> createState() => _ChangeDetailPageState();
}

class _ChangeDetailPageState extends State<_ChangeDetailPage> {
  late Future<Map<String, dynamic>> _change = _load();
  bool _approving = false;

  Future<Map<String, dynamic>> _load() async {
    final response =
        await authGet(Uri.parse('$apiBaseUrl/api/ai-activity/${widget.id}'));
    if (response.statusCode != 200) throw Exception('Could not load change');
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    return body['data'] as Map<String, dynamic>;
  }

  String _label(String en, String pt, String id, String ar) {
    switch (Localizations.localeOf(context).languageCode) {
      case 'pt':
        return pt;
      case 'id':
        return id;
      case 'ar':
        return ar;
      default:
        return en;
    }
  }

  @override
  Widget build(BuildContext context) => StudioScaffold(
        appBar: AppBar(
            title: Text(_label('Change details', 'Detalhes da alteração',
                'Detail perubahan', 'تفاصيل التغيير'))),
        body: FutureBuilder<Map<String, dynamic>>(
          future: _change,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError || !snapshot.hasData) {
              return Center(
                  child: Text(_label(
                      'Could not load change.',
                      'Não foi possível carregar.',
                      'Gagal memuat perubahan.',
                      'تعذر تحميل التغيير.')));
            }
            final change = snapshot.data!;
            final expiry =
                DateTime.tryParse('${change['expires_at'] ?? ''}')?.toLocal();
            final actionable = change['status'] == 'pending' &&
                expiry != null &&
                expiry.isAfter(DateTime.now());
            return ListView(padding: const EdgeInsets.all(16), children: [
              AiPanel(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    Row(children: [
                      CircleAvatar(
                          backgroundColor:
                              Theme.of(context).colorScheme.primaryContainer,
                          child: Icon(aiIcon('${change['operation']}'),
                              color: Theme.of(context)
                                  .colorScheme
                                  .onPrimaryContainer)),
                      const SizedBox(width: 12),
                      Expanded(
                          child: Text(
                              aiOperation(context, '${change['operation']}'),
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(fontWeight: FontWeight.w700)))
                    ]),
                    const SizedBox(height: 12),
                    AiStatusChip(status: '${change['status']}'),
                    if (expiry != null)
                      Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Text(
                              '${_label('Expires', 'Expira', 'Kedaluwarsa', 'ينتهي')}: '
                              '${MaterialLocalizations.of(context).formatShortDate(expiry)} '
                              '${MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay.fromDateTime(expiry))}',
                              style: TextStyle(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurfaceVariant))),
                    if (change['status'] == 'pending' && !actionable)
                      Text(expiry == null
                          ? _label(
                              'Expiration time unavailable.',
                              'Horário de expiração indisponível.',
                              'Waktu kedaluwarsa tidak tersedia.',
                              'وقت انتهاء الصلاحية غير متاح.')
                          : _label(
                              'This proposal has expired.',
                              'Esta proposta expirou.',
                              'Usulan ini telah kedaluwarsa.',
                              'انتهت صلاحية هذا الاقتراح.')),
                    if (change['customer_name'] != null)
                      Text('${change['customer_name']}',
                          style: Theme.of(context).textTheme.titleMedium),
                  ])),
              const SizedBox(height: 16),
              AiDataPanel(
                  title: _label('Before', 'Antes', 'Sebelum', 'قبل'),
                  data: change['before']),
              const SizedBox(height: 16),
              AiDataPanel(
                  title: _label('Proposed', 'Proposto', 'Usulan', 'المقترح'),
                  data: change['after']),
              const SizedBox(height: 16),
              if (actionable) ...[
                if (change['operation'] != 'theme.custom')
                  FilledButton(
                      onPressed:
                          _approving ? null : () => _decide(change, true),
                      child: Text(
                          _label('Approve', 'Aprovar', 'Setujui', 'موافقة'))),
                const SizedBox(height: 8),
                OutlinedButton(
                    onPressed: _approving ? null : () => _decide(change, false),
                    child: Text(_label('Reject', 'Rejeitar', 'Tolak', 'رفض'))),
              ],
              if (change['operation'] == 'theme.custom')
                Text(_label(
                    'Review this design in Liik Studio.',
                    'Revise este design no Liik Studio.',
                    'Tinjau desain ini di Liik Studio.',
                    'راجع التصميم في Liik Studio.')),
            ]);
          },
        ),
      );

  Future<void> _decide(Map<String, dynamic> change, bool approve) async {
    final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
              title: Text(approve
                  ? _label('Approve change?', 'Aprovar alteração?',
                      'Setujui perubahan?', 'الموافقة على التغيير؟')
                  : _label('Reject change?', 'Rejeitar alteração?',
                      'Tolak perubahan?', 'رفض التغيير؟')),
              content: Text(approve
                  ? _label(
                      'Apply the change you reviewed?',
                      'Aplicar a alteração revisada?',
                      'Terapkan perubahan yang ditinjau?',
                      'تطبيق التغيير الذي راجعته؟')
                  : _label(
                      'Reject the change you reviewed?',
                      'Rejeitar a alteração revisada?',
                      'Tolak perubahan yang ditinjau?',
                      'رفض التغيير الذي راجعته؟')),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child:
                        Text(_label('Cancel', 'Cancelar', 'Batal', 'إلغاء'))),
                FilledButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: Text(approve
                        ? _label('Approve', 'Aprovar', 'Setujui', 'موافقة')
                        : _label('Reject', 'Rejeitar', 'Tolak', 'رفض')))
              ],
            ));
    if (confirmed != true || !mounted) return;
    setState(() => _approving = true);
    try {
      final action = approve ? 'approve' : 'reject';
      final response = await authPost(
          Uri.parse('$apiBaseUrl/api/ai-activity/${widget.id}/$action'),
          headers: {
            'Accept': 'application/json',
            'Content-Type': 'application/json'
          },
          body: jsonEncode(
              {'confirmed': true, 'review_digest': change['review_digest']}));
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      if (response.statusCode == 422 && data['code'] == 'mcp_plan_limit') {
        if (mounted) await showPlanUpgrade(context, limit: true);
        return;
      }
      if (response.statusCode != 200 ||
          (data['data'] as Map?)?['status'] !=
              (approve ? 'applied' : 'cancelled')) {
        throw StateError('Decision was not applied');
      }
      if (!mounted) return;
      setState(() => _change = _load());
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(approve
              ? _label('Change applied.', 'Alteração aplicada.',
                  'Perubahan diterapkan.', 'تم تطبيق التغيير.')
              : _label('Change rejected.', 'Alteração rejeitada.',
                  'Perubahan ditolak.', 'تم رفض التغيير.'))));
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(_label(
                'The change could not be processed. Refresh and review it again.',
                'Não foi possível processar a alteração. Atualize e revise novamente.',
                'Perubahan tidak dapat diproses. Muat ulang dan tinjau lagi.',
                'تعذرت معالجة التغيير. حدّث الصفحة وراجعه مجددًا.'))));
      }
    } finally {
      if (mounted) setState(() => _approving = false);
    }
  }
}
