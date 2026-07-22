import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class WaveformVisualizer extends StatefulWidget {
  final bool isRecording;
  final bool isPlaying;
  
  const WaveformVisualizer({
    super.key, 
    required this.isRecording,
    required this.isPlaying,
  });

  @override
  State<WaveformVisualizer> createState() => _WaveformVisualizerState();
}

class _WaveformVisualizerState extends State<WaveformVisualizer> {
  final int barCount = 30;
  late List<double> heights;
  Timer? _timer;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _initHeights();
  }

  void _initHeights() {
    // Generate initial static waveform resembling a voice pattern
    heights = List.generate(barCount, (index) {
      double centerDist = (barCount / 2 - index).abs();
      double baseHeight = 40.0 - (centerDist * 1.5);
      return max(10.0, baseHeight + _random.nextDouble() * 10);
    });
  }

  @override
  void didUpdateWidget(WaveformVisualizer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isRecording && !oldWidget.isRecording) {
      _startRecordingAnimation();
    } else if (!widget.isRecording && oldWidget.isRecording) {
      _stopAnimation();
    }

    if (widget.isPlaying && !oldWidget.isPlaying) {
      _startPlayingAnimation();
    } else if (!widget.isPlaying && oldWidget.isPlaying) {
      _stopAnimation();
    }
  }

  void _startRecordingAnimation() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      setState(() {
        for (int i = 0; i < barCount; i++) {
          // Simulate audio amplitude bouncing
          double centerDist = (barCount / 2 - i).abs();
          double maxH = 60.0 - (centerDist * 1.5);
          maxH = max(10.0, maxH);
          
          double target = maxH * (0.3 + _random.nextDouble() * 0.7);
          // Lerp for smoothness
          heights[i] = heights[i] + (target - heights[i]) * 0.4;
        }
      });
    });
  }

  void _startPlayingAnimation() {
    _timer?.cancel();
    int step = 0;
    _timer = Timer.periodic(const Duration(milliseconds: 50), (timer) {
      setState(() {
        step++;
        for (int i = 0; i < barCount; i++) {
          double centerDist = (barCount / 2 - i).abs();
          double maxH = 40.0 - (centerDist * 1.5);
          maxH = max(10.0, maxH);
          
          // Sine wave animation passing through
          double wave = sin((step * 0.2) + (i * 0.5)) * 10;
          heights[i] = maxH + wave;
        }
      });
    });
  }

  void _stopAnimation() {
    _timer?.cancel();
    // Keep the last state frozen, just slightly smooth it out to static
    setState(() {
      for (int i = 0; i < barCount; i++) {
        heights[i] = max(10.0, heights[i] * 0.8);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(barCount, (index) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          margin: const EdgeInsets.symmetric(horizontal: 2),
          width: 4,
          height: heights[index],
          decoration: BoxDecoration(
            color: const Color(0xFF90B582).withOpacity(widget.isRecording ? 1.0 : 0.6),
            borderRadius: BorderRadius.circular(2),
          ),
        );
      }),
    );
  }
}
