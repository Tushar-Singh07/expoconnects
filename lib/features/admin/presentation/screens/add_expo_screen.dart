import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:expoconnects/widgets/custom_text_field.dart';
import 'package:expoconnects/core/services/upload_service.dart';
import 'package:expoconnects/core/utils/image_picker_utils.dart';
import 'package:expoconnects/features/events/data/sources/events_remote_data_source.dart';
import 'package:expoconnects/features/events/presentation/providers/events_provider.dart';
import 'package:expoconnects/core/theme/app_theme.dart';

class AddExpoScreen extends ConsumerStatefulWidget {
  const AddExpoScreen({super.key});

  @override
  ConsumerState<AddExpoScreen> createState() => _AddExpoScreenState();
}

class _AddExpoScreenState extends ConsumerState<AddExpoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _locationController = TextEditingController();
  final _priceController = TextEditingController();
  final _termsController = TextEditingController();
  
  XFile? _bannerImage;
  final List<String> _allCategories = ['Technology', 'Business', 'Food', 'Green Energy', 'Medical', 'Manufacturing', 'Retail'];
  final List<String> _selectedCategories = [];
  
  DateTime? _startDate;
  DateTime? _endDate;
  bool _isFree = true;
  bool _isFeatured = false;
  bool _isLoading = false;
  final _capacityController = TextEditingController();

  final List<Map<String, String>> _schedule = [];
  final _timeController = TextEditingController();
  final _activityController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _locationController.dispose();
    _priceController.dispose();
    _termsController.dispose();
    _timeController.dispose();
    _activityController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final img = await ImagePickerUtils.pickImage();
    if (img != null) setState(() => _bannerImage = img);
  }

  void _addScheduleItem() {
    if (_timeController.text.isNotEmpty && _activityController.text.isNotEmpty) {
      setState(() {
        _schedule.add({
          'time': _timeController.text.trim(),
          'activity': _activityController.text.trim(),
        });
        _timeController.clear();
        _activityController.clear();
      });
    }
  }

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      if (_startDate == null || _endDate == null) {
        _showError('Please select event dates');
        return;
      }
      if (_bannerImage == null) {
        _showError('Please upload a banner image');
        return;
      }
      if (_selectedCategories.isEmpty) {
        _showError('Please select at least one category');
        return;
      }

      setState(() => _isLoading = true);

      try {
        final bannerUrl = await ref.read(uploadServiceProvider).uploadImage(_bannerImage!);

        await ref.read(eventsRemoteDataSourceProvider).createExpo({
          'title': _titleController.text.trim(),
          'description': _descController.text.trim(),
          'location': _locationController.text.trim(),
          'startDate': _startDate!.toIso8601String(),
          'endDate': _endDate!.toIso8601String(),
          'bannerUrl': bannerUrl,
          'categories': _selectedCategories,
          'isFree': _isFree,
          'price': _isFree ? 0 : double.tryParse(_priceController.text) ?? 0,
          'isFeatured': _isFeatured,
          'capacity': int.tryParse(_capacityController.text) ?? 0,
          'schedule': _schedule,
          'termsAndConditions': _termsController.text.trim(),
        });

        ref.invalidate(eventsNotifierProvider);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Expo Created Successfully!'), backgroundColor: Colors.green),
          );
          context.pop();
        }
      } catch (e) {
        _showError(e.toString());
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg), backgroundColor: Colors.red));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.background,
      appBar: AppBar(
        title: const Text('Create Professional Expo'),
        backgroundColor: colorScheme.surface,
        surfaceTintColor: colorScheme.surface,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle('BASIC INFORMATION', colorScheme),
              _buildImagePicker(colorScheme),
              const SizedBox(height: 24),
              CustomTextField(
                controller: _titleController,
                label: 'Expo Title',
                validator: (v) => v!.isEmpty ? 'Enter title' : null,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _descController,
                label: 'Description',
                maxLines: 3,
                validator: (v) => v!.isEmpty ? 'Enter description' : null,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _locationController,
                label: 'Venue Location',
                validator: (v) => v!.isEmpty ? 'Enter location' : null,
              ),
              
              const SizedBox(height: 32),
              _buildSectionTitle('DATES & PRICING', colorScheme),
              _buildDateRow(colorScheme),
              const SizedBox(height: 16),
              _buildSwitchRow(
                context,
                'Featured Event',
                'Show this expo at the top of the home screen',
                _isFeatured,
                (v) => setState(() => _isFeatured = v),
              ),
              _buildPricingToggle(colorScheme),
              if (!_isFree) ...[
                const SizedBox(height: 16),
                CustomTextField(
                  controller: _priceController,
                  label: 'Entry Fee (USD)',
                  keyboardType: TextInputType.number,
                  validator: (v) => (!_isFree && v!.isEmpty) ? 'Enter price' : null,
                ),
              ],
              const SizedBox(height: 16),
              CustomTextField(
                controller: _capacityController,
                label: 'Entry Capacity (Max Visitors)',
                hint: '0 for unlimited',
                keyboardType: TextInputType.number,
              ),

              const SizedBox(height: 32),
              _buildSectionTitle('EVENT SCHEDULE', colorScheme),
              _buildScheduleInput(colorScheme),
              _buildScheduleList(colorScheme),

              const SizedBox(height: 32),
              _buildSectionTitle('ADDITIONAL DETAILS', colorScheme),
              _buildCategoryChips(colorScheme),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _termsController,
                label: 'Terms & Conditions',
                maxLines: 2,
              ),
              
              const SizedBox(height: 48),
              ElevatedButton(
                onPressed: _isLoading ? null : _submit,
                child: _isLoading 
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                    : const Text('LAUNCH EXPO'),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, ColorScheme colorScheme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(title, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: colorScheme.onSurfaceVariant, letterSpacing: 1.2)),
    );
  }

  Widget _buildImagePicker(ColorScheme colorScheme) {
    return InkWell(
      onTap: _pickImage,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 160,
        width: double.infinity,
        decoration: BoxDecoration(
          color: colorScheme.surfaceVariant.withOpacity(0.3),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: colorScheme.outlineVariant),
        ),
        child: _bannerImage != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.file(File(_bannerImage!.path), fit: BoxFit.cover),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_a_photo_outlined, size: 32, color: colorScheme.onSurfaceVariant.withOpacity(0.5)),
                  const SizedBox(height: 8),
                  Text('Upload Event Banner', style: TextStyle(color: colorScheme.onSurfaceVariant)),
                ],
              ),
      ),
    );
  }

  Widget _buildDateRow(ColorScheme colorScheme) {
    final startStr = _startDate == null ? 'Start Date' : DateFormat('MMM dd').format(_startDate!);
    final endStr = _endDate == null ? 'End Date' : DateFormat('MMM dd, yyyy').format(_endDate!);

    return InkWell(
      onTap: _selectDateRange,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colorScheme.surfaceVariant.withOpacity(0.3),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: colorScheme.outlineVariant),
        ),
        child: Row(
          children: [
            Icon(Icons.calendar_month_outlined, color: colorScheme.primary),
            const SizedBox(width: 16),
            Text('$startStr - $endStr', style: TextStyle(fontWeight: FontWeight.w600, color: colorScheme.onSurface)),
            const Spacer(),
            Icon(Icons.edit_outlined, size: 18, color: colorScheme.onSurfaceVariant),
          ],
        ),
      ),
    );
  }

  Future<void> _selectDateRange() async {
    final theme = Theme.of(context);
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: theme.copyWith(
            colorScheme: theme.colorScheme.copyWith(
              surface: theme.colorScheme.surface,
              onSurface: theme.colorScheme.onSurface,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _startDate = picked.start;
        _endDate = picked.end;
      });
    }
  }

  Widget _buildPricingToggle(ColorScheme colorScheme) {
    return _buildSwitchRow(
      context,
      'Free Event',
      'Allow visitors to register for free',
      _isFree,
      (v) => setState(() => _isFree = v),
    );
  }

  Widget _buildSwitchRow(BuildContext context, String title, String subtitle, bool value, ValueChanged<bool> onChanged) {
    final colorScheme = Theme.of(context).colorScheme;
    return SwitchListTile.adaptive(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
      subtitle: Text(subtitle, style: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 12)),
      value: value,
      onChanged: onChanged,
      contentPadding: EdgeInsets.zero,
      activeColor: colorScheme.primary,
    );
  }

  Widget _buildScheduleInput(ColorScheme colorScheme) {
    return Row(
      children: [
        Expanded(child: CustomTextField(controller: _timeController, label: 'Time')),
        const SizedBox(width: 8),
        Expanded(flex: 2, child: CustomTextField(controller: _activityController, label: 'Activity')),
        const SizedBox(width: 8),
        IconButton.filled(
          onPressed: _addScheduleItem, 
          icon: const Icon(Icons.add),
          style: IconButton.styleFrom(backgroundColor: colorScheme.primary),
        ),
      ],
    );
  }

  Widget _buildScheduleList(ColorScheme colorScheme) {
    if (_schedule.isEmpty) return const SizedBox();
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.surfaceVariant.withOpacity(0.2),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        children: _schedule.asMap().entries.map((e) => ListTile(
          dense: true,
          leading: Text(e.value['time']!, style: TextStyle(fontWeight: FontWeight.bold, color: colorScheme.primary)),
          title: Text(e.value['activity']!, style: TextStyle(color: colorScheme.onSurface)),
          trailing: IconButton(icon: Icon(Icons.close, size: 16, color: colorScheme.onSurfaceVariant), onPressed: () => setState(() => _schedule.removeAt(e.key))),
        )).toList(),
      ),
    );
  }

  Widget _buildCategoryChips(ColorScheme colorScheme) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _allCategories.map((cat) {
        final isSelected = _selectedCategories.contains(cat);
        return FilterChip(
          label: Text(cat),
          selected: isSelected,
          onSelected: (val) {
            setState(() {
              if (val) _selectedCategories.add(cat);
              else _selectedCategories.remove(cat);
            });
          },
          selectedColor: colorScheme.primary.withOpacity(0.2),
          checkmarkColor: colorScheme.primary,
          labelStyle: TextStyle(
            color: isSelected ? colorScheme.primary : colorScheme.onSurfaceVariant,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        );
      }).toList(),
    );
  }
}
