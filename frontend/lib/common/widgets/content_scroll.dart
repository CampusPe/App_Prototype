import 'package:flutter/material.dart';

class ContentScroll extends StatelessWidget {
  final Widget child;

  const ContentScroll({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
      child: child,
    );
  }
}
