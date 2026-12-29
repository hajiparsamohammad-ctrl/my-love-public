part of '../main.dart';

class SecretVault extends StatelessWidget {
  const SecretVault({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Stack(children: [
      const _AmbientBackground(),
      SafeArea(child: Center(child: Padding(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: _GlassPanel(child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.auto_awesome_rounded, color: _lavender, size: 44),
            const SizedBox(height: 18),
            const Text('Your private corner', style: TextStyle(color: _text, fontSize: 25, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Text('Replace this sample with content you choose. A public frontend cannot protect secret information.',
              textAlign: TextAlign.center, style: TextStyle(color: _muted, height: 1.7)),
            const SizedBox(height: 24),
            _GradientButton(label: 'Back to the experience', onPressed: () => Navigator.of(context).pop()),
          ])),
        ),
      ))),
    ]),
  );
}
