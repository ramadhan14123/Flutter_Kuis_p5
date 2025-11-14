import 'package:flutter/material.dart';

class DarkModeToggleButton extends StatefulWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onChanged;

  const DarkModeToggleButton({
    Key? key,
    required this.isDarkMode,
    required this.onChanged,
  }) : super(key: key);

  @override
  State<DarkModeToggleButton> createState() => _DarkModeToggleButtonState();
}

class _DarkModeToggleButtonState extends State<DarkModeToggleButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _rotationAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOutCubic),
    );

    // Set initial state
    if (widget.isDarkMode) {
      _animationController.forward(from: 1.0);
    }
  }

  @override
  void didUpdateWidget(DarkModeToggleButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isDarkMode != oldWidget.isDarkMode) {
      if (widget.isDarkMode) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _rotationAnimation,
      builder: (context, child) {
        return Transform.rotate(
          angle: _rotationAnimation.value * 6.28, // Full 360 degrees
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                widget.onChanged(!widget.isDarkMode);
              },
              borderRadius: BorderRadius.circular(50),
              splashColor: Colors.white.withOpacity(0.3),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.isDarkMode
                      ? Colors.grey[700]?.withOpacity(0.4)
                      : Colors.white.withOpacity(0.2),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.3),
                    width: 1.5,
                  ),
                ),
                child: Center(
                  child: Icon(
                    widget.isDarkMode ? Icons.nights_stay : Icons.light_mode,
                    color: Colors.amber.shade300,
                    size: 18,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
