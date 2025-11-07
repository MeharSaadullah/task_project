import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScreenA extends StatefulWidget {
  final Object? extra;
  const ScreenA({super.key, this.extra});

  @override
  State<ScreenA> createState() => _ScreenAState();
}

class _ScreenAState extends State<ScreenA> {
  bool _didShowDialog = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final extra = widget.extra;
    if (!_didShowDialog && extra is Map && extra['showCongrats'] == true) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            content: Row(children: const [Text('🎉 Congratulations :tada:')]),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      });
      _didShowDialog = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Screen A')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.goNamed('screenB'),
          child: const Text('Go to Screen B'),
        ),
      ),
    );
  }
}
