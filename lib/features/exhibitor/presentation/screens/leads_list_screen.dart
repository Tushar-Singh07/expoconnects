import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import '../../domain/services/export_service.dart';
import '../../domain/services/csv_export_service.dart';
import '../../data/models/lead_model.dart';
import '../providers/leads_provider.dart';
import 'lead_analytics_screen.dart';

class LeadsListScreen extends ConsumerStatefulWidget {
  const LeadsListScreen({super.key});

  @override
  ConsumerState<LeadsListScreen> createState() => _LeadsListScreenState();
}

class _LeadsListScreenState extends ConsumerState<LeadsListScreen> {
  LeadStatus? _filterStatus;

  @override
  Widget build(BuildContext context) {
    final leadsAsync = ref.watch(leadsNotifierProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.background,
      appBar: AppBar(
        title: const Text('Captured Leads'),
        backgroundColor: colorScheme.surface,
        surfaceTintColor: colorScheme.surface,
        actions: [
          IconButton(
            icon: const Icon(Icons.table_view_outlined),
            tooltip: 'Export to CSV',
            onPressed: () {
              final leads = leadsAsync.value ?? [];
              if (leads.isNotEmpty) {
                CsvExportService.exportLeadsToCsv(leads, 'Company');
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('No leads to export')),
                );
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.picture_as_pdf_outlined),
            tooltip: 'Export to PDF',
            onPressed: () {
              final leads = leadsAsync.value ?? [];
              if (leads.isNotEmpty) {
                ExportService.exportLeadsToPdf(leads, 'Exhibitor Portal');
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('No leads to export')),
                );
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.analytics_outlined),
            onPressed: () => context.push('/lead-analytics'),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildFilterChip('All', _filterStatus == null, () => setState(() => _filterStatus = null)),
                  const SizedBox(width: 8),
                  _buildFilterChip('Hot', _filterStatus == LeadStatus.hot, () => setState(() => _filterStatus = LeadStatus.hot)),
                  const SizedBox(width: 8),
                  _buildFilterChip('Warm', _filterStatus == LeadStatus.warm, () => setState(() => _filterStatus = LeadStatus.warm)),
                  const SizedBox(width: 8),
                  _buildFilterChip('Cold', _filterStatus == LeadStatus.cold, () => setState(() => _filterStatus = LeadStatus.cold)),
                ],
              ),
            ),
          ),
        ),
      ),
      body: leadsAsync.when(
        data: (leads) {
          final filteredLeads = _filterStatus == null 
              ? leads 
              : leads.where((l) => l.status == _filterStatus).toList();

          return filteredLeads.isEmpty 
            ? _buildEmptyState(colorScheme)
            : ListView.separated(
                padding: const EdgeInsets.all(20),
                itemCount: filteredLeads.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final lead = filteredLeads[index];
                  return _buildLeadCard(context, ref, lead, colorScheme);
                },
              );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('Error: $e')),
      ),
    );
  }

  Widget _buildEmptyState(ColorScheme colorScheme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.people_outline_rounded, size: 80, color: colorScheme.onSurfaceVariant.withOpacity(0.5)),
          const SizedBox(height: 16),
          Text('No leads found', style: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 18)),
        ],
      ),
    );
  }

  Widget _buildLeadCard(BuildContext context, WidgetRef ref, LeadModel lead, ColorScheme colorScheme) {
    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colorScheme.outlineVariant),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: colorScheme.primary.withOpacity(0.1),
          child: Text(lead.visitor.name[0].toUpperCase(), style: TextStyle(color: colorScheme.primary, fontWeight: FontWeight.bold)),
        ),
        title: Text(lead.visitor.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(lead.visitor.email, style: TextStyle(fontSize: 12, color: colorScheme.onSurfaceVariant)),
            const SizedBox(height: 4),
            Text(DateFormat('MMM dd, hh:mm a').format(lead.capturedAt), 
              style: TextStyle(fontSize: 11, color: colorScheme.onSurfaceVariant.withOpacity(0.6))),
          ],
        ),
        trailing: _buildStatusDropdown(context, ref, lead, colorScheme),
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected, VoidCallback onSelected) {
    final colorScheme = Theme.of(context).colorScheme;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onSelected(),
      selectedColor: colorScheme.primary,
      labelStyle: TextStyle(
        color: isSelected ? colorScheme.onPrimary : colorScheme.onSurfaceVariant,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
    );
  }

  Widget _buildStatusDropdown(BuildContext context, WidgetRef ref, LeadModel lead, ColorScheme colorScheme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: _getStatusColor(lead.status).withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<LeadStatus>(
          value: lead.status,
          iconSize: 18,
          iconEnabledColor: _getStatusColor(lead.status),
          onChanged: (newStatus) {
            if (newStatus != null) {
              ref.read(leadsNotifierProvider.notifier).updateLeadStatus(lead.id, newStatus);
            }
          },
          items: LeadStatus.values.map((status) {
            return DropdownMenuItem(
              value: status,
              child: Text(
                status.name.toUpperCase(),
                style: TextStyle(
                  fontSize: 10, 
                  fontWeight: FontWeight.bold,
                  color: _getStatusColor(status),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Color _getStatusColor(LeadStatus status) {
    switch (status) {
      case LeadStatus.hot: return Colors.red;
      case LeadStatus.warm: return Colors.orange;
      case LeadStatus.cold: return Colors.blue;
      default: return Colors.grey;
    }
  }
}
