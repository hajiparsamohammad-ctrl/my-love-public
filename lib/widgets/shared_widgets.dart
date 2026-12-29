part of '../main.dart';

class _GradientButton extends StatelessWidget {
  const _GradientButton({
    required this.label,
    required this.onPressed,
    this.icon,
  });
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [_pink, _lavender]),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(color: _pink.withOpacity(.18), blurRadius: 22, offset: const Offset(0, 8)),
          ],
        ),
        child: LiquidSurface(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          material: const LiquidMaterial(
            tint: Color(0x18FFFFFF),
            blurSigma: 2,
          ),
          child: ElevatedButton.icon(
            onPressed: onPressed,
            icon: Icon(icon ?? Icons.arrow_forward_rounded, size: 17),
            label: Text(label),
            style: ElevatedButton.styleFrom(
              foregroundColor: const Color(0xFF17111F),
              backgroundColor: Colors.transparent,
              disabledBackgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              padding: const EdgeInsets.symmetric(vertical: 17, horizontal: 18),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
            ),
          ),
        ),
      ),
    );
  }
}

class _GlassPanel extends StatelessWidget {
  const _GlassPanel({
    required this.child,
    this.padding = const EdgeInsets.all(28),
  });
  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return LiquidCard(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      material: const LiquidMaterial(
        tint: Color(0x20FFFFFF),
        blurSigma: 8,
      ),
      shadows: false,
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(.045),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white.withOpacity(.09)),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(.16), blurRadius: 30, offset: const Offset(0, 14)),
          ],
        ),
        child: child,
      ),
    );
  }
}

class _BrandMark extends StatelessWidget {
  const _BrandMark({this.compact = false});
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: compact ? 30 : 48,
          height: compact ? 30 : 48,
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [_pink, _lavender]),
            borderRadius: BorderRadius.circular(compact ? 10 : 16),
          ),
          child: Icon(
            Icons.auto_awesome_rounded,
            color: const Color(0xFF17111F),
            size: compact ? 17 : 24,
          ),
        ),
        if (!compact) ...[
          const SizedBox(width: 12),
          const Text('A LITTLE SURPRISE', style: _eyebrow),
        ],
      ],
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.eyebrow, required this.title});
  final String eyebrow;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(eyebrow, style: _eyebrow),
        const SizedBox(height: 10),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: _text,
            fontSize: 30,
            fontWeight: FontWeight.w700,
            letterSpacing: -.7,
          ),
        ),
      ],
    );
  }
}

class _PhotoPlaceholder extends StatelessWidget {
  const _PhotoPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF171B2B),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.image_outlined, color: _lavender, size: 34),
            const SizedBox(height: 10),
            const Text('Photo preview', style: TextStyle(color: _muted, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class _AmbientBackground extends StatelessWidget {
  const _AmbientBackground();

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: DecoratedBox(
        decoration: const BoxDecoration(color: _background),
        child: Stack(
          children: [
            Positioned(
              top: -160,
              left: -100,
              child: _GlowOrb(color: _pink.withOpacity(.13), size: 390),
            ),
            Positioned(
              right: -180,
              top: 420,
              child: _GlowOrb(color: _lavender.withOpacity(.12), size: 460),
            ),
            Positioned(
              bottom: -240,
              left: 100,
              child: _GlowOrb(color: _pink.withOpacity(.07), size: 500),
            ),
          ],
        ),
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.color, required this.size});
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: color, blurRadius: 120, spreadRadius: 30)],
        ),
      ),
    );
  }
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter(this.progress);
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final random = math.Random(19);
    final colors = [_pink, _lavender, const Color(0xFFFFD98A), Colors.white];
    for (var i = 0; i < 90; i++) {
      final x = random.nextDouble() * size.width;
      final startY = random.nextDouble() * size.height;
      final y = (startY + progress * (size.height + 80)) % (size.height + 30);
      final paint = Paint()..color = colors[i % colors.length].withOpacity(.8);
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(progress * 7 + i);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset.zero, width: 5, height: 10),
          const Radius.circular(2),
        ),
        paint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

const _eyebrow = TextStyle(
  color: _pink,
  fontSize: 9,
  letterSpacing: 2.6,
  fontWeight: FontWeight.w700,
);
