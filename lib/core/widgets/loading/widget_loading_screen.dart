import 'package:flutter/material.dart';

import '../../constants/constant.dart';

class WidgetLoadingScreen extends StatelessWidget {
  const WidgetLoadingScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(
        color: AppColorPrimary.primary6,
      ),
    );
  }
}
