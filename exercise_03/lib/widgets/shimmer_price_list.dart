import 'package:flutter/material.dart';

class ShimmerPriceList extends StatelessWidget {
  const ShimmerPriceList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: 5,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (BuildContext context, int index) => const _ShimmerCard(),
    );
  }
}

class _ShimmerCard extends StatefulWidget {
  const _ShimmerCard();

  @override
  State<_ShimmerCard> createState() => _ShimmerCardState();
}

class _ShimmerCardState extends State<_ShimmerCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final baseColor = Theme.of(context).colorScheme.surfaceContainerHighest;
    final highlightColor = Colors.white;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: AnimatedBuilder(
          animation: _controller,
          builder: (BuildContext context, _) {
            return ShaderMask(
              shaderCallback: (Rect bounds) {
                return LinearGradient(
                  begin: Alignment(-1.2 + (_controller.value * 2.4), 0),
                  end: Alignment(-0.2 + (_controller.value * 2.4), 0),
                  colors: [baseColor, highlightColor, baseColor],
                  stops: const [0.2, 0.5, 0.8],
                ).createShader(bounds);
              },
              blendMode: BlendMode.srcATop,
              child: Column(
                children: [
                  Row(
                    children: [
                      _block(width: 56, height: 56, radius: 18),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _block(width: 150, height: 16),
                            const SizedBox(height: 10),
                            _block(width: 80, height: 14),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          _block(width: 88, height: 16),
                          const SizedBox(height: 10),
                          _block(width: 64, height: 28, radius: 999),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _block({
    required double width,
    required double height,
    double radius = 12,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
