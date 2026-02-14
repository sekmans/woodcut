import 'package:ar_flutter_holi/datatypes/config_planedetection.dart';
import 'package:ar_flutter_holi/datatypes/hittest_result_types.dart';
import 'package:ar_flutter_holi/datatypes/node_types.dart';
import 'package:ar_flutter_holi/managers/ar_anchor_manager.dart';
import 'package:ar_flutter_holi/managers/ar_location_manager.dart';
import 'package:ar_flutter_holi/managers/ar_object_manager.dart';
import 'package:ar_flutter_holi/managers/ar_session_manager.dart';
import 'package:ar_flutter_holi/models/ar_anchor.dart';
import 'package:ar_flutter_holi/models/ar_hittest_result.dart';
import 'package:ar_flutter_holi/models/ar_node.dart';
import 'package:ar_flutter_holi/widgets/ar_view.dart';
import 'package:flutter/material.dart';
import 'package:vector_math/vector_math_64.dart' as vector;
import '../../domain/models/lumber_material.dart';

class DeskARScreen extends StatefulWidget {
  final Map<String, double> dimensions;
  final LumberMaterial topMaterial;
  final LumberMaterial legMaterial;
  final double topThickness;

  const DeskARScreen({
    super.key,
    required this.dimensions,
    required this.topMaterial,
    required this.legMaterial,
    required this.topThickness,
  });

  @override
  State<DeskARScreen> createState() => _DeskARScreenState();
}

class _DeskARScreenState extends State<DeskARScreen> {
  ARSessionManager? arSessionManager;
  ARObjectManager? arObjectManager;
  ARAnchorManager? arAnchorManager;

  List<ARNode> nodes = [];
  List<ARAnchor> anchors = [];
  bool _deskPlaced = false;

  // Use direct web URL instead of local file to avoid Android path/permission issues
  static const String _webModelUrl = 
      'https://raw.githubusercontent.com/KhronosGroup/glTF-Sample-Models/main/2.0/Box/glTF-Binary/Box.glb';

  // AR display scale factor (0.8 = 20% smaller for better visibility)
  static const double _arDisplayScale = 0.8;

  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    debugPrint("[AR] Using web model URL: $_webModelUrl");
  }

  void _setError(String msg) {
    debugPrint("[AR ERROR] $msg");
    setState(() {
      _errorMessage = msg;
    });
  }

  @override
  void dispose() {
    arSessionManager?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Masa Yerleştirme (AR)')),
      body: Stack(
        children: [
          ARView(
            onARViewCreated: onARViewCreated,
            planeDetectionConfig: PlaneDetectionConfig.horizontalAndVertical,
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _errorMessage != null
                      ? 'Hata: $_errorMessage'
                      : (!_deskPlaced 
                          ? 'Zemini algılamak için telefonu hareket ettirin.\nNoktalar görününce ekrana dokunun.'
                          : 'Masa yerleştirildi! Reset ile temizleyebilirsiniz.'),
                  style: const TextStyle(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
          if (_deskPlaced)
            Positioned(
              top: 20,
              right: 20,
              child: IconButton(
                onPressed: _resetAR,
                icon: const Icon(Icons.refresh, color: Colors.white, size: 30),
                tooltip: 'Sıfırla',
              ),
            )
        ],
      ),
    );
  }

  void onARViewCreated(
    ARSessionManager arSessionManager, 
    ARObjectManager arObjectManager, 
    ARAnchorManager arAnchorManager, 
    ARLocationManager arLocationManager
  ) {
    this.arSessionManager = arSessionManager;
    this.arObjectManager = arObjectManager;
    this.arAnchorManager = arAnchorManager;

    this.arSessionManager!.onInitialize(
      showFeaturePoints: true,
      showPlanes: true,
      handlePans: true,
      handleRotation: true,
    );
    this.arObjectManager!.onInitialize();

    this.arSessionManager!.onPlaneOrPointTap = onPlaneOrPointTap;
  }

  Future<void> onPlaneOrPointTap(List<ARHitTestResult> hitTestResults) async {
    // Prevent duplicate desk placement
    if (_deskPlaced) {
      debugPrint("[AR] Desk already placed, ignoring tap");
      return;
    }
    
    // Set flag immediately to prevent double-taps
    setState(() {
      _deskPlaced = true;
    });
    
    try {
      // Find the first plane hit
      var singleHitTestResult = hitTestResults.firstWhere(
        (hitTestResult) => hitTestResult.type == ARHitTestResultType.plane
      );

      // Creates an anchor at the hit position
      var newAnchor = ARPlaneAnchor(
        transformation: singleHitTestResult.worldTransform,
      );
      
      bool? didAddAnchor = await arAnchorManager!.addAnchor(newAnchor);
      if (didAddAnchor == true) {
        anchors.add(newAnchor);
        await _buildDesk(newAnchor);
      } else {
        // Reset if anchor failed
        setState(() {
          _deskPlaced = false;
        });
      }
    } catch (e) {
      debugPrint("[AR] Error placing desk: $e");
      setState(() {
        _deskPlaced = false;
      });
    }
  }

  /// Helper function to create ARNode with proper transformation matrix
  /// This is needed because ar_flutter_holi has a bug where scale is not applied
  /// (scaledByVector3 returns new matrix without assigning it)
  /// 
  /// NOTE: Box.glb model origin is at the BOTTOM of the cube, not center.
  /// So after scaling, the object extends from Y=0 to Y=scale.y
  ARNode _createScaledNode({
    required String uri,
    required vector.Vector3 position,
    required vector.Vector3 scale,
  }) {
    // Create transformation matrix with scale and position
    // Matrix4.diagonal3Values creates a scaling matrix
    final transform = vector.Matrix4.diagonal3Values(scale.x, scale.y, scale.z);
    transform.setTranslation(position);
    
    return ARNode(
      type: NodeType.webGLB,
      uri: uri,
      transformation: transform,
    );
  }

  Future<void> _buildDesk(ARPlaneAnchor anchor) async {
    debugPrint("[AR] === Building desk ===");
    debugPrint("[AR] Web model URL: $_webModelUrl");
    debugPrint("[AR] Top material: ${widget.topMaterial.name}");
    debugPrint("[AR] Leg material: ${widget.legMaterial.name} (${widget.legMaterial.width}x${widget.legMaterial.thickness}mm)");

    // Dimensions in meters (from cm), scaled for AR display
    // Apply _arDisplayScale (0.8) for 20% smaller appearance
    final double tableWidth = (widget.dimensions['width']! / 100.0) * _arDisplayScale;
    final double tableDepth = (widget.dimensions['depth']! / 100.0) * _arDisplayScale;
    final double tableHeight = (widget.dimensions['height']! / 100.0) * _arDisplayScale;
    
    // Top thickness from widget (mm to meters), scaled
    final double topThickness = (widget.topThickness / 1000.0) * _arDisplayScale;
    
    // Leg size from actual material dimensions (mm to meters), scaled
    final double legMaterialSize = (widget.legMaterial.width > widget.legMaterial.thickness 
        ? widget.legMaterial.width 
        : widget.legMaterial.thickness) / 1000.0;
    final double legSize = (legMaterialSize.clamp(0.05, 0.15)) * _arDisplayScale;
    
    // Leg height = total height minus table top thickness (already scaled)
    final double legHeight = tableHeight - topThickness;

    debugPrint("[AR] Table dimensions: ${tableWidth}m (W) x ${tableDepth}m (D) x ${tableHeight}m (H)");
    debugPrint("[AR] Top thickness: ${topThickness}m (${widget.topThickness}mm)");
    debugPrint("[AR] Leg size: ${legSize}m");
    debugPrint("[AR] Leg height: ${legHeight}m");

    int successCount = 0;

    try {
      // =====================================================
      // Box.glb origin is at BOTTOM of cube, not center!
      // After scaling by (sx, sy, sz), cube extends from:
      //   X: 0 to sx (or -sx to 0 depending on model)
      //   Y: 0 to sy 
      //   Z: 0 to sz
      // =====================================================

      // 1. LEGS FIRST - positioned at ground level (Y=0)
      // Legs start at Y=0 and extend up to Y=legHeight
      final halfW = (tableWidth / 2) - (legSize / 2) - 0.02; // 2cm inset from edge
      final halfD = (tableDepth / 2) - (legSize / 2) - 0.02;
      
      final legPositions = [
        {'name': 'Front-Left',  'x': -halfW, 'z': -halfD},
        {'name': 'Front-Right', 'x':  halfW, 'z': -halfD},
        {'name': 'Back-Right',  'x':  halfW, 'z':  halfD},
        {'name': 'Back-Left',   'x': -halfW, 'z':  halfD},
      ];

      for (int i = 0; i < legPositions.length; i++) {
        final leg = legPositions[i];
        final legX = leg['x'] as double;
        final legZ = leg['z'] as double;
        
        // Legs start at ground (Y=0), scale determines height
        final legNode = _createScaledNode(
          uri: _webModelUrl,
          position: vector.Vector3(legX, 0, legZ), // Y=0 = ground level
          scale: vector.Vector3(legSize, legHeight, legSize),
        );
        
        debugPrint("[AR] Adding LEG ${leg['name']}: scale=(${legSize.toStringAsFixed(3)}, ${legHeight.toStringAsFixed(3)}, ${legSize.toStringAsFixed(3)}), pos=(${legX.toStringAsFixed(3)}, 0, ${legZ.toStringAsFixed(3)})");
        
        bool? added = await arObjectManager!.addNode(legNode, planeAnchor: anchor);
        if (added == true) {
          nodes.add(legNode);
          successCount++;
          debugPrint("[AR] ✓ Leg ${leg['name']} added");
        } else {
          debugPrint("[AR] ✗ Leg ${leg['name']} FAILED");
        }
        
        await Future.delayed(const Duration(milliseconds: 100));
      }

      // 2. TABLE TOP - positioned at top of legs (Y=legHeight)
      // Table top starts at Y=legHeight and extends up to Y=legHeight+topThickness
      final topNode = _createScaledNode(
        uri: _webModelUrl,
        position: vector.Vector3(0, legHeight, 0), // Y=legHeight = on top of legs
        scale: vector.Vector3(tableWidth, topThickness, tableDepth),
      );
      
      debugPrint("[AR] Adding TABLE TOP: scale=(${tableWidth.toStringAsFixed(3)}, ${topThickness.toStringAsFixed(3)}, ${tableDepth.toStringAsFixed(3)}), pos=(0, ${legHeight.toStringAsFixed(3)}, 0)");
      
      bool? addedTop = await arObjectManager!.addNode(topNode, planeAnchor: anchor);
      if (addedTop == true) {
        nodes.add(topNode);
        successCount++;
        debugPrint("[AR] ✓ Table top added");
      } else {
        debugPrint("[AR] ✗ Table top FAILED");
      }
      
      debugPrint("[AR] === Desk build complete: $successCount/5 parts ===");
      
      if (successCount < 5) {
        _setError("Eksik parça: $successCount/5");
      }
    } catch (e, stackTrace) {
      _setError("Hata: $e");
      debugPrint("[AR ERROR] $e");
      debugPrint("[AR ERROR] Stack: $stackTrace");
    }
  }

  Future<void> _resetAR() async {
    for (var node in nodes) {
      arObjectManager!.removeNode(node);
    }
    nodes.clear();
    for (var anchor in anchors) {
      arAnchorManager!.removeAnchor(anchor);
    }
    anchors.clear();
    setState(() {
      _deskPlaced = false;
    });
  }
}
