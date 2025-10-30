import 'package:flutter/material.dart';

class LoadingWidget extends StatelessWidget {
  final bool welcome;
  const LoadingWidget({
    super.key,
    this.welcome = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: Center(
        child: Image.asset(
          welcome ? "assets/icons/welcome.gif" : "assets/icons/loading.gif",
        ),
      ),
    );
  }
}
