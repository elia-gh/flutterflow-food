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

import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' show FontFeature;

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:just_waveform/just_waveform.dart';
import 'package:just_audio/just_audio.dart';

/* ────────────────────────────────────────────────────────────────────── */

class CustomAudioPlayerV2 extends StatefulWidget {
  const CustomAudioPlayerV2({
    super.key,
    this.width,
    this.height,
    required this.audioUrl,
    this.iconColor,
    this.iconSize,
    this.waveColor,
    this.idleColor,
    this.barWidth,
    this.barGap,
    this.verticalInset, // padding top & bottom of waveform
    this.durationFontColor,
    this.buttonSize,
    this.buttonBgColor,
    this.buttonShadowColor,
    this.buttonBorderColor,
  });

  final double? width;
  final double? height;
  final String audioUrl;

  final Color? iconColor;
  final double? iconSize;
  final Color? waveColor;
  final Color? idleColor;
  final double? barWidth;
  final double? barGap;
  final double? verticalInset;
  final Color? durationFontColor;
  final double? buttonSize;
  final Color? buttonBgColor;
  final Color? buttonShadowColor;
  final Color? buttonBorderColor;

  @override
  State<CustomAudioPlayerV2> createState() => _CustomAudioPlayerV2State();
}

/* ────────────────────────────────────────────────────────────────────── */

class _CustomAudioPlayerV2State extends State<CustomAudioPlayerV2>
    with WidgetsBindingObserver {
  /* ── shared caches ─────────────────────────────────────────────── */
  static final Map<String, Waveform> _waveCache = {};
  static final Map<String, File> _fileCache = {}; // downloaded audio

  static _CustomAudioPlayerV2State? _currentlyPlaying;

  final _progress = StreamController<WaveformProgress>();
  final _player = AudioPlayer();

  StreamSubscription<Duration>? _posSub;
  StreamSubscription<PlayerState>? _stateSub;

  Waveform? _waveform;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;
  bool _downloading = false;

  /* defaults */
  static const _dIconColor = Color(0xFF343330);
  static const _dIconSize = 14.0;
  static const _dWaveColor = Color(0xFF6DAAFB);
  static const _dIdleColor = Color(0xFF6C85A4);
  static const _dBarWidth = 3.0;
  static const _dBarGap = 4.0;
  static const _dInset = 4.0;
  static const _dDurationColor = Color(0xFF182248);

  static const _dBtnBg = Color(0x33000000);
  static const _dBtnShadow = Color(0xB3DAE5ED);
  static const _dBtnBorder = Color(0xFFDAE5ED);

  /* ── init & BG pause ───────────────────────────────────────────── */
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _prepare();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState s) {
    if (s == AppLifecycleState.paused || s == AppLifecycleState.inactive) {
      _player.pause();
    }
  }

  /* ── download / caching / extraction ───────────────────────────── */
  Future<void> _prepare() async {
    /* 1. instant hit from in‑memory cache */
    if (_waveCache.containsKey(widget.audioUrl)) {
      _waveform = _waveCache[widget.audioUrl];
      setState(() {}); // show bars immediately
    }

    /* 2. ensure local audio file (mp3) */
    File localFile;
    if (_fileCache.containsKey(widget.audioUrl)) {
      localFile = _fileCache[widget.audioUrl]!;
    } else {
      final tmpDir = await getTemporaryDirectory();
      localFile = File(p.join(tmpDir.path, p.basename(widget.audioUrl)));

      if (!await localFile.exists()) {
        if (widget.audioUrl.startsWith('http')) {
          setState(() => _downloading = true);
          final resp = await HttpClient().getUrl(Uri.parse(widget.audioUrl));
          final bytes = await (await resp.close())
              .fold<List<int>>([], (p, d) => p..addAll(d));
          await localFile.writeAsBytes(bytes);
          setState(() => _downloading = false);
        } else {
          await File(widget.audioUrl).copy(localFile.path);
        }
      }
      _fileCache[widget.audioUrl] = localFile;
    }

    /* 3. load audio into player */
    _duration = (await _player.setFilePath(localFile.path)) ?? Duration.zero;
    _posSub = _player.positionStream.listen((p) {
      if (mounted) setState(() => _position = p);
    });
    _stateSub = _player.playerStateStream.listen((st) async {
      if (st.processingState == ProcessingState.completed) {
        await _player.seek(Duration.zero);
        await _player.pause();
        if (_currentlyPlaying == this) _currentlyPlaying = null;
        if (mounted) setState(() => _position = Duration.zero);
      }
    });

    /* 4. waveform: disk cache or extract once */
    final waveFile = File(p.setExtension(localFile.path, '.wave'));
    if (await waveFile.exists()) {
      // ---------- load cached waveform ----------
      final wf = await JustWaveform.parse(waveFile); // positional arg, await
      _waveCache[widget.audioUrl] = wf; // RAM cache
      if (mounted) setState(() => _waveform = wf); // show bars instantly
    } else {
      // ---------- first‑time extraction ----------
      JustWaveform.extract(
        audioInFile: localFile,
        waveOutFile: waveFile,
      ).listen((prog) {
        _progress.add(prog); // optional UI progress
        if (prog.waveform != null) {
          _waveCache[widget.audioUrl] = prog.waveform!;
          if (mounted) setState(() => _waveform = prog.waveform);
        }
      }).onError(_progress.addError);
    }
  }

  @override
  void dispose() {
    if (_currentlyPlaying == this) _currentlyPlaying = null;
    WidgetsBinding.instance.removeObserver(this);
    _posSub?.cancel();
    _stateSub?.cancel();
    _progress.close();
    _player.dispose();
    super.dispose();
  }

  /* ───────────────────────── UI ──────────────────────────────────── */

  @override
  Widget build(BuildContext ctx) {
    final iconColor = widget.iconColor ?? _dIconColor;
    final iconSize = widget.iconSize ?? _dIconSize;
    final activeWaveColor = widget.waveColor ?? _dWaveColor;
    final idleWaveColor = widget.idleColor ?? _dIdleColor;
    final barWidth = widget.barWidth ?? _dBarWidth;
    final barGap = widget.barGap ?? _dBarGap;

    final verticalInset = widget.verticalInset ?? _dInset;
    final durationTextColor = widget.durationFontColor ?? _dDurationColor;

    final buttonBgColor = widget.buttonBgColor ?? _dBtnBg;
    final buttonShadowColor = widget.buttonShadowColor ?? _dBtnShadow;
    final buttonBorderColor = widget.buttonBorderColor ?? _dBtnBorder;

    /* ── build tree ── */
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _iconButton(
            iconColor,
            iconSize,
            buttonBgColor,
            buttonShadowColor,
            buttonBorderColor,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _waveView(
              activeWaveColor,
              idleWaveColor,
              barWidth,
              barGap,
              verticalInset,
            ),
          ),
          const SizedBox(width: 12),
          _timer(durationTextColor),
        ],
      ),
    );
  }

  /* ---- icon button -------------------------------------------------- */
  Widget _iconButton(
      Color icColor, double icSize, Color bg, Color shad, Color brd) {
    // pick diameter: explicit buttonSize > widget.height > legacy formula
    final double diameter = widget.buttonSize ??
        (widget.height != null && widget.height! > 0
            ? widget.height!
            : icSize + 16);

    if (_downloading) {
      return _btnShell(
          bg,
          shad,
          brd,
          diameter,
          icSize,
          const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2)));
    }

    if (_waveform == null) {
      return _btnShell(bg, shad, brd, diameter, icSize,
          Icon(Icons.graphic_eq, color: icColor, size: icSize));
    }

    return GestureDetector(
      onTap: _toggle,
      child: _btnShell(
          bg,
          shad,
          brd,
          diameter,
          icSize,
          Icon(_player.playing ? Icons.pause_rounded : Icons.play_arrow_rounded,
              color: icColor, size: icSize)),
    );
  }

  Widget _btnShell(Color bg, Color shad, Color brd, double diameter,
      double iconSize, Widget child) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
          border: Border.all(color: brd, width: 1), shape: BoxShape.circle),
      child: Container(
        width: diameter,
        height: diameter,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: bg,
          boxShadow: [
            BoxShadow(color: shad, blurRadius: 4, offset: Offset(2, 2))
          ],
        ),
        child: child,
      ),
    );
  }

  /* ---- waveform view ----------------------------------------------- */
  Widget _waveView(
      Color played, Color idle, double w, double gap, double inset) {
    if (_waveform == null) return const LinearProgressIndicator();
    final prog = _duration.inMilliseconds == 0
        ? 0.0
        : _position.inMilliseconds / _duration.inMilliseconds;

    return LayoutBuilder(
      builder: (_, cons) => GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTapDown: (d) => _seek(d.localPosition.dx, cons.maxWidth),
        onHorizontalDragUpdate: (d) => _seek(d.localPosition.dx, cons.maxWidth),
        child: CustomPaint(
          size: Size(cons.maxWidth, 60),
          painter: _MirrorSoftPainter(
            waveform: _waveform!,
            playedColor: played,
            idleColor: idle,
            playedFrac: prog.clamp(0.0, 1.0),
            barWidth: w,
            barGap: gap,
            inset: inset,
          ),
        ),
      ),
    );
  }

  /* ---- timer -------------------------------------------------------- */
  Widget _timer(Color c) {
    final rem = _duration - _position;
    final mm = rem.inMinutes.remainder(60).toString().padLeft(2, '0');
    final ss = rem.inSeconds.remainder(60).toString().padLeft(2, '0');
    return Text('$mm:$ss',
        style: TextStyle(
            fontFeatures: [const FontFeature.tabularFigures()],
            color: c,
            fontSize: 14));
  }

  /* ---- helpers ------------------------------------------------------ */
  void _seek(double x, double w) {
    if (_duration == Duration.zero) return;
    final frac = (x / w).clamp(0.0, 1.0);
    final pos = _duration * frac;
    _player.seek(pos);
    setState(() => _position = pos);
  }

  Future<void> _toggle() async {
    if (_player.playing) {
      await _player.pause();
      if (_currentlyPlaying == this) _currentlyPlaying = null;
    } else {
      if (_currentlyPlaying != null && _currentlyPlaying != this) {
        await _currentlyPlaying!._player.pause();
      }
      _currentlyPlaying = this;
      await _player.play();
    }
    setState(() {});
  }
}

/* ─── Painter: mirrored + eased envelope with inset ────────────────── */

class _MirrorSoftPainter extends CustomPainter {
  _MirrorSoftPainter({
    required this.waveform,
    required this.playedColor,
    required this.idleColor,
    required this.playedFrac,
    required this.barWidth,
    required this.barGap,
    required this.inset,
  })  : _played = Paint()
          ..color = playedColor
          ..strokeWidth = barWidth
          ..strokeCap = StrokeCap.round,
        _idle = Paint()
          ..color = idleColor
          ..strokeWidth = barWidth
          ..strokeCap = StrokeCap.round;

  final Waveform waveform;
  final Color playedColor;
  final Color idleColor;
  final double playedFrac;
  final double barWidth;
  final double barGap;
  final double inset;
  final Paint _played;
  final Paint _idle;

  @override
  void paint(Canvas c, Size s) {
    final usableH = (s.height - inset * 2).clamp(0.0, s.height);
    final midY = s.height / 2;
    final totalPx = waveform.positionToPixel(waveform.duration).toInt();
    final pxPer = totalPx / s.width;
    final playedX = s.width * playedFrac;

    for (double x = 0; x <= s.width; x += barGap) {
      final wavePx = x * pxPer;
      if (wavePx >= totalPx) break;

      final rawAmp = waveform.getPixelMax(wavePx.toInt()).abs() / 32768.0;
      final eased = math.pow(rawAmp, 0.8).toDouble();
      final halfH = eased * (usableH / 2);

      final paint = x <= playedX ? _played : _idle;
      c.drawLine(Offset(x, midY - halfH), Offset(x, midY + halfH), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _MirrorSoftPainter o) =>
      waveform != o.waveform ||
      playedFrac != o.playedFrac ||
      barWidth != o.barWidth ||
      barGap != o.barGap ||
      inset != o.inset ||
      playedColor != o.playedColor ||
      idleColor != o.idleColor;
}
