import 'package:flutter/material.dart';
import 'dart:async';
import '../widgets/waveform_visualizer.dart';

class TodolistCreateVoicePage extends StatefulWidget {
  const TodolistCreateVoicePage({super.key});

  @override
  State<TodolistCreateVoicePage> createState() => _TodolistCreateVoicePageState();
}

class _TodolistCreateVoicePageState extends State<TodolistCreateVoicePage> {
  bool _isRecording = false;
  bool _isPlaying = false;
  bool _hasRecorded = false;
  Timer? _dummyPlayTimer;

  @override
  void dispose() {
    _dummyPlayTimer?.cancel();
    super.dispose();
  }

  void _startRecording() {
    setState(() {
      _isRecording = true;
      _hasRecorded = false;
    });
  }

  void _stopRecording() {
    setState(() {
      _isRecording = false;
      _hasRecorded = true;
    });
  }

  void _playAudio() {
    if (_isPlaying) {
      _dummyPlayTimer?.cancel();
      setState(() => _isPlaying = false);
    } else {
      setState(() => _isPlaying = true);
      // Simulate audio playing for 4 seconds then stopping automatically
      _dummyPlayTimer = Timer(const Duration(seconds: 4), () {
        if (mounted) {
          setState(() => _isPlaying = false);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F5F4),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  Column(
                    children: const [
                      Text('Create New Task', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      Text('Let AI handle the details', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    child: PopupMenuButton<String>(
                      icon: const Icon(Icons.more_vert, color: Colors.black),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      offset: const Offset(0, 48),
                      onSelected: (value) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('$value selected'),
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            margin: const EdgeInsets.all(16),
                          ),
                        );
                      },
                      itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                        const PopupMenuItem<String>(
                          value: 'Settings',
                          child: Row(
                            children: [
                              Icon(Icons.settings, size: 20),
                              SizedBox(width: 12),
                              Text('Voice Settings'),
                            ],
                          ),
                        ),
                        const PopupMenuItem<String>(
                          value: 'Language',
                          child: Row(
                            children: [
                              Icon(Icons.language, size: 20),
                              SizedBox(width: 12),
                              Text('Change Language'),
                            ],
                          ),
                        ),
                        const PopupMenuDivider(),
                        const PopupMenuItem<String>(
                          value: 'Help',
                          child: Row(
                            children: [
                              Icon(Icons.help_outline, size: 20),
                              SizedBox(width: 12),
                              Text('Help & Tips'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 60),
              const Text('Hey, Alexandra!', style: TextStyle(color: Colors.grey, fontSize: 18, fontStyle: FontStyle.italic)),
              const SizedBox(height: 16),
              
              // Dynamic Title based on state
              Text(
                _isRecording 
                    ? 'Listening...'
                    : _hasRecorded 
                        ? 'Task captured\nsuccessfully!'
                        : 'Describe what you\nneed to do...',
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 28, height: 1.2),
              ),
              
              const Spacer(),
              
              // Dummy translation text appears after recording
              if (_hasRecorded)
                const Text(
                  'Attend weekly team meeting tomorrow\nmorning with John and Alice',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                )
              else
                const SizedBox(height: 48), // maintain spacing

              const SizedBox(height: 40),
              
              // Animated Waveform (now driven by pure random visualizer)
              SizedBox(
                height: 80,
                child: WaveformVisualizer(
                  isRecording: _isRecording,
                  isPlaying: _isPlaying,
                ),
              ),
              
              const SizedBox(height: 60),
              
              // Controls Row
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (_hasRecorded) ...[
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _hasRecorded = false;
                        });
                      },
                      child: const CircleAvatar(
                        backgroundColor: Colors.white,
                        radius: 24,
                        child: Icon(Icons.refresh, color: Colors.black54),
                      ),
                    ),
                    const SizedBox(width: 24),
                    GestureDetector(
                      onTap: _playAudio,
                      child: CircleAvatar(
                        backgroundColor: const Color(0xFF90B582),
                        radius: 32,
                        child: Icon(_isPlaying ? Icons.stop : Icons.play_arrow, color: Colors.white, size: 32),
                      ),
                    ),
                  ] else ...[
                    GestureDetector(
                      onTap: _isRecording ? _stopRecording : _startRecording,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _isRecording ? const Color(0xFFE57373) : const Color(0xFF90B582),
                        ),
                        child: Icon(
                          _isRecording ? Icons.stop : Icons.mic, 
                          color: Colors.white, 
                          size: 32
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
