import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import 'billing_service.dart';
import 'premium_page.dart';

Future<bool> requirePlanFeature(BuildContext context,
    {String? quota, String? date, int? period, bool theme = false}) async {
  final billing = BillingService.instance;
  final PlanStatus? status;
  if (date != null) {
    status = await billing.statusForDate(date);
  } else {
    await billing.refresh();
    status = billing.status;
  }
  if (!context.mounted) return false;
  if (status == null) {
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).premiumError)));
    return false;
  }
  final allowed = (quota == null || !status.reached(quota)) &&
      (period == null || status.allowsPeriod(period)) &&
      (!theme || status.premiumThemes);
  if (allowed) return true;
  await showPlanUpgrade(context, limit: quota != null);
  return false;
}

Future<void> showPlanUpgrade(BuildContext context, {bool limit = false}) async {
  if (!context.mounted) return;
  final loc = AppLocalizations.of(context);
  final upgrade = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
              title: Text(loc.premiumTitle),
              content:
                  Text(limit ? loc.premiumLimitReached : loc.premiumLocked),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: Text(
                        MaterialLocalizations.of(context).closeButtonLabel)),
                FilledButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: Text(loc.premiumUpgrade))
              ]));
  if (upgrade == true && context.mounted) await openPremium(context);
}

class PlanQuotaBanner extends StatefulWidget {
  const PlanQuotaBanner({super.key, required this.quota, this.date});
  final String quota;
  final String? date;
  @override
  State<PlanQuotaBanner> createState() => _PlanQuotaBannerState();
}

class _PlanQuotaBannerState extends State<PlanQuotaBanner> {
  PlanStatus? dated;
  int version = 0;
  @override
  void initState() {
    super.initState();
    BillingService.instance.addListener(_changed);
    _load();
  }

  @override
  void didUpdateWidget(PlanQuotaBanner oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.date != widget.date) _load();
  }

  void _changed() {
    if (!mounted) return;
    if (BillingService.instance.status == null) {
      version++;
      dated = null;
    }
    setState(() {});
    if (widget.date != null && BillingService.instance.status != null) _load();
  }

  Future<void> _load() async {
    final current = ++version;
    if (widget.date != null) {
      final result = await BillingService.instance.statusForDate(widget.date!);
      if (mounted && current == version) setState(() => dated = result);
    } else {
      await BillingService.instance.refresh();
    }
  }

  @override
  void dispose() {
    BillingService.instance.removeListener(_changed);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final billing = BillingService.instance;
    // A dated response must not survive an account switch or failed entitlement refresh.
    final status = billing.status == null
        ? null
        : widget.date == null
            ? billing.status
            : dated;
    final loc = AppLocalizations.of(context);
    final key = widget.quota;
    return Card(
        child: Padding(
            padding: const EdgeInsets.all(12),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(status == null
                  ? loc.premiumStatusUnknown
                  : loc.premiumQuota(
                      '${status.usage[key] ?? 0}',
                      status.rights[key] == null
                          ? loc.premiumUnlimited
                          : '${status.rights[key]}',
                      key == 'customers'
                          ? loc.premiumCustomers
                          : loc.premiumAppointments)),
              if (key == 'daily_appointments' && status != null)
                Text(
                    loc.premiumQuotaDate(
                        status.date, '${status.data['timezone'] ?? ''}'),
                    style: Theme.of(context).textTheme.bodySmall),
              if (status?.premium != true)
                TextButton(
                    onPressed: () => openPremium(context),
                    child: Text(loc.premiumUpgrade)),
            ])));
  }
}
