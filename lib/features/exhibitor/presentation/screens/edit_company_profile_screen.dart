import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../widgets/custom_text_field.dart';
import '../../../../core/services/upload_service.dart';
import '../../../../core/utils/image_picker_utils.dart';
import '../../data/sources/exhibitor_remote_data_source.dart';
import '../../data/models/company_model.dart';
import '../providers/leads_provider.dart';

class EditCompanyProfileScreen extends ConsumerStatefulWidget {
  final CompanyModel company;
  const EditCompanyProfileScreen({super.key, required this.company});

  @override
  ConsumerState<EditCompanyProfileScreen> createState() => _EditCompanyProfileScreenState();
}

class _EditCompanyProfileScreenState extends ConsumerState<EditCompanyProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _descController;
  late TextEditingController _stallController;
  late TextEditingController _websiteController;
  late TextEditingController _emailController;
  
  String? _logoUrl;
  XFile? _pickedImage;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.company.name);
    _descController = TextEditingController(text: widget.company.description);
    _stallController = TextEditingController(text: widget.company.stallNumber);
    _websiteController = TextEditingController(text: widget.company.website);
    _emailController = TextEditingController(text: widget.company.contactEmail);
    _logoUrl = widget.company.logoUrl;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _stallController.dispose();
    _websiteController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final image = await ImagePickerUtils.pickImage();
    if (image != null) {
      setState(() => _pickedImage = image);
    }
  }

  Future<void> _save() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      try {
        String? finalLogoUrl = _logoUrl;

        // Upload image if a new one was picked
        if (_pickedImage != null) {
          finalLogoUrl = await ref.read(uploadServiceProvider).uploadImage(_pickedImage!);
        }

        await ref.read(exhibitorRemoteDataSourceProvider).updateCompanyProfile({
          'name': _nameController.text.trim(),
          'description': _descController.text.trim(),
          'stallNumber': _stallController.text.trim(),
          'website': _websiteController.text.trim(),
          'contactEmail': _emailController.text.trim(),
          'logoUrl': finalLogoUrl,
        });

        // Refresh company profile in providers
        ref.invalidate(companyNotifierProvider);
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Profile Updated Successfully!'), backgroundColor: Colors.green),
          );
          context.pop();
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
        }
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Company Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              InkWell(
                onTap: _pickImage,
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.indigo,
                      backgroundImage: _pickedImage != null 
                        ? (kIsWeb ? NetworkImage(_pickedImage!.path) : FileImage(File(_pickedImage!.path)) as ImageProvider)
                        : (_logoUrl != null && _logoUrl!.isNotEmpty ? NetworkImage(_logoUrl!) : null),
                      child: (_pickedImage == null && (_logoUrl == null || _logoUrl!.isEmpty))
                        ? const Icon(Icons.business, size: 50, color: Colors.white)
                        : null,
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                        child: const Icon(Icons.camera_alt, size: 20, color: Colors.indigo),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              CustomTextField(
                controller: _nameController,
                label: 'Company Name',
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 20),
              CustomTextField(
                controller: _descController,
                label: 'Description',
                hint: 'What does your company do?',
              ),
              const SizedBox(height: 20),
              CustomTextField(
                controller: _stallController,
                label: 'Stall Number',
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 20),
              CustomTextField(
                controller: _websiteController,
                label: 'Website',
                hint: 'https://...',
              ),
              const SizedBox(height: 20),
              CustomTextField(
                controller: _emailController,
                label: 'Contact Email',
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: _isLoading ? null : _save,
                child: _isLoading 
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('SAVE CHANGES'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
