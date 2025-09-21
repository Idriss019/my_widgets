import 'package:flutter/material.dart';

/// A widget that animates its child sliding in from a specified direction.
class SlideInAnimation extends StatefulWidget {
  /// The child widget to animate.
  final Widget child;
  
  /// The direction from which the child should slide in.
  final SlideDirection direction;
  
  /// The duration of the animation.
  final Duration duration;
  
  /// The curve of the animation.
  final Curve curve;
  
  /// The delay before the animation starts.
  final Duration delay;
  
  /// Whether the animation should repeat.
  final bool repeat;
  
  /// The number of times to repeat the animation (null for infinite).
  final int? repeatCount;
  
  /// The reverse duration of the animation.
  final Duration? reverseDuration;
  
  /// The callback when the animation completes.
  final VoidCallback? onComplete;

  const SlideInAnimation({
    super.key,
    required this.child,
    this.direction = SlideDirection.fromLeft,
    this.duration = const Duration(milliseconds: 500),
    this.curve = Curves.easeOut,
    this.delay = Duration.zero,
    this.repeat = false,
    this.repeatCount,
    this.reverseDuration,
    this.onComplete,
  });

  @override
  State<SlideInAnimation> createState() => _SlideInAnimationState();
}

class _SlideInAnimationState extends State<SlideInAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      reverseDuration: widget.reverseDuration,
      vsync: this,
    );

    _animation = Tween<Offset>(
      begin: _getBeginOffset(),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    ));

    if (widget.repeat) {
      _controller.repeat(
        count: widget.repeatCount,
        reverse: true,
      );
    } else {
      Future.delayed(widget.delay, () {
        if (mounted) {
          _controller.forward().then((_) {
            widget.onComplete?.call();
          });
        }
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Offset _getBeginOffset() {
    switch (widget.direction) {
      case SlideDirection.fromLeft:
        return const Offset(-1.0, 0.0);
      case SlideDirection.fromRight:
        return const Offset(1.0, 0.0);
      case SlideDirection.fromTop:
        return const Offset(0.0, -1.0);
      case SlideDirection.fromBottom:
        return const Offset(0.0, 1.0);
      case SlideDirection.fromTopLeft:
        return const Offset(-1.0, -1.0);
      case SlideDirection.fromTopRight:
        return const Offset(1.0, -1.0);
      case SlideDirection.fromBottomLeft:
        return const Offset(-1.0, 1.0);
      case SlideDirection.fromBottomRight:
        return const Offset(1.0, 1.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _animation,
      child: widget.child,
    );
  }
}

/// The direction from which the slide animation should start.
enum SlideDirection {
  fromLeft,
  fromRight,
  fromTop,
  fromBottom,
  fromTopLeft,
  fromTopRight,
  fromBottomLeft,
  fromBottomRight,
}

/// A widget that animates a list of children sliding in sequentially.
class StaggeredSlideInAnimation extends StatefulWidget {
  /// The list of children to animate.
  final List<Widget> children;
  
  /// The direction from which the children should slide in.
  final SlideDirection direction;
  
  /// The duration of each animation.
  final Duration duration;
  
  /// The delay between each child's animation.
  final Duration staggerDelay;
  
  /// The curve of the animation.
  final Curve curve;
  
  /// The initial delay before the first animation starts.
  final Duration initialDelay;

  const StaggeredSlideInAnimation({
    super.key,
    required this.children,
    this.direction = SlideDirection.fromLeft,
    this.duration = const Duration(milliseconds: 300),
    this.staggerDelay = const Duration(milliseconds: 100),
    this.curve = Curves.easeOut,
    this.initialDelay = Duration.zero,
  });

  @override
  State<StaggeredSlideInAnimation> createState() => _StaggeredSlideInAnimationState();
}

class _StaggeredSlideInAnimationState extends State<StaggeredSlideInAnimation>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<Offset>> _animations;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      widget.children.length,
      (index) => AnimationController(
        duration: widget.duration,
        vsync: this,
      ),
    );

    _animations = _controllers.map((controller) {
      return Tween<Offset>(
        begin: _getBeginOffset(),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: controller,
        curve: widget.curve,
      ));
    }).toList();

    _startAnimations();
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  Offset _getBeginOffset() {
    switch (widget.direction) {
      case SlideDirection.fromLeft:
        return const Offset(-1.0, 0.0);
      case SlideDirection.fromRight:
        return const Offset(1.0, 0.0);
      case SlideDirection.fromTop:
        return const Offset(0.0, -1.0);
      case SlideDirection.fromBottom:
        return const Offset(0.0, 1.0);
      case SlideDirection.fromTopLeft:
        return const Offset(-1.0, -1.0);
      case SlideDirection.fromTopRight:
        return const Offset(1.0, -1.0);
      case SlideDirection.fromBottomLeft:
        return const Offset(-1.0, 1.0);
      case SlideDirection.fromBottomRight:
        return const Offset(1.0, 1.0);
    }
  }

  void _startAnimations() {
    for (int i = 0; i < _controllers.length; i++) {
      Future.delayed(
        widget.initialDelay + Duration(milliseconds: widget.staggerDelay.inMilliseconds * i),
        () {
          if (mounted) {
            _controllers[i].forward();
          }
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: widget.children.asMap().entries.map((entry) {
        final index = entry.key;
        final child = entry.value;
        return SlideTransition(
          position: _animations[index],
          child: child,
        );
      }).toList(),
    );
  }
}
