import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

Future<String?> positionProfilePhoto(BuildContext context, String sourcePath) {
  return Navigator.of(context).push<String>(
    MaterialPageRoute(
      builder: (_) => _PhotoPositionPage(sourcePath: sourcePath),
      fullscreenDialog: true,
    ),
  );
}

class _PhotoPositionPage extends StatefulWidget {
  const _PhotoPositionPage({required this.sourcePath});
  final String sourcePath;
  @override
  State<_PhotoPositionPage> createState() => _PhotoPositionPageState();
}

class _PhotoPositionPageState extends State<_PhotoPositionPage> {
  static const double _side = 300;
  final GlobalKey _captureKey = GlobalKey();
  Offset _offset = Offset.zero;
  double _scale = 1.15;
  double _startScale = 1.15;
  Offset _startOffset = Offset.zero;
  Offset _startFocal = Offset.zero;
  bool _saving = false;

  Offset _clampOffset(Offset value, double scale) {
    final maxOffset = _side * (scale - 1) / 2;
    return Offset(
      value.dx.clamp(-maxOffset, maxOffset).toDouble(),
      value.dy.clamp(-maxOffset, maxOffset).toDouble(),
    );
  }

  void _start(ScaleStartDetails details) {
    _startScale = _scale;
    _startOffset = _offset;
    _startFocal = details.localFocalPoint;
  }

  void _update(ScaleUpdateDetails details) {
    final newScale = (_startScale * details.scale).clamp(1.0, 5.0).toDouble();
    // Translate by the focal point movement for one-finger drag,
    // and preserve the pinch focal point when zooming.
    final delta = details.localFocalPoint - _startFocal;
    final center = const Offset(_side / 2, _side / 2);
    final focalFromCenter = _startFocal - center;
    final zoomRatio = newScale / _startScale;
    final proposed =
        _startOffset * zoomRatio + focalFromCenter * (1 - zoomRatio) + delta;
    setState(() {
      _scale = newScale;
      _offset = _clampOffset(proposed, newScale);
    });
  }

  void _setZoom(double zoom) {
    final next = zoom.clamp(1.0, 5.0).toDouble();
    setState(() {
      _scale = next;
      _offset = _clampOffset(_offset, next);
    });
  }

  void _reset() {
    setState(() {
      _scale = 1.15;
      _offset = Offset.zero;
    });
  }

  Future<void> _save() async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      await WidgetsBinding.instance.endOfFrame;
      final boundary =
          _captureKey.currentContext?.findRenderObject()
              as RenderRepaintBoundary?;
      if (boundary == null) throw StateError('Photo preview is not ready.');
      final image = await boundary.toImage(pixelRatio: 2);
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      if (data == null) throw StateError('Unable to export the photo.');
      final output = File(
        '${Directory.systemTemp.path}/tourist_guide_profile_${DateTime.now().microsecondsSinceEpoch}.png',
      );
      await output.writeAsBytes(data.buffer.asUint8List(), flush: true);
      if (mounted) Navigator.of(context).pop(output.path);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Could not save photo: $e')));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0E2424),
      appBar: AppBar(
        title: const Text('Position Profile Photo'),
        backgroundColor: const Color(0xFF0E2424),
        foregroundColor: Colors.white,
        actions: [
          TextButton(
            onPressed: _saving ? null : _reset,
            child: const Text('Reset', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Move and zoom your photo',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Drag with one finger • Pinch with two fingers',
              style: TextStyle(color: Color(0xFFBCD4D2)),
            ),
            const SizedBox(height: 24),
            Center(
              child: SizedBox(
                width: _side,
                height: _side,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    RepaintBoundary(
                      key: _captureKey,
                      child: ClipRect(
                        child: Transform.translate(
                          offset: _offset,
                          child: Transform.scale(
                            scale: _scale,
                            child: Image.file(
                              File(widget.sourcePath),
                              width: _side,
                              height: _side,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ),
                    // This is the crop guide, not the gesture target.
                    IgnorePointer(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                        ),
                      ),
                    ),
                    // Explicit full-area touch target above the image and guide.
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onScaleStart: _start,
                      onScaleUpdate: _update,
                      child: const SizedBox.expand(),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Position your face inside the white circle',
              style: TextStyle(color: Color(0xFFBCD4D2), fontSize: 12),
            ),
            const SizedBox(height: 18),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  IconButton(
                    tooltip: 'Zoom out',
                    onPressed: _saving ? null : () => _setZoom(_scale - 0.2),
                    icon: const Icon(
                      Icons.remove_circle_outline,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  Expanded(
                    child: Slider(
                      value: _scale.clamp(1.0, 5.0).toDouble(),
                      min: 1.0,
                      max: 5.0,
                      divisions: 40,
                      activeColor: const Color(0xFFF46627),
                      inactiveColor: const Color(0xFF527171),
                      onChanged: _saving ? null : _setZoom,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Zoom in',
                    onPressed: _saving ? null : () => _setZoom(_scale + 0.2),
                    icon: const Icon(
                      Icons.add_circle_outline,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              'Zoom ${(_scale * 100).round()}%',
              style: const TextStyle(color: Color(0xFFBCD4D2), fontSize: 12),
            ),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton(
                  onPressed: _saving ? null : _save,
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF006367),
                  ),
                  child:
                      _saving
                          ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          )
                          : const Text('Use This Photo'),
                ),
              ),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: _saving ? null : () => Navigator.of(context).pop(),
              child: const Text(
                'Cancel',
                style: TextStyle(color: Colors.white70),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
