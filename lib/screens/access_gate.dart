part of '../main.dart';

class AccessGate extends StatefulWidget {
  const AccessGate({super.key});
  @override
  State<AccessGate> createState() => _AccessGateState();
}

class _AccessGateState extends State<AccessGate> {
  final _formKey = GlobalKey<FormState>();
  final _username = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  void _continue() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    Navigator.of(context).pushReplacement(MaterialPageRoute<void>(
      builder: (_) => const BirthdayReveal(),
    ));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Stack(children: [
      const _AmbientBackground(),
      SafeArea(child: Center(child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: _GlassPanel(child: Form(
            key: _formKey,
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const Icon(Icons.lock_outline_rounded, color: _pink, size: 42),
              const SizedBox(height: 22),
              const Text('A little world, made for you.', textAlign: TextAlign.center,
                style: TextStyle(color: _text, fontSize: 25, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              const Text('Demo access only — enter any non-empty details.',
                textAlign: TextAlign.center, style: TextStyle(color: _muted, fontSize: 12)),
              const SizedBox(height: 28),
              TextFormField(controller: _username,
                decoration: const InputDecoration(labelText: 'Username', border: OutlineInputBorder()),
                validator: (v) => v == null || v.trim().isEmpty ? 'Enter a username.' : null),
              const SizedBox(height: 16),
              TextFormField(controller: _password, obscureText: true,
                decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder()),
                validator: (v) => v == null || v.isEmpty ? 'Enter a password.' : null,
                onFieldSubmitted: (_) => _continue()),
              const SizedBox(height: 24),
              _GradientButton(label: 'Continue', onPressed: _continue),
              const SizedBox(height: 10),
              const Text('This is not real authentication. Do not enter a real password.',
                textAlign: TextAlign.center, style: TextStyle(color: _muted, fontSize: 11)),
              TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Back')),
            ]),
          )),
        ),
      ))),
    ]),
  );
}
