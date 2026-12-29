part of '../main.dart';

class BirthdayReveal extends StatefulWidget {
  const BirthdayReveal({super.key});
  @override
  State<BirthdayReveal> createState() => _BirthdayRevealState();
}

class _BirthdayRevealState extends State<BirthdayReveal> {
  int _count = 3;
  @override
  void initState() {
    super.initState();
    _countdown();
  }

  Future<void> _countdown() async {
    for (var n = 2; n >= 0; n--) {
      await Future<void>.delayed(const Duration(seconds: 1));
      if (!mounted) return;
      setState(() => _count = n);
    }
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    Navigator.of(context).pushReplacement(MaterialPageRoute<void>(
      builder: (_) => const SurpriseHome(),
    ));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Stack(children: [
      const _AmbientBackground(),
      Center(child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 450),
        child: _count > 0
          ? Text('$_count', key: ValueKey(_count),
              style: const TextStyle(fontSize: 110, fontWeight: FontWeight.w800, color: _text))
          : const Column(key: ValueKey('reveal'), mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.celebration_rounded, color: _pink, size: 70),
              SizedBox(height: 18),
              Text('HAPPY BIRTHDAY!', textAlign: TextAlign.center,
                style: TextStyle(color: _text, fontSize: 34, fontWeight: FontWeight.w900)),
              SizedBox(height: 10),
              Text('A new memory begins.', style: TextStyle(color: _muted, fontSize: 15)),
            ]),
      )),
    ]),
  );
}
