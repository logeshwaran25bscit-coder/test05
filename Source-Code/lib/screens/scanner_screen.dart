import 'dart:async';

import 'package:camera/camera.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/color_catalog.dart';
import '../models/color_entry.dart';
import '../services/collection_store.dart';
import 'color_detail_screen.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key, required this.store, required this.isActive});

  final CollectionStore store;
  final bool isActive;

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  CameraController? _controller;
  Color? _sampledColor;
  ColorEntry? _matchedEntry;
  String? _cameraError;
  bool _loading = false;
  bool _samplingUnavailable = false;
  int _cameraGeneration = 0;
  DateTime _lastSample = DateTime.fromMillisecondsSinceEpoch(0);
  final _hexController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.isActive) unawaited(_initializeCamera());
  }

  @override
  void didUpdateWidget(covariant ScannerScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive && !oldWidget.isActive) {
      unawaited(_initializeCamera());
    } else if (!widget.isActive && oldWidget.isActive) {
      _cameraGeneration++;
      setState(() => _loading = false);
      unawaited(_releaseCamera());
    }
  }

  @override
  void dispose() {
    _cameraGeneration++;
    _hexController.dispose();
    unawaited(_releaseCamera());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 950),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                'Live color scanner',
                style: Theme.of(context).textTheme.headlineMedium
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 6),
              const Text(
                'Point your camera at a color. The center sample is matched to the encyclopedia.',
              ),
              const SizedBox(height: 18),
              ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: AspectRatio(
                  aspectRatio: controller?.value.isInitialized == true
                      ? controller!.value.aspectRatio
                      : 4 / 3,
                  child: controller?.value.isInitialized == true
                      ? Stack(
                          fit: StackFit.expand,
                          children: [
                            CameraPreview(controller!),
                            Center(
                              child: Container(
                                width: 70,
                                height: 70,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 3,
                                  ),
                                  borderRadius: BorderRadius.circular(16),
                                  color: Colors.black.withValues(alpha: 0.12),
                                ),
                                child: const Icon(
                                  Icons.center_focus_strong,
                                  color: Colors.white,
                                  size: 34,
                                ),
                              ),
                            ),
                            Positioned(
                              left: 14,
                              bottom: 14,
                              child: _CameraStatus(
                                label: _samplingUnavailable
                                    ? 'Preview active · sample unavailable'
                                    : 'Live sampling',
                                color: _sampledColor,
                              ),
                            ),
                          ],
                        )
                      : _CameraPlaceholder(
                          loading: _loading,
                          error: _cameraError,
                          onRetry: widget.isActive ? _initializeCamera : null,
                        ),
                ),
              ),
              if (_matchedEntry != null) ...[
                const SizedBox(height: 18),
                _ScannedColorCard(
                  color: _sampledColor!,
                  entry: _matchedEntry!,
                  onOpen: () => _openEntry(_matchedEntry!),
                ),
              ],
              if (_samplingUnavailable || _cameraError != null) ...[
                const SizedBox(height: 18),
                Text(
                  'You can also enter a HEX value to explore its closest encyclopedia color.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _hexController,
                        textCapitalization: TextCapitalization.characters,
                        decoration: const InputDecoration(
                          labelText: 'HEX color',
                          hintText: '#7556D9',
                        ),
                        onSubmitted: (_) => _matchManualColor(),
                      ),
                    ),
                    const SizedBox(width: 10),
                    IconButton.filledTonal(
                      tooltip: 'Find color',
                      onPressed: _matchManualColor,
                      icon: const Icon(Icons.search),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _initializeCamera() async {
    if (!widget.isActive || _loading) return;
    final generation = ++_cameraGeneration;
    CameraController? controller;
    setState(() {
      _loading = true;
      _cameraError = null;
      _samplingUnavailable = false;
    });
    try {
      final cameras = await availableCameras();
      if (!_isCurrentCameraRequest(generation)) {
        return;
      }
      if (cameras.isEmpty) {
        throw StateError('No camera is available on this device.');
      }
      final selected = cameras.firstWhere(
        (camera) => camera.lensDirection == CameraLensDirection.back,
        orElse: () => cameras.first,
      );
      controller = CameraController(
        selected,
        ResolutionPreset.medium,
        enableAudio: false,
      );
      _controller = controller;
      await controller.initialize();
      if (!_isCurrentCameraRequest(generation)) {
        await _releaseCamera(controller);
        return;
      }
      await controller.startImageStream(_sampleFrame);
      if (!_isCurrentCameraRequest(generation)) {
        await _releaseCamera(controller);
        return;
      }
      if (mounted) setState(() => _loading = false);
    } on CameraException catch (error) {
      if (controller != null) await _releaseCamera(controller);
      if (!_isCurrentCameraRequest(generation)) return;
      setState(() {
        _loading = false;
        _cameraError =
            'Camera unavailable: ${error.description ?? error.code}.';
      });
    } on PlatformException catch (error) {
      if (controller != null) await _releaseCamera(controller);
      if (!_isCurrentCameraRequest(generation)) return;
      setState(() {
        _loading = false;
        _cameraError = 'Camera access failed: ${error.message ?? error.code}.';
      });
    } on MissingPluginException {
      if (controller != null) await _releaseCamera(controller);
      if (!_isCurrentCameraRequest(generation)) return;
      setState(() {
        _loading = false;
        _cameraError =
            'Live camera scanning is not supported on this platform.';
      });
    } on StateError catch (error) {
      if (!_isCurrentCameraRequest(generation)) return;
      setState(() {
        _loading = false;
        _cameraError = error.message.toString();
      });
    }
  }

  void _sampleFrame(CameraImage image) {
    final now = DateTime.now();
    if (now.difference(_lastSample).inMilliseconds < 180) return;
    _lastSample = now;
    final color = _centerPixel(image);
    if (color == null) {
      if (!_samplingUnavailable && mounted) {
        setState(() => _samplingUnavailable = true);
      }
      return;
    }
    final match = closestColorEntry(color);
    if (!mounted) return;
    setState(() {
      _samplingUnavailable = false;
      _sampledColor = color;
      _matchedEntry = match;
    });
  }

  Color? _centerPixel(CameraImage image) {
    final x = image.width ~/ 2;
    final y = image.height ~/ 2;
    if (image.format.group == ImageFormatGroup.bgra8888 &&
        image.planes.isNotEmpty) {
      final plane = image.planes.first;
      final offset = y * plane.bytesPerRow + x * (plane.bytesPerPixel ?? 4);
      if (offset + 2 >= plane.bytes.length) return null;
      return Color.fromARGB(
        255,
        plane.bytes[offset + 2],
        plane.bytes[offset + 1],
        plane.bytes[offset],
      );
    }
    if (image.format.group == ImageFormatGroup.yuv420 &&
        image.planes.length >= 3) {
      final yPlane = image.planes[0];
      final uPlane = image.planes[1];
      final vPlane = image.planes[2];
      final yIndex = y * yPlane.bytesPerRow + x * (yPlane.bytesPerPixel ?? 1);
      final uvX = x ~/ 2;
      final uvY = y ~/ 2;
      final uIndex =
          uvY * uPlane.bytesPerRow + uvX * (uPlane.bytesPerPixel ?? 1);
      final vIndex =
          uvY * vPlane.bytesPerRow + uvX * (vPlane.bytesPerPixel ?? 1);
      if (yIndex >= yPlane.bytes.length ||
          uIndex >= uPlane.bytes.length ||
          vIndex >= vPlane.bytes.length) {
        return null;
      }
      final luminance = yPlane.bytes[yIndex].toDouble();
      final u = uPlane.bytes[uIndex].toDouble() - 128;
      final v = vPlane.bytes[vIndex].toDouble() - 128;
      final r = (luminance + 1.402 * v).round().clamp(0, 255).toInt();
      final g = (luminance - 0.344136 * u - 0.714136 * v)
          .round()
          .clamp(0, 255)
          .toInt();
      final b = (luminance + 1.772 * u).round().clamp(0, 255).toInt();
      return Color.fromARGB(255, r, g, b);
    }
    return null;
  }

  void _matchManualColor() {
    try {
      final color = colorFromHex(_hexController.text);
      final match = closestColorEntry(color);
      setState(() {
        _sampledColor = color;
        _matchedEntry = match;
      });
    } on FormatException catch (error) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.message)));
    }
  }

  bool _isCurrentCameraRequest(int generation) =>
      mounted && widget.isActive && generation == _cameraGeneration;

  Future<void> _releaseCamera([CameraController? expected]) async {
    final controller = _controller;
    if (expected != null && !identical(controller, expected)) return;
    _controller = null;
    if (controller == null) return;
    if (controller.value.isStreamingImages) await controller.stopImageStream();
    await controller.dispose();
  }

  void _openEntry(ColorEntry entry) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ColorDetailScreen(entry: entry, store: widget.store),
      ),
    );
  }
}

class _CameraPlaceholder extends StatelessWidget {
  const _CameraPlaceholder({
    required this.loading,
    required this.error,
    required this.onRetry,
  });

  final bool loading;
  final String? error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Theme.of(context).colorScheme.primaryContainer,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (loading)
                const CircularProgressIndicator()
              else
                Icon(
                  Icons.camera_alt_outlined,
                  size: 42,
                  color: Theme.of(context).colorScheme.primary,
                ),
              const SizedBox(height: 14),
              Text(
                loading
                    ? 'Starting camera...'
                    : error ?? 'Camera preview will appear here.',
                textAlign: TextAlign.center,
              ),
              if (!loading && onRetry != null) ...[
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: onRetry,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Try camera again'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _CameraStatus extends StatelessWidget {
  const _CameraStatus({required this.label, required this.color});

  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.64),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (color != null) ...[
              CircleAvatar(radius: 7, backgroundColor: color),
              const SizedBox(width: 8),
            ],
            Text(
              label,
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScannedColorCard extends StatelessWidget {
  const _ScannedColorCard({
    required this.color,
    required this.entry,
    required this.onOpen,
  });

  final Color color;
  final ColorEntry entry;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final hex = hexFromColor(color);
    return Card(
      child: ListTile(
        onTap: onOpen,
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        leading: CircleAvatar(backgroundColor: color, radius: 27),
        title: Text(
          '$hex · ${entry.name}',
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text('Closest encyclopedia color · ${entry.family}'),
        trailing: const Icon(Icons.arrow_forward),
      ),
    );
  }
}
