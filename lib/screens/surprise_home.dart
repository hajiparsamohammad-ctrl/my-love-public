part of '../main.dart';

class SurpriseHome extends StatelessWidget {
  const SurpriseHome({super.key});

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width > 760;
    return Scaffold(
      body: Stack(children: [
        const _AmbientBackground(),
        SafeArea(child: Center(child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: wide ? 64 : 22, vertical: 38),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 980),
            child: Column(children: [
              const _BrandMark(),
              const SizedBox(height: 54),
              const _SectionHeading(eyebrow: 'A DAY WORTH CELEBRATING', title: 'Welcome to your little world.'),
              const SizedBox(height: 18),
              const Text('A customizable birthday experience. Add your own memories, photos, projects, and words.',
                textAlign: TextAlign.center, style: TextStyle(color: _muted, fontSize: 15, height: 1.7)),
              const SizedBox(height: 36),
              LayoutBuilder(builder: (context, c) {
                final columns = c.maxWidth > 620 ? 2 : 1;
                return GridView.count(
                  crossAxisCount: columns, shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 16, crossAxisSpacing: 16,
                  childAspectRatio: columns == 2 ? 2.0 : 2.6,
                  children: const [
                    _StarterCard(icon: Icons.photo_library_outlined, title: 'Memories', subtitle: 'Add your own photo gallery.'),
                    _StarterCard(icon: Icons.auto_awesome_outlined, title: 'Special moments', subtitle: 'Write meaningful notes.'),
                    _StarterCard(icon: Icons.rocket_launch_outlined, title: 'Projects', subtitle: 'Showcase things you have built.'),
                    _StarterCard(icon: Icons.mail_outline_rounded, title: 'A letter', subtitle: 'Add a message in your own words.'),
                  ],
                );
              }),
              const SizedBox(height: 28),
              _GradientButton(label: 'Open the sample vault',
                onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const SecretVault()))),
              const SizedBox(height: 18),
              const Text('Made with care · personalize before sharing',
                style: TextStyle(color: Color(0x667F849E), fontSize: 10, letterSpacing: 1.5)),
            ]),
          ),
        ))),
      ]),
    );
  }
}

class _StarterCard extends StatelessWidget {
  const _StarterCard({required this.icon, required this.title, required this.subtitle});
  final IconData icon;
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) => _GlassPanel(
    padding: const EdgeInsets.all(20),
    child: Row(children: [
      Icon(icon, color: _pink, size: 30),
      const SizedBox(width: 16),
      Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(color: _text, fontSize: 17, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(subtitle, style: const TextStyle(color: _muted, fontSize: 12)),
        ])),
    ]),
  );
}
