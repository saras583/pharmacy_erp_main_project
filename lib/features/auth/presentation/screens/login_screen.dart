import 'package:flutter/material.dart';
import 'package:pharmacy_erp/features/dashboard/data/datasourses/dashboard_local_datasource.dart';
import 'package:pharmacy_erp/features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'package:pharmacy_erp/features/dashboard/domain/usecases/get_dashboard_data.dart';
import 'package:pharmacy_erp/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:pharmacy_erp/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  static const Color _primaryTeal = Color(0xFF087F8C);
  static const Color _darkTeal = Color(0xFF055A64);
  static const Color _inkColor = Color(0xFF172B3A);
  static const Color _mutedInk = Color(0xFF5E6E7D);
  static const Color _borderColor = Color(0xFFDDE4EC);
  static const Color _liveGreen = Color(0xFF12B76A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 32,
                  maxWidth: 420,
                ),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildHeader(),
                      const SizedBox(height: 118),
                      _buildLoginCard(context),
                      const Spacer(),
                      const SizedBox(height: 30),
                      _buildFooter(),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [_primaryTeal, _darkTeal],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(9),
                boxShadow: [
                  BoxShadow(
                    color: _primaryTeal.withValues(alpha: 0.24),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: const Icon(
                Icons.local_pharmacy,
                color: Colors.white,
                size: 18,
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'MedCore ERP',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3,
                      color: _inkColor,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Apollo Medico · Mobile',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: _mutedInk,
                    ),
                  ),
                ],
              ),
            ),
            _buildLiveSyncBadge(),
          ],
        ),
      ],
    );
  }

  Widget _buildLiveSyncBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: _liveGreen.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: _liveGreen.withValues(alpha: 0.28)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: const BoxDecoration(
              color: _liveGreen,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          const Text(
            'Live Sync',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF067647),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginCard(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildIllustration(),
        const SizedBox(height: 18),
        const Text(
          'Sign in to your store',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.4,
            color: _inkColor,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Access counter billing, batch inventory, and daily reports.',
          style: TextStyle(fontSize: 14, height: 1.35, color: _mutedInk),
        ),
        const SizedBox(height: 16),
        _buildFieldLabel('Work email'),
        const SizedBox(height: 5),
        TextFormField(
          initialValue: 'arjun.mehta@apollomedico.in',
          keyboardType: TextInputType.emailAddress,
          style: const TextStyle(fontSize: 13, color: _inkColor),
          decoration: _inputDecoration(
            hintText: 'arjun.mehta@apollomedico.in',
            prefixIcon: Icons.mail_outline_rounded,
          ),
        ),
        const SizedBox(height: 10),
        _buildFieldLabel('Password'),
        const SizedBox(height: 5),
        TextFormField(
          initialValue: 'MedCore@2026',
          style: const TextStyle(fontSize: 13, color: _inkColor),
          decoration: _inputDecoration(
            hintText: 'MedCore@2026',
            prefixIcon: Icons.lock_outline_rounded,
            suffixIcon: const Icon(
              Icons.visibility_outlined,
              size: 18,
              color: _mutedInk,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                color: _primaryTeal,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Icon(Icons.check, color: Colors.white, size: 12),
            ),
            const SizedBox(width: 5),
            const Text(
              'Remember device',
              style: TextStyle(fontSize: 11, color: _inkColor),
            ),
            const Spacer(),
            const Text(
              'Forgot password?',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: _primaryTeal,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Material(
          color: _primaryTeal,
          borderRadius: BorderRadius.circular(6),
          child: InkWell(
            borderRadius: BorderRadius.circular(6),
            onTap: () {
              Navigator.of(context).push<void>(
                MaterialPageRoute<void>(
                  builder: (context) => ChangeNotifierProvider(
                    create: (_) => DashboardProvider(
                      GetDashboardData(
                        DashboardRepositoryImpl(DashboardLocalDataSource()),
                      ),
                    ),
                    child: const DashboardScreen(),
                  ),
                ),
              );
            },
            child: const SizedBox(
              height: 34,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Sign In to Dashboard',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 7),
                  Icon(
                    Icons.arrow_forward_rounded,
                    color: Colors.white,
                    size: 15,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildIllustration() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: SizedBox(
        height: 160,
        width: double.infinity,
        child: Image.asset(
          'assets/images/pharmacy_interior.jpeg',
          fit: BoxFit.cover,
          alignment: Alignment.center,
          errorBuilder: (context, error, stackTrace) {
            return CustomPaint(painter: _PharmacyIllustrationPainter());
          },
        ),
      ),
    );
  }

  Widget _buildFieldLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: _inkColor,
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String hintText,
    required IconData prefixIcon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: TextStyle(
        color: _mutedInk.withValues(alpha: 0.6),
        fontWeight: FontWeight.w400,
      ),
      filled: true,
      fillColor: const Color(0xFFF9FBFD),
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      prefixIcon: Icon(prefixIcon, size: 16, color: _mutedInk),
      prefixIconConstraints: const BoxConstraints(minWidth: 34),
      suffixIcon: suffixIcon,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _primaryTeal, width: 1.6),
      ),
    );
  }

  Widget _buildFooter() {
    return Column(
      children: [
        const Divider(height: 1, color: _borderColor),
        const SizedBox(height: 10),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Store ID: MH-PUNE-014',
              style: TextStyle(fontSize: 10, color: _mutedInk),
            ),
            Text('v2.4', style: TextStyle(fontSize: 10, color: _mutedInk)),
          ],
        ),
      ],
    );
  }
}

class _PharmacyIllustrationPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final teal = const Color(0xFF087F8C);
    final paleTeal = const Color(0xFFDDF3F1);
    final paleGreen = const Color(0xFFECF7F5);
    final ink = const Color(0xFF35565F);
    final line = Paint()
      ..color = ink.withValues(alpha: 0.42)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;
    final fill = Paint()..style = PaintingStyle.fill;

    fill.color = paleGreen;
    canvas.drawRect(Offset.zero & size, fill);

    fill.color = const Color(0xFFCDE7E4);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.06,
          size.height * 0.08,
          size.width * 0.28,
          size.height * 0.62,
        ),
        const Radius.circular(3),
      ),
      fill,
    );

    fill.color = Colors.white;
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.07,
        size.height * 0.10,
        size.width * 0.26,
        size.height * 0.54,
      ),
      fill,
    );

    final shelfLeft = size.width * 0.08;
    for (var row = 0; row < 4; row++) {
      final y = size.height * (0.19 + row * 0.115);
      canvas.drawLine(Offset(shelfLeft, y), Offset(size.width * 0.31, y), line);
      for (var col = 0; col < 5; col++) {
        fill.color = col.isEven
            ? const Color(0xFF70AAA5)
            : const Color(0xFF9BC7C2);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(
              shelfLeft + col * size.width * 0.045,
              y - size.height * 0.055,
              size.width * 0.034,
              size.height * 0.043,
            ),
            const Radius.circular(1),
          ),
          fill,
        );
      }
    }

    fill.color = const Color(0xFFB9D9D5);
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.32,
        size.height * 0.14,
        size.width * 0.23,
        size.height * 0.52,
      ),
      fill,
    );
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.36,
        size.height * 0.18,
        size.width * 0.15,
        size.height * 0.15,
      ),
      fill,
    );

    fill.color = Colors.white;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.36,
          size.height * 0.24,
          size.width * 0.14,
          size.height * 0.31,
        ),
        const Radius.circular(3),
      ),
      fill,
    );
    canvas.drawLine(
      Offset(size.width * 0.43, size.height * 0.28),
      Offset(size.width * 0.43, size.height * 0.52),
      line,
    );
    canvas.drawLine(
      Offset(size.width * 0.38, size.height * 0.39),
      Offset(size.width * 0.48, size.height * 0.39),
      line,
    );

    fill.color = const Color(0xFF1D6D73);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.53,
          size.height * 0.29,
          size.width * 0.25,
          size.height * 0.30,
        ),
        const Radius.circular(3),
      ),
      fill,
    );
    fill.color = const Color(0xFFEDF7F6);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.555,
          size.height * 0.34,
          size.width * 0.20,
          size.height * 0.20,
        ),
        const Radius.circular(2),
      ),
      fill,
    );
    canvas.drawLine(
      Offset(size.width * 0.655, size.height * 0.59),
      Offset(size.width * 0.655, size.height * 0.68),
      line,
    );
    canvas.drawLine(
      Offset(size.width * 0.60, size.height * 0.68),
      Offset(size.width * 0.71, size.height * 0.68),
      line,
    );

    fill.color = const Color(0xFF5B8F91);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.22,
          size.height * 0.60,
          size.width * 0.58,
          size.height * 0.12,
        ),
        const Radius.circular(3),
      ),
      fill,
    );

    fill.color = const Color(0xFFBDD8D4);
    canvas.drawCircle(
      Offset(size.width * 0.49, size.height * 0.42),
      size.height * 0.065,
      fill,
    );
    fill.color = const Color(0xFF28798A);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(size.width * 0.49, size.height * 0.57),
          width: size.width * 0.12,
          height: size.height * 0.19,
        ),
        const Radius.circular(7),
      ),
      fill,
    );
    fill.color = const Color(0xFF173E45);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.43,
          size.height * 0.34,
          size.width * 0.11,
          size.height * 0.06,
        ),
        const Radius.circular(4),
      ),
      fill,
    );

    fill.color = paleTeal;
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.81,
        size.height * 0.20,
        size.width * 0.15,
        size.height * 0.46,
      ),
      fill,
    );
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.84,
        size.height * 0.28,
        size.width * 0.09,
        size.height * 0.06,
      ),
      fill,
    );
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.84,
        size.height * 0.40,
        size.width * 0.09,
        size.height * 0.06,
      ),
      fill,
    );

    fill.color = Colors.white.withValues(alpha: 0.72);
    canvas.drawCircle(
      Offset(size.width * 0.69, size.height * 0.26),
      size.width * 0.025,
      fill,
    );
    canvas.drawCircle(
      Offset(size.width * 0.73, size.height * 0.20),
      size.width * 0.018,
      fill,
    );

    final accent = Paint()
      ..color = teal.withValues(alpha: 0.16)
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;
    canvas.drawRect(
      Rect.fromLTWH(1, 1, size.width - 2, size.height - 2),
      accent,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
