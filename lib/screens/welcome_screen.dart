part of '../main.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _entrance;

  @override
  void initState() {
    super.initState();
    _entrance = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1250),
    )..forward();
  }

  @override
  void dispose() {
    _entrance.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width > 760;
    final compactHeight = MediaQuery.sizeOf(context).height < 680;
    return Scaffold(
      body: Stack(
        children: [
          const _AmbientBackground(),
          Positioned(
            top: -90,
            right: wide ? 130 : -110,
            child: IgnorePointer(
              child: Container(
                width: wide ? 310 : 230,
                height: wide ? 310 : 230,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: _lavender.withOpacity(.08)),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -180,
            left: wide ? 100 : -120,
            child: IgnorePointer(
              child: Container(
                width: 360,
                height: 360,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: _pink.withOpacity(.07)),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: wide ? 48 : 25,
                  vertical: compactHeight ? 24 : 38,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 760),
                  child: AnimatedBuilder(
                    animation: CurvedAnimation(
                      parent: _entrance,
                      curve: Curves.easeOutCubic,
                    ),
                    builder: (context, child) {
                      final progress = _entrance.value;
                      return Opacity(
                        opacity: progress,
                        child: Transform.translate(
                          offset: Offset(0, 24 * (1 - progress)),
                          child: child,
                        ),
                      );
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const _BrandMark(),
                        SizedBox(height: compactHeight ? 34 : 54),
                        const Text(
                          'A DAY MADE A LITTLE MORE SPECIAL',
                          textAlign: TextAlign.center,
                          style: _eyebrow,
                        ),
                        const SizedBox(height: 22),
                        Text(
                          'Welcome bro.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: _text,
                            fontSize: wide ? 82 : 54,
                            height: 1.02,
                            letterSpacing: wide ? -4.5 : -2.8,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Container(
                          width: 54,
                          height: 2,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [_pink, _lavender],
                            ),
                          ),
                        ),
                        const SizedBox(height: 22),
                        const Text(
                          'Some moments deserve their own little world.\nThis one is yours.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: _muted,
                            fontSize: 15,
                            height: 1.9,
                            letterSpacing: .1,
                          ),
                        ),
                        SizedBox(height: compactHeight ? 32 : 46),
                        SizedBox(
                          width: 264,
                          child: _GradientButton(
                            label: 'Enter the experience',
                            icon: Icons.arrow_forward_rounded,
                            onPressed: () => Navigator.of(context).push(
                              PageRouteBuilder<void>(
                                transitionDuration:
                                    const Duration(milliseconds: 620),
                                pageBuilder: (_, __, ___) =>
                                    const AccessGate(),
                                transitionsBuilder:
                                    (_, animation, __, child) =>
                                        FadeTransition(
                                  opacity: CurvedAnimation(
                                    parent: animation,
                                    curve: Curves.easeOutCubic,
                                  ),
                                  child: child,
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: compactHeight ? 32 : 56),
                        const Text(
                          'MADE WITH CARE · PERSONALIZE THIS TEMPLATE',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0x667F849E),
                            fontSize: 9,
                            letterSpacing: 2.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

