import 'package:flutter/material.dart';
import 'package:sanly_sahypa/app/features/admin/dashboard/dashboard_controller.dart';

class MetricCard extends StatefulWidget {
  const MetricCard({super.key, required this.data, required this.icon, required this.accentColor});
  final MetricData data;
  final IconData icon;
  final Color accentColor;

  @override
  State<MetricCard> createState() => _MetricCardState();
}

class _MetricCardState extends State<MetricCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(_hovered ? 0.07 : 0.04),
              blurRadius: _hovered ? 18 : 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: widget.accentColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(widget.icon, color: widget.accentColor, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.data.label,
                    style: const TextStyle(
                      fontFamily: 'Gilroy',
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff8892b0),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    widget.data.value,
                    style: TextStyle(
                      fontFamily: 'Gilroy',
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: const Color(0xff0d1e5e),
                      height: 1.1,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
              decoration: BoxDecoration(
                color: widget.data.isPositive ? const Color(0xffdcffce) : const Color(0xffffe0e0),
                borderRadius: BorderRadius.circular(7),
              ),
              child: Text(
                widget.data.change,
                style: TextStyle(
                  fontFamily: 'Gilroy',
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: widget.data.isPositive ? const Color(0xff3ead2c) : const Color(0xffcc3333),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
