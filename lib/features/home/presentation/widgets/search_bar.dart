import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/search_hint_provider.dart';

class AnimatedSearchBar extends StatefulWidget {
  const AnimatedSearchBar({super.key});

  @override
  State<AnimatedSearchBar> createState() => _AnimatedSearchBarState();
}

class _AnimatedSearchBarState extends State<AnimatedSearchBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _glow = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  )..repeat(reverse: true);

  @override
  void dispose() { _glow.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _glow,
      builder: (_, child) => Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6C63FF).withOpacity(0.25 * _glow.value),
              blurRadius: 24, spreadRadius: 2,
            ),
          ],
        ),
        child: child,
      ),
      child: Container(
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: const Color(0xFF1C1C2E),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFF6C63FF).withOpacity(0.35), width: 1.5),
        ),
        child: Row(
          children: [
            const Icon(Icons.search_rounded, color: Color(0xFF6C63FF), size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Selector<SearchHintProvider, (String, bool)>(
                selector: (_, p) => (p.displayText, p.showCursor),
                builder: (_, data, __) => RichText(
                  overflow: TextOverflow.ellipsis,
                  text: TextSpan(
                    style: const TextStyle(fontSize: 15.5),
                    children: [
                      const TextSpan(
                        text: 'Search ',
                        style: TextStyle(color: Color(0xFF555566)),
                      ),
                      TextSpan(
                        text: data.$1,
                        style: const TextStyle(color: Color(0xFFCCCCDD), fontWeight: FontWeight.w500),
                      ),
                      TextSpan(
                        text: data.$2 ? '|' : ' ',
                        style: const TextStyle(color: Color(0xFF6C63FF)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Icon(Icons.mic_none_rounded, color: Colors.white.withOpacity(0.2), size: 20),
          ],
        ),
      ),
    );
  }
}