import 'package:flutter/material.dart';

class Task13 extends StatelessWidget {
  const Task13({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FB),
      appBar: AppBar(
        title: const Text('Task 13'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _ChipRow(
            variant: _ChipVariant.outline,
            title: 'Chip Outline',
            accent: Color(0xFF9CA3AF),
          ),
          SizedBox(height: 14),
          _ChipRow(
            variant: _ChipVariant.raised,
            title: 'Chip Raised',
            accent: Color(0xFF10B981),
          ),
          SizedBox(height: 14),
          _ChipRow(
            variant: _ChipVariant.smooth,
            title: 'Chip Smooth',
            accent: Color(0xFF2563EB),
          ),
          SizedBox(height: 14),
          _ChipRow(
            variant: _ChipVariant.impact,
            title: 'Chip Impact',
            accent: Color(0xFFEC4899),
          ),
          SizedBox(height: 14),
          _ChipRow(
            variant: _ChipVariant.dashed,
            title: 'Chip Dashed',
            accent: Color(0xFF3B82F6),
          ),
        ],
      ),
    );
  }
}

class _ChipRow extends StatelessWidget {
  const _ChipRow({
    required this.variant,
    required this.title,
    required this.accent,
  });

  final _ChipVariant variant;
  final String title;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      alignment: WrapAlignment.start,
      children: [
        _ChipPill(
          variant: variant,
          accent: accent,
          label: title,
        ),
        _ChipPill(
          variant: variant,
          accent: accent,
          label: 'Left Icon',
          leftIcon: Icons.filter_list_rounded,
        ),
        _ChipPill(
          variant: variant,
          accent: accent,
          label: 'Selected',
          rightIcon: Icons.check_rounded,
          emphasize: true,
        ),
        _ChipPill(
          variant: variant,
          accent: accent,
          label: variant == _ChipVariant.smooth ? 'Onhover' : 'Deletable',
          rightIcon: Icons.close_rounded,
          destructive: variant == _ChipVariant.raised,
        ),
        _ChipPill(
          variant: variant,
          accent: accent,
          label: 'John Doe',
          avatar: const _Avatar(),
        ),
      ],
    );
  }
}

enum _ChipVariant { outline, raised, smooth, impact, dashed }

class _ChipPill extends StatelessWidget {
  const _ChipPill({
    required this.variant,
    required this.accent,
    required this.label,
    this.leftIcon,
    this.rightIcon,
    this.avatar,
    this.emphasize = false,
    this.destructive = false,
  });

  final _ChipVariant variant;
  final Color accent;
  final String label;
  final IconData? leftIcon;
  final IconData? rightIcon;
  final Widget? avatar;
  final bool emphasize;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final baseText = TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w700,
      color: const Color(0xFF111827).withOpacity(0.75),
    );

    final fg = switch (variant) {
      _ChipVariant.smooth => const Color(0xFF2563EB),
      _ChipVariant.impact => accent,
      _ChipVariant.raised => emphasize ? accent : const Color(0xFF111827),
      _ChipVariant.dashed => const Color(0xFF2563EB),
      _ChipVariant.outline => const Color(0xFF111827),
    };

    final bg = switch (variant) {
      _ChipVariant.smooth => const Color(0xFFEAF2FF),
      _ChipVariant.impact => Colors.white,
      _ChipVariant.raised => Colors.white,
      _ChipVariant.dashed => Colors.white,
      _ChipVariant.outline => Colors.white,
    };

    final border = switch (variant) {
      _ChipVariant.outline =>
        Border.all(color: const Color(0xFF111827).withOpacity(0.10)),
      _ChipVariant.raised =>
        Border.all(color: const Color(0xFF111827).withOpacity(0.08)),
      _ChipVariant.smooth => Border.all(color: Colors.transparent),
      _ChipVariant.impact => Border.all(color: accent, width: 1.2),
      _ChipVariant.dashed => null, // custom painted
    };

    final shadow = switch (variant) {
      _ChipVariant.raised => [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 14,
            offset: const Offset(0, 10),
          )
        ],
      _ChipVariant.smooth => [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 8),
          )
        ],
      _ChipVariant.outline => const <BoxShadow>[],
      _ChipVariant.impact => const <BoxShadow>[],
      _ChipVariant.dashed => const <BoxShadow>[],
    };

    final rightBg = destructive ? const Color(0xFFEF4444) : accent;
    final rightIconColor = destructive ? Colors.white : Colors.white;

    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (avatar != null) ...[
          avatar!,
          const SizedBox(width: 8),
        ] else if (leftIcon != null) ...[
          Icon(leftIcon, size: 18, color: fg.withOpacity(0.85)),
          const SizedBox(width: 8),
        ],
        Text(
          label,
          style: baseText.copyWith(
            color: fg.withOpacity(0.85),
            fontWeight: emphasize ? FontWeight.w900 : FontWeight.w700,
          ),
        ),
        if (rightIcon != null) ...[
          const SizedBox(width: 10),
          _RightIcon(
            icon: rightIcon!,
            bg: (variant == _ChipVariant.smooth && label == 'Onhover')
                ? const Color(0xFF2563EB)
                : rightBg,
            color: rightIconColor,
          ),
        ],
      ],
    );

    final child = Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: border,
        boxShadow: shadow,
      ),
      child: content,
    );

    if (variant == _ChipVariant.dashed) {
      return CustomPaint(
        painter: _DashedBorderPainter(
          color: accent.withOpacity(0.9),
          radius: 999,
        ),
        child: child,
      );
    }

    return child;
  }
}

class _RightIcon extends StatelessWidget {
  const _RightIcon({required this.icon, required this.bg, required this.color});
  final IconData icon;
  final Color bg;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
      child: Icon(icon, size: 14, color: color),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar();

  @override
  Widget build(BuildContext context) {
    return const CircleAvatar(
      radius: 12,
      backgroundColor: Color(0xFFE5E7EB),
      child: Text(
        'J',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w900,
          color: Color(0xFF111827),
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  _DashedBorderPainter({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );

    const dashWidth = 6.0;
    const dashGap = 4.0;
    final path = Path()..addRRect(rrect);
    final metrics = path.computeMetrics().toList();
    for (final metric in metrics) {
      double distance = 0;
      while (distance < metric.length) {
        final len = (distance + dashWidth < metric.length)
            ? dashWidth
            : metric.length - distance;
        final extract = metric.extractPath(distance, distance + len);
        canvas.drawPath(extract, paint);
        distance += dashWidth + dashGap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.radius != radius;
  }
}
