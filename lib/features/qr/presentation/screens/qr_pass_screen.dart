import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:intl/intl.dart';
import 'package:expoconnects/features/events/data/models/registration_model.dart';

class QrPassScreen extends StatelessWidget {
  final RegistrationModel registration;
  const QrPassScreen({super.key, required this.registration});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Digital Entry Pass'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark 
              ? [colorScheme.surface, colorScheme.primary.withOpacity(0.2)]
              : [colorScheme.primary, colorScheme.primary.withOpacity(0.8)],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 120),
                _buildTicketCard(context, colorScheme, isDark),
                const SizedBox(height: 40),
                Text(
                  'ENTRY GUIDELINES',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7), 
                    fontSize: 12, 
                    fontWeight: FontWeight.bold, 
                    letterSpacing: 1.5
                  ),
                ),
                const SizedBox(height: 16),
                _buildGuideline('Present this QR at the North Entrance.'),
                _buildGuideline('Carry a valid identity proof.'),
                _buildGuideline('Reach 30 minutes before opening.'),
                const SizedBox(height: 60),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTicketCard(BuildContext context, ColorScheme colorScheme, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? colorScheme.surface : Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.4 : 0.2), 
            blurRadius: 40, 
            offset: const Offset(0, 20)
          )
        ],
        border: isDark ? Border.all(color: colorScheme.outlineVariant) : null,
      ),
      child: Column(
        children: [
          // Event Header
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
            child: Column(
              children: [
                Text(
                  registration.expo.title,
                  style: TextStyle(
                    fontSize: 22, 
                    fontWeight: FontWeight.w900, 
                    color: colorScheme.onSurface,
                    letterSpacing: -0.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.location_on_rounded, size: 14, color: colorScheme.primary),
                    const SizedBox(width: 4),
                    Text(
                      registration.expo.location,
                      style: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 13, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Dotted Divider
          Row(
            children: List.generate(30, (i) => Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 2),
                color: i % 2 == 0 ? Colors.transparent : colorScheme.outlineVariant, 
                height: 1.5
              ),
            )),
          ),
          
          // QR Section
          Padding(
            padding: const EdgeInsets.all(40),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [BoxShadow(color: colorScheme.primary.withOpacity(0.1), blurRadius: 20)],
                  ),
                  child: QrImageView(
                    data: registration.qrCode,
                    version: QrVersions.auto,
                    size: 200.0,
                    eyeStyle: const QrEyeStyle(eyeShape: QrEyeShape.square, color: Color(0xFF1A237E)),
                    dataModuleStyle: const QrDataModuleStyle(dataModuleShape: QrDataModuleShape.square, color: Color(0xFF1A237E)),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'SCAN FOR ADMISSION',
                  style: TextStyle(
                    color: colorScheme.primary, 
                    fontWeight: FontWeight.w900, 
                    letterSpacing: 2, 
                    fontSize: 12
                  ),
                ),
              ],
            ),
          ),
          
          // Ticket Bottom Info
          Container(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
            decoration: BoxDecoration(
              color: isDark ? colorScheme.surfaceVariant.withOpacity(0.3) : colorScheme.primary.withOpacity(0.05),
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(32)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildMiniInfo(colorScheme, 'DATE', DateFormat('MMM dd, yyyy').format(registration.expo.startDate)),
                Container(width: 1, height: 30, color: colorScheme.outlineVariant),
                _buildMiniInfo(colorScheme, 'STATUS', registration.status.toUpperCase()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMiniInfo(ColorScheme colorScheme, String label, String value) {
    return Column(
      children: [
        Text(label, style: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 0.5)),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(color: colorScheme.onSurface, fontSize: 13, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildGuideline(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.verified_rounded, color: Colors.white54, size: 18),
          const SizedBox(width: 12),
          Text(text, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
