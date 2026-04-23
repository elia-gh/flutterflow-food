// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import '/custom_code/widgets/index.dart';
import '/flutter_flow/custom_functions.dart';

// Begin custom widget code – DO NOT REMOVE THE ABOVE!

// Dart & packages
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:crypto/crypto.dart';
import 'package:audio_waveforms/audio_waveforms.dart';

/// Simple audio player with a waveform, caching and theming options.
class CustomAudioPlayer extends StatefulWidget {
  const CustomAudioPlayer({
    super.key,
    this.width,
    this.height,
    required this.audioUrl,
    this.buttonColor,
    this.pauseIcon,
    this.playIcon,
    this.waveformActiveColor,
    this.waveformInactiveColor,
    this.durationFontColor,
    this.durationFontSize,
  });

  final double? width;
  final double? height;
  final String audioUrl; // URL or local path
  final Color? buttonColor;
  final Widget? pauseIcon;
  final Widget? playIcon;
  final Color? waveformActiveColor;
  final Color? waveformInactiveColor;
  final Color? durationFontColor;
  final double? durationFontSize;

  @override
  State<CustomAudioPlayer> createState() => _CustomAudioPlayerState();
}

class _CustomAudioPlayerState extends State<CustomAudioPlayer>
    with WidgetsBindingObserver {
  // Controllers
  late final PlayerController _controller;
  late final ValueNotifier<Duration> _remainingTime;

  // Subscriptions
  StreamSubscription<PlayerState>? _stateSub;
  StreamSubscription<int>? _posSub;

  // State
  Duration _audioDuration = Duration.zero;
  bool _isPlaying = false;
  bool _isLoading = true;
  String? _localPath;
  String? _error;

  // ── Lifecycle ──
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _controller = PlayerController();
    _remainingTime = ValueNotifier(Duration.zero);
    _prepare();
  }

  @override
  void didUpdateWidget(covariant CustomAudioPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.audioUrl != widget.audioUrl) {
      _controller.stopPlayer();
      _disposeStreams();
      _prepare();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused && _isPlaying) {
      _controller.pausePlayer();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _disposeStreams();
    _controller.dispose();
    _remainingTime.dispose();
    super.dispose();
  }

  // ── Networking ──
  Future<String> _downloadFile(String url) async {
    try {
      final filename = md5.convert(utf8.encode(url)).toString() + '.mp3';
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/$filename');
      if (await file.exists()) return file.path;

      final res = await http.get(Uri.parse(url));
      if (res.statusCode != 200) throw HttpException('HTTP ${res.statusCode}');
      await file.writeAsBytes(res.bodyBytes);
      return file.path;
    } on SocketException {
      throw const HttpException('No internet connection');
    }
  }

  // ── Setup ──
  Future<void> _prepare() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      String path = widget.audioUrl;
      if (path.startsWith('http')) path = await _downloadFile(path);
      _localPath = path;

      await _controller.preparePlayer(
        path: _localPath!,
        shouldExtractWaveform: true,
      );

      final maxMs = await _controller.getDuration(DurationType.max);
      if (maxMs != null) {
        _audioDuration = Duration(milliseconds: maxMs);
        _remainingTime.value = _audioDuration;
      }

      _stateSub = _controller.onPlayerStateChanged.listen(_handleState);
      _posSub = _controller.onCurrentDurationChanged.listen(_handlePos);
    } catch (e) {
      _error = e.toString();
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  // ── Handlers ──
  void _handleState(PlayerState s) {
    if (!mounted) return;
    setState(() => _isPlaying = s.isPlaying);
  }

  void _handlePos(int ms) {
    if (!mounted) return;
    final remain = _audioDuration - Duration(milliseconds: ms);
    _remainingTime.value = remain.isNegative ? Duration.zero : remain;

    if (ms >= _audioDuration.inMilliseconds && _isPlaying) {
      _controller.pausePlayer();
      _controller.seekTo(0);
      setState(() => _isPlaying = false);
    }
  }

  void _disposeStreams() {
    _stateSub?.cancel();
    _posSub?.cancel();
  }

  // ── UI helpers ──
  String _fmt(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(d.inMinutes.remainder(60))}:${two(d.inSeconds.remainder(60))}';
  }

  // ── Build ──
  @override
  Widget build(BuildContext context) {
    if (_isLoading) return const Center(child: CircularProgressIndicator());
    if (_error != null) {
      return Center(
          child: Text('Error: $_error',
              style: TextStyle(color: Colors.red.shade600)));
    }

    return Container(
      width: widget.width ?? double.infinity,
      height: widget.height ?? 60,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          // Play / pause
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: widget.buttonColor ?? Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey.shade300, width: 2),
              boxShadow: [
                BoxShadow(
                    color: Colors.grey.withOpacity(0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 2))
              ],
            ),
            child: IconButton(
              icon: _isPlaying
                  ? (widget.pauseIcon ??
                      const Icon(Icons.pause, color: Colors.black87))
                  : (widget.playIcon ??
                      const Icon(Icons.play_arrow, color: Colors.black87)),
              iconSize: 32,
              tooltip: _isPlaying ? 'Pause' : 'Play',
              onPressed: _error != null
                  ? null
                  : () => _isPlaying
                      ? _controller.pausePlayer()
                      : _controller.startPlayer(),
            ),
          ),
          const SizedBox(width: 12),
          // Waveform
          Expanded(
            child: AudioFileWaveforms(
              size: const Size(double.infinity, 40),
              playerController: _controller,
              enableSeekGesture: true,
              waveformType: WaveformType.fitWidth,
              playerWaveStyle: PlayerWaveStyle(
                fixedWaveColor:
                    widget.waveformInactiveColor ?? Colors.grey.shade300,
                liveWaveColor: widget.waveformActiveColor ?? Colors.blueAccent,
                spacing: 4,
                showSeekLine: false,
                waveThickness: 2,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Time left
          ValueListenableBuilder<Duration>(
            valueListenable: _remainingTime,
            builder: (_, v, __) => Text(
              _fmt(v),
              style: TextStyle(
                fontSize: widget.durationFontSize ?? 18,
                color: widget.durationFontColor ?? Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
