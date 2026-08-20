import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:expoconnects/features/staff/data/sources/staff_remote_data_source.dart';
import '../providers/attendance_provider.dart';

class VerifyEntryScreen extends ConsumerStatefulWidget {
  const VerifyEntryScreen({super.key});

  @override
  ConsumerState<VerifyEntryScreen> createState() => _VerifyEntryScreenState();
}

class _VerifyEntryScreenState extends ConsumerState<VerifyEntryScreen> {
  bool _isProcessing = false;

  void _onDetect(BarcodeCapture capture) async {
    if (_isProcessing) return;

    final List<Barcode> barcodes = capture.barcodes;
    if (barcodes.isNotEmpty) {
      setState(() => _isProcessing = true);
      final code = barcodes.first.rawValue ?? "";
      
      try {
        final result = await ref.read(attendanceNotifierProvider.notifier).verifyAndLog(code);
        if (mounted && result != null) {
          _showResultDialog(context, true, "Access Granted", "Welcome, ${result.visitorName}");
        }
      } catch (e) {
        if (mounted) {
          _showResultDialog(context, false, "Access Denied", e.toString().replaceAll("Exception: ", ""));
        }
      }
    }
  }

  void _showResultDialog(BuildContext context, bool success, String title, String message) {
    final color = success ? const Color(0xFF4CAF50) : const Color(0xFFE53935);
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(28),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(success ? Icons.check_circle_rounded : Icons.error_rounded, color: color, size: 48),
              ),
              const SizedBox(height: 24),
              Text(
                title,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    setState(() => _isProcessing = false);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: color,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 0,
                  ),
                  child: const Text('CONTINUE', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Entry Verification'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded, color: Colors.white),
            onPressed: () => _showManualSearch(context),
            tooltip: 'Manual Search',
          ),
        ],
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          MobileScanner(onDetect: _onDetect),
          _buildOverlay(),
          if (_isProcessing)
            Container(
              color: Colors.black.withOpacity(0.3),
              child: const Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            ),
        ],
      ),
    );
  }

  void _showManualSearch(BuildContext context) {
    final searchController = TextEditingController();
    
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.8,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 24),
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Enter Visitor Email or Name...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                filled: true,
              ),
              onSubmitted: (_) => (context as Element).markNeedsBuild(), // Simple way to trigger refresh in this context
            ),
            const SizedBox(height: 20),
            Expanded(
              child: FutureBuilder(
                future: searchController.text.length > 2 
                    ? ref.read(staffRemoteDataSourceProvider).searchRegistration(searchController.text)
                    : Future.value([]),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final results = snapshot.data as List? ?? [];
                  if (results.isEmpty) return const Center(child: Text('No matching tickets found'));

                  return ListView.builder(
                    itemCount: results.length,
                    itemBuilder: (context, index) {
                      final reg = results[index];
                      return ListTile(
                        title: Text(reg['visitor']['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text("${reg['expo']['title']} • ${reg['status']}"),
                        trailing: ElevatedButton(
                          onPressed: reg['status'] == 'attended' ? null : () {
                            Navigator.pop(context);
                            _onDetect(BarcodeCapture(barcodes: [Barcode(rawValue: reg['qrCode'])]));
                          },
                          child: const Text('VERIFY'),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOverlay() {
    return Stack(
      children: [
        // Darkened background
        Container(color: Colors.black.withOpacity(0.5)),
        
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Frame
              Container(
                height: 280,
                width: 280,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white, width: 3),
                  borderRadius: BorderRadius.circular(40),
                ),
              ),
              const SizedBox(height: 40),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.qr_code_scanner_rounded, color: Colors.white, size: 20),
                    SizedBox(width: 12),
                    Text(
                      'Ready to Scan Entry Pass',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 14, letterSpacing: 0.5),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
