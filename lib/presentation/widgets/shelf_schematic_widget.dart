import 'package:flutter/material.dart';
import 'classic_shelf_painter.dart';

enum InputFieldType {
  width,
  height,
  depth,
  shelfCount,
  none,
}

class ShelfSchematicWidget extends StatefulWidget {
  final InputFieldType activeField;
  final int shelfCount;
  final String? widthText;
  final String? heightText;
  final String? depthText;
  // Gerçek değerler (orantı için)
  final double? widthVal;
  final double? heightVal;
  final double? depthVal;
  final double thickness; // Aynı birimde (mm veya cm)

  const ShelfSchematicWidget({
    super.key,
    required this.activeField,
    required this.shelfCount,
    this.widthText,
    this.heightText,
    this.depthText,
    this.widthVal,
    this.heightVal,
    this.depthVal,
    this.thickness = 1.8, // Default approx 18mm in cm context? Caller handles unit.
  });

  @override
  State<ShelfSchematicWidget> createState() => _ShelfSchematicWidgetState();
}

class _ShelfSchematicWidgetState extends State<ShelfSchematicWidget> {
  bool _isXRay = false;

  @override
  Widget build(BuildContext context) {
    // Default values if null
    final width = widget.widthVal ?? 60.0;
    final height = widget.heightVal ?? 100.0;
    final depth = widget.depthVal ?? 30.0;

    return Container(
      height: 320, // Increased height for 3D
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F7), // Light grey for 3D bg
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: InteractiveViewer(
              minScale: 0.5,
              maxScale: 4.0,
              child: CustomPaint(
                painter: ClassicShelfPainter(
                  width: width,
                  height: height,
                  depth: depth,
                  shelfCount: widget.shelfCount,
                  thickness: widget.thickness,
                  isXRay: _isXRay,
                ),
                child: const SizedBox.expand(),
              ),
            ),
          ),
          
          // X-Ray Toggle
          Positioned(
            top: 12,
            left: 12,
            child: ElevatedButton.icon(
              onPressed: () => setState(() => _isXRay = !_isXRay),
              icon: Icon(_isXRay ? Icons.layers_clear : Icons.layers, size: 16),
              label: Text(_isXRay ? 'Normal' : 'İskelet'),
              style: ElevatedButton.styleFrom(
                backgroundColor: _isXRay ? Colors.indigo : Colors.white,
                foregroundColor: _isXRay ? Colors.white : Colors.black87,
                elevation: 2,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          // Hints
          const Positioned(
            bottom: 12,
            right: 12,
            child: Text(
              '🔍 Yakınlaştır: Pinch',
              style: TextStyle(
                color: Colors.black26, 
                fontWeight: FontWeight.bold, 
                fontSize: 10
              ),
            ),
          ),
          
          // Overlay labels for dimensions (optional - painter handles 3D labels)
          // But we can show errors or other info here if needed.
        ],
      ),
    );
  }
}

