import 'dart:io';
import 'package:anemia_ui/anemia_ui.dart';
import 'package:flutter/material.dart';

final class OpticalViewfinder extends StatefulWidget {
  final OpticalScreeningTarget target;
  final String? imagePath;
  final bool isAnalyzing;
  final VoidCallback? onPickCamera;
  final VoidCallback? onPickGallery;

  const OpticalViewfinder({
    super.key,
    required this.target,
    this.imagePath,
    required this.isAnalyzing,
    this.onPickCamera,
    this.onPickGallery,
  });

  @override
  State<OpticalViewfinder> createState() => _OpticalViewfinderState();
}

final class _OpticalViewfinderState extends State<OpticalViewfinder>
    with SingleTickerProviderStateMixin {
  late final AnimationController _scanController;

  @override
  void initState() {
    super.initState();
    _scanController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _scanController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tr = context.tr;

    final guideTitle = switch (widget.target) {
      OpticalScreeningTarget.eyeConjunctiva => tr.scan.eyeGuideTitle,
      OpticalScreeningTarget.fingernail => tr.scan.fingerGuideTitle,
      OpticalScreeningTarget.face => tr.scan.faceGuideTitle,
    };

    final targetIcon = switch (widget.target) {
      OpticalScreeningTarget.eyeConjunctiva => Icons.visibility_rounded,
      OpticalScreeningTarget.fingernail => Icons.front_hand_rounded,
      OpticalScreeningTarget.face => Icons.face_rounded,
    };

    return Container(
      height: 350,
      decoration: BoxDecoration(
        color: const Color(0xFF0A0F1D),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: colors.primary.withValues(alpha: 0.35),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // 1. Background Image or Dark Canvas
          if (widget.imagePath != null)
            Image.file(File(widget.imagePath!), fit: BoxFit.cover)
          else
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.center,
                  radius: 0.85,
                  colors: [
                    colors.primary.withValues(alpha: 0.08),
                    const Color(0xFF0A0F1D),
                  ],
                ),
              ),
              child: Center(
                child: AnimatedBuilder(
                  animation: _scanController,
                  builder: (context, child) {
                    final pulse = 0.90 + (_scanController.value * 0.10);
                    return Transform.scale(
                      scale: pulse,
                      child: Container(
                        width: 76,
                        height: 76,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: colors.primary.withValues(alpha: 0.08),
                          border: Border.all(
                            color: colors.primary.withValues(alpha: 0.25),
                            width: 1.5,
                          ),
                        ),
                        child: Icon(
                          targetIcon,
                          size: 36,
                          color: colors.primary.withValues(alpha: 0.7),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

          // 2. Anatomical Reticle Mask Painter
          AnimatedBuilder(
            animation: _scanController,
            builder: (context, child) {
              return CustomPaint(
                painter: _ViewfinderPainter(
                  target: widget.target,
                  isAnalyzing: widget.isAnalyzing,
                  scanProgress: _scanController.value,
                  accentColor: colors.primary,
                ),
              );
            },
          ),

          // 3. Floating Guidance Pill at the top
          Positioned(
            top: 14,
            left: 16,
            right: 16,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.15),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      widget.imagePath != null
                          ? Icons.check_circle_rounded
                          : targetIcon,
                      size: 15,
                      color: widget.imagePath != null
                          ? const Color(0xFF34D399)
                          : colors.primary,
                    ),
                    const Gap(8),
                    Text(
                      widget.imagePath != null
                          ? tr.scan.readyForAnalysis
                          : guideTitle,
                      style: context.bodyMediumTextStyle.copyWith(
                        color: Colors.white,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // 4. Analyzing Overlay Indicator
          if (widget.isAnalyzing)
            ColoredBox(
              color: Colors.black54,
              child: Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F172A).withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: colors.primary.withValues(alpha: 0.6),
                      width: 1.2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: colors.primary.withValues(alpha: 0.25),
                        blurRadius: 16,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            colors.primary,
                          ),
                        ),
                      ),
                      const Gap(14),
                      Flexible(
                        child: Text(
                          tr.scan.analyzingImage,
                          style: context.bodyMediumTextStyle.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

final class _ViewfinderPainter extends CustomPainter {
  final OpticalScreeningTarget target;
  final bool isAnalyzing;
  final double scanProgress;
  final Color accentColor;

  _ViewfinderPainter({
    required this.target,
    required this.isAnalyzing,
    required this.scanProgress,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final center = Offset(size.width / 2, size.height / 2);

    // Calculate ROI cutout window
    final Rect cutoutRect;
    final Path cutoutPath = Path();

    if (target == OpticalScreeningTarget.eyeConjunctiva) {
      // Oval for lower eyelid / palpebral conjunctiva
      final width = size.width * 0.74;
      final height = size.height * 0.48;
      cutoutRect = Rect.fromCenter(
        center: center,
        width: width,
        height: height,
      );
      cutoutPath.addOval(cutoutRect);
    } else if (target == OpticalScreeningTarget.face) {
      // Portrait oval for face and cheeks
      final width = size.width * 0.64;
      final height = size.height * 0.70;
      cutoutRect = Rect.fromCenter(
        center: center,
        width: width,
        height: height,
      );
      cutoutPath.addOval(cutoutRect);
    } else {
      // Rounded vertical rectangle for fingernail bed
      final width = size.width * 0.54;
      final height = size.height * 0.58;
      cutoutRect = Rect.fromCenter(
        center: center,
        width: width,
        height: height,
      );
      cutoutPath.addRRect(
        RRect.fromRectAndRadius(cutoutRect, const Radius.circular(28)),
      );
    }

    // 1. Scrim outside the reticle
    final scrimPath = Path.combine(
      PathOperation.difference,
      Path()..addRect(rect),
      cutoutPath,
    );

    final scrimPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.55)
      ..style = PaintingStyle.fill;
    canvas.drawPath(scrimPath, scrimPaint);

    // 2. Reticle border outline
    final borderPaint = Paint()
      ..color = isAnalyzing ? accentColor : Colors.white.withValues(alpha: 0.85)
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;
    canvas.drawPath(cutoutPath, borderPaint);

    // 3. Corner guide brackets
    const cornerLength = 22.0;
    final cornerPaint = Paint()
      ..color = accentColor
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final l = cutoutRect.left;
    final r = cutoutRect.right;
    final t = cutoutRect.top;
    final b = cutoutRect.bottom;

    // Top-left
    canvas.drawLine(Offset(l, t + cornerLength), Offset(l, t), cornerPaint);
    canvas.drawLine(Offset(l, t), Offset(l + cornerLength, t), cornerPaint);
    // Top-right
    canvas.drawLine(Offset(r - cornerLength, t), Offset(r, t), cornerPaint);
    canvas.drawLine(Offset(r, t), Offset(r, t + cornerLength), cornerPaint);
    // Bottom-left
    canvas.drawLine(Offset(l, b - cornerLength), Offset(l, b), cornerPaint);
    canvas.drawLine(Offset(l, b), Offset(l + cornerLength, b), cornerPaint);
    // Bottom-right
    canvas.drawLine(Offset(r - cornerLength, b), Offset(r, b), cornerPaint);
    canvas.drawLine(Offset(r, b), Offset(r, b - cornerLength), cornerPaint);

    // 4. Scanning laser line if actively analyzing
    if (isAnalyzing) {
      final lineY = cutoutRect.top + cutoutRect.height * scanProgress;
      final laserPaint = Paint()
        ..shader = LinearGradient(
          colors: [
            accentColor.withValues(alpha: 0),
            accentColor,
            accentColor.withValues(alpha: 0),
          ],
        ).createShader(
          Rect.fromLTWH(cutoutRect.left, lineY - 2, cutoutRect.width, 4),
        )
        ..strokeWidth = 3.0;

      canvas.drawLine(
        Offset(cutoutRect.left, lineY),
        Offset(cutoutRect.right, lineY),
        laserPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ViewfinderPainter oldDelegate) {
    return oldDelegate.target != target ||
        oldDelegate.isAnalyzing != isAnalyzing ||
        oldDelegate.scanProgress != scanProgress ||
        oldDelegate.accentColor != accentColor;
  }
}
