import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/validators.dart';
import '../theme/app_theme.dart';
import 'shelf_schematic_widget.dart';

enum LengthUnit {
  mm,
  cm;

  String get label => name;
  double get toMmMultiplier => this == cm ? 10.0 : 1.0;
}

/// Boyut giriş formu widget'ı
class InputForm extends StatefulWidget {
  final void Function({
    required double width,
    required double height,
    required double depth,
    required int shelfCount,
    required double thickness,
    required double plateWidth,
    required double plateHeight,
    required double platePrice,
            required double sawKerf,
    // Kenar bantları
    required bool topEdge,
    required bool bottomEdge,
    required bool leftEdge,
    required bool rightEdge,
    double? shelfSpacing,
  }) onCalculate;

  final void Function({
    required double width,
    required double height,
    required double depth,
    required double thickness,
    required int shelfCount,
    double? shelfSpacing,
  })? onValuesChanged;

  const InputForm({
    super.key, 
    required this.onCalculate,
    this.onValuesChanged,
  });

  @override
  State<InputForm> createState() => _InputFormState();
}

class _InputFormState extends State<InputForm> {
  final _formKey = GlobalKey<FormState>();
  
  LengthUnit _selectedUnit = LengthUnit.cm;
  InputFieldType _activeField = InputFieldType.none;

  // Kenar Bandı Seçimleri
  bool _topEdge = false;
  bool _bottomEdge = false;
  bool _leftEdge = false;
  bool _rightEdge = false;

  // Focus nodes
  final _widthFocus = FocusNode();
  final _heightFocus = FocusNode();
  final _depthFocus = FocusNode();
  final _shelfCountFocus = FocusNode();
  final _shelfSpacingFocus = FocusNode(); // New

  // Ana boyut kontrolcüleri (Default CM: 60x100x32)
  final _widthController = TextEditingController(text: '60');
  final _heightController = TextEditingController(text: '100');
  final _depthController = TextEditingController(text: '32');
  final _shelfCountController = TextEditingController(text: '3');
  final _shelfSpacingController = TextEditingController(); // New
  
  // Plaka boyut kontrolcüleri (Default CM/MM adjusted dynamically?)
  // Plaka usually large, let's stick to constants but convert to CM if needed.
  // AppConstants defaults are in MM (2800, 2100). 
  // If unit is CM, we should show 280, 210.
  late final TextEditingController _plateWidthController;
  late final TextEditingController _plateHeightController;
  
  // Gelişmiş ayarlar (Always mm)
  final _thicknessController = TextEditingController(
    text: AppConstants.defaultThickness.toInt().toString(), // 18
  );
  final _platePriceController = TextEditingController(
    text: AppConstants.defaultPlatePrice.toInt().toString(),
  );
  final _sawKerfController = TextEditingController(
    text: AppConstants.defaultSawKerf.toInt().toString(), // 3
  );
  
  bool _showPlateSettings = false;
  bool _showAdvanced = false;
  bool _showEdgeBanding = false;

  @override
  void initState() {
    super.initState();
    
    // Initialize Plate controllers based on default unit (CM)
    _plateWidthController = TextEditingController(
      text: (AppConstants.defaultPlateWidth / 10.0).toStringAsFixed(0), // 280
    );
    _plateHeightController = TextEditingController(
      text: (AppConstants.defaultPlateHeight / 10.0).toStringAsFixed(0), // 210
    );

    _widthFocus.addListener(() => _updateFocus(_widthFocus, InputFieldType.width));
    _heightFocus.addListener(() => _updateFocus(_heightFocus, InputFieldType.height));
    _depthFocus.addListener(() => _updateFocus(_depthFocus, InputFieldType.depth));
    _shelfCountFocus.addListener(() => _updateFocus(_shelfCountFocus, InputFieldType.shelfCount));
    _shelfSpacingFocus.addListener(() => _updateFocus(_shelfSpacingFocus, InputFieldType.none));
    
    // Initial callback
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _notifyValues();
    });
    
    _widthController.addListener(_notifyValues);
    _heightController.addListener(_notifyValues);
    _depthController.addListener(_notifyValues);
    _shelfCountController.addListener(_notifyValues);
    _shelfSpacingController.addListener(_notifyValues);
    _thicknessController.addListener(_notifyValues);
  }

  void _updateFocus(FocusNode node, InputFieldType type) {
    if (node.hasFocus) {
      setState(() => _activeField = type);
    }
  }

  @override
  void dispose() {
    _widthController.dispose();
    _heightController.dispose();
    _depthController.dispose();
    _shelfCountController.dispose();
    _shelfSpacingController.dispose();
    _plateWidthController.dispose();
    _plateHeightController.dispose();
    _thicknessController.dispose();
    _platePriceController.dispose();
    _sawKerfController.dispose();
    
    _widthFocus.dispose();
    _heightFocus.dispose();
    _depthFocus.dispose();
    _shelfCountFocus.dispose();
    _shelfSpacingFocus.dispose();
    super.dispose();
  }

  void _onUnitChanged(Set<LengthUnit> selection) {
    if (selection.isEmpty) return;
    final newUnit = selection.first;
    if (newUnit == _selectedUnit) return;

    // Mevcut değerleri dönüştür
    setState(() {
      _convertValue(_widthController, _selectedUnit, newUnit);
      _convertValue(_heightController, _selectedUnit, newUnit);
      _convertValue(_depthController, _selectedUnit, newUnit);
      _convertValue(_shelfSpacingController, _selectedUnit, newUnit); // Convert logic
      _convertValue(_plateWidthController, _selectedUnit, newUnit);
      _convertValue(_plateHeightController, _selectedUnit, newUnit);
      
      _selectedUnit = newUnit;
    });
  }

  void _convertValue(TextEditingController controller, LengthUnit from, LengthUnit to) {
    if (controller.text.isEmpty) return;
    final val = double.tryParse(controller.text);
    if (val == null) return;

    double mmVal = val * from.toMmMultiplier;
    double newVal = mmVal / to.toMmMultiplier;
    
    if (newVal == newVal.toInt()) {
       controller.text = newVal.toInt().toString();
    } else {
       controller.text = newVal.toString();
    }
    // _notifyValues will be called by listener
  }

  void _notifyValues() {
    if (widget.onValuesChanged == null) return;
    
    final multiplier = _selectedUnit.toMmMultiplier;
    final w = double.tryParse(_widthController.text) ?? 600;
    final h = double.tryParse(_heightController.text) ?? 1000;
    final d = double.tryParse(_depthController.text) ?? 300;
    final s = int.tryParse(_shelfCountController.text) ?? 2;
    final thick = double.tryParse(_thicknessController.text) ?? 18;
    final sp = double.tryParse(_shelfSpacingController.text);

    // Convert everything to CM for visualization if needed, or pass as is.
    // Let's pass as CM effectively since the painter expects CM-ish scale or we adapt.
    // Actually the painter draws raw units.
    // If unit is MM, w=600. If CM, w=60.
    // We should normalize to CM for the painter to be consistent with Corner Shelf?
    // Corner Shelf uses CM input directly.
    // Let's normalize to CM here.
    
    double valToCm(double val) => _selectedUnit == LengthUnit.cm ? val : val / 10.0;
    
    widget.onValuesChanged!(
      width: valToCm(w),
      height: valToCm(h),
      depth: valToCm(d),
      thickness: _selectedUnit == LengthUnit.cm ? thick / 10.0 : thick / 10.0, // Thickness is always MM input, so /10 to CM
      shelfCount: s,
      shelfSpacing: sp != null ? valToCm(sp) : null,
    );
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final multiplier = _selectedUnit.toMmMultiplier;

      widget.onCalculate(
        width: double.parse(_widthController.text) * multiplier,
        height: double.parse(_heightController.text) * multiplier,
        depth: double.parse(_depthController.text) * multiplier,
        shelfCount: int.parse(_shelfCountController.text),
        shelfSpacing: _shelfSpacingController.text.isNotEmpty
            ? double.parse(_shelfSpacingController.text) * multiplier
            : null,
        thickness: _thicknessController.text.isEmpty
            ? AppConstants.defaultThickness
            : double.parse(_thicknessController.text),
        plateWidth: _plateWidthController.text.isEmpty
            ? AppConstants.defaultPlateWidth
            : double.parse(_plateWidthController.text) * multiplier,
        plateHeight: _plateHeightController.text.isEmpty
            ? AppConstants.defaultPlateHeight
            : double.parse(_plateHeightController.text) * multiplier,
        platePrice: _platePriceController.text.isEmpty
            ? AppConstants.defaultPlatePrice
            : double.parse(_platePriceController.text),
        sawKerf: _sawKerfController.text.isEmpty
            ? AppConstants.defaultSawKerf
            : double.parse(_sawKerfController.text),
        topEdge: _topEdge,
        bottomEdge: _bottomEdge,
        leftEdge: _leftEdge,
        rightEdge: _rightEdge,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final unitLabel = _selectedUnit.label;
    
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Raf Ölçüleri',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SegmentedButton<LengthUnit>(
                segments: const [
                  ButtonSegment(value: LengthUnit.mm, label: Text('mm')),
                  ButtonSegment(value: LengthUnit.cm, label: Text('cm')),
                ],
                selected: {_selectedUnit},
                onSelectionChanged: _onUnitChanged,
                style: ButtonStyle(
                  visualDensity: VisualDensity.compact,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Görsel Rehber (Removed - Moved to Parent)
          // Builder(...),
          
          // Ana boyutlar
          _buildDimensionField(
            controller: _widthController,
            focusNode: _widthFocus,
            label: 'Genişlik',
            suffix: unitLabel,
            hint: _selectedUnit == LengthUnit.mm ? 'örn: 600' : 'örn: 60',
            validator: (v) => _validateDimension(v, 'Genişlik'),
            onChanged: (v) => setState(() {}),
          ),
          const SizedBox(height: 12),
          
          _buildDimensionField(
            controller: _heightController,
            focusNode: _heightFocus,
            label: 'Yükseklik',
            suffix: unitLabel,
            hint: _selectedUnit == LengthUnit.mm ? 'örn: 1000' : 'örn: 100',
            validator: (v) => _validateDimension(v, 'Yükseklik'),
            onChanged: (v) => setState(() {}),
          ),
          const SizedBox(height: 12),
          
          _buildDimensionField(
            controller: _depthController,
            focusNode: _depthFocus,
            label: 'Derinlik',
            suffix: unitLabel,
            hint: _selectedUnit == LengthUnit.mm ? 'örn: 320' : 'örn: 32',
            validator: (v) => _validateDimension(v, 'Derinlik'),
            onChanged: (v) => setState(() {}),
          ),
          const SizedBox(height: 12),
          
          _buildDimensionField(
            controller: _shelfCountController,
            focusNode: _shelfCountFocus,
            label: 'Ara Raf Adedi',
            hint: '0-10 arası',
            isInteger: true,
            validator: FieldValidators.validateShelfCount,
            onChanged: (v) => setState(() {}),
          ),
          const SizedBox(height: 12),

          _buildDimensionField(
            controller: _shelfSpacingController,
            focusNode: _shelfSpacingFocus,
            label: 'Raf Aralığı (Opsiyonel)',
            suffix: unitLabel,
            hint: _selectedUnit == LengthUnit.mm ? 'örn: 300' : 'örn: 30',
            validator: (v) {
               if (v == null || v.isEmpty) return null; // Optional
               
               // Validate Height Constraint
               final spacing = double.tryParse(v);
               if (spacing == null) return 'Sayı giriniz';
               if (spacing <= 0) return '> 0 olmalı';
               
               final count = int.tryParse(_shelfCountController.text) ?? 0;
               final h = double.tryParse(_heightController.text) ?? 0;
               final t_mm = double.tryParse(_thicknessController.text) ?? 18;
               
               // Convert all to current Unit
               final t = _selectedUnit == LengthUnit.cm ? t_mm / 10.0 : t_mm;
               
               // Height Check
               // Top of last shelf = BottomPanel + count*(t+spacing) + t
               final requiredH = (count * (t + spacing)) + (2 * t);
               
               if (requiredH > h + 0.1) { // Tolerance
                 return 'Yükseklik yetersiz! (Min: ${requiredH.toStringAsFixed(1)})';
               }
               return null;
            },
            onChanged: (v) => setState(() {}),
          ),
          const SizedBox(height: 16),
          
          // Kenar Bantları
          ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: const Row(
              children: [
                Icon(Icons.border_style, size: 20),
                SizedBox(width: 8),
                Text(
                  'Kenar Bantları',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            subtitle: Text(
              'Parçaların hangi kenarlarına bant yapılsın?',
              style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
            initiallyExpanded: _showEdgeBanding,
            onExpansionChanged: (v) => setState(() => _showEdgeBanding = v),
            children: [
              Wrap(
                spacing: 16,
                runSpacing: 8,
                children: [
                  _buildCheckbox('Üst', _topEdge, (v) => setState(() => _topEdge = v!)),
                  _buildCheckbox('Alt', _bottomEdge, (v) => setState(() => _bottomEdge = v!)),
                  _buildCheckbox('Sol', _leftEdge, (v) => setState(() => _leftEdge = v!)),
                  _buildCheckbox('Sağ', _rightEdge, (v) => setState(() => _rightEdge = v!)),
                ],
              ),
              const SizedBox(height: 8),
            ],
          ),

          // Plaka ayarları
          ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: const Row(
              children: [
                Icon(Icons.grid_4x4, size: 20),
                SizedBox(width: 8),
                Text(
                  'Plaka Ölçüleri',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            subtitle: Text(
              'Satın aldığınız plaka boyutları ($unitLabel)',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
            initiallyExpanded: _showPlateSettings,
            onExpansionChanged: (v) => setState(() => _showPlateSettings = v),
            children: [
              const SizedBox(height: 8),
              _buildDimensionField(
                controller: _plateWidthController,
                label: 'Plaka Boyu (Uzunluk)',
                suffix: unitLabel,
                hint: _selectedUnit == LengthUnit.mm ? 'örn: 2800' : 'örn: 280',
                validator: (v) => _validateDimension(v, 'Plaka boyu'),
              ),
              const SizedBox(height: 12),
              _buildDimensionField(
                controller: _plateHeightController,
                label: 'Plaka Eni (Genişlik)',
                suffix: unitLabel,
                hint: _selectedUnit == LengthUnit.mm ? 'örn: 2070' : 'örn: 207',
                validator: (v) => _validateDimension(v, 'Plaka eni'),
              ),
              const SizedBox(height: 12),
              _buildDimensionField(
                controller: _platePriceController,
                label: 'Plaka Fiyatı',
                suffix: 'TL',
                hint: 'varsayılan: 1500',
                validator: FieldValidators.validatePrice,
              ),
              const SizedBox(height: 8),
            ],
          ),
          
          // Gelişmiş ayarlar
          ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: const Row(
              children: [
                Icon(Icons.settings, size: 20),
                SizedBox(width: 8),
                Text(
                  'Gelişmiş Ayarlar',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            subtitle: const Text(
               'Kalınlık ve kesim payı her zaman mm cinsindendir',
               style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            initiallyExpanded: _showAdvanced,
            onExpansionChanged: (v) => setState(() => _showAdvanced = v),
            children: [
              const SizedBox(height: 8),
              _buildDimensionField(
                controller: _thicknessController,
                label: 'Malzeme Kalınlığı',
                suffix: 'mm',
                hint: 'varsayılan: 18',
                validator: FieldValidators.validateThickness,
              ),
              const SizedBox(height: 12),
              _buildDimensionField(
                controller: _sawKerfController,
                label: 'Testere Kesim Payı',
                suffix: 'mm',
                hint: 'varsayılan: 3',
                validator: FieldValidators.validateSawKerf,
              ),
              const SizedBox(height: 8),
            ],
          ),
          const SizedBox(height: 24),
          
          // Hesapla butonu
          ElevatedButton(
            onPressed: _submit,
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.calculate, size: 24),
                  SizedBox(width: 8),
                  Text(
                    'HESAPLA',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildCheckbox(String label, bool value, void Function(bool?) onChanged) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Checkbox(
          value: value,
          onChanged: onChanged,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          activeColor: AppColors.primary,
          checkColor: AppColors.background,
        ),
        Text(label, style: TextStyle(color: AppColors.textPrimary)),
      ],
    );
  }

  String? _validateDimension(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName zorunludur';
    }
    final number = double.tryParse(value);
    if (number == null) {
      return 'Geçerli bir sayı giriniz';
    }
    if (number <= 0) {
      return '$fieldName 0\'dan büyük olmalıdır';
    }
    
    // Maksimum kontrolünü birime göre yap
    final maxInMm = AppConstants.maxDimension;
    final maxInUnit = maxInMm / _selectedUnit.toMmMultiplier;
    
    if (number > maxInUnit) {
      return '$fieldName en fazla ${maxInUnit.toInt()} ${_selectedUnit.label} olabilir';
    }
    return null;
  }

  Widget _buildDimensionField({
    required TextEditingController controller,
    required String label,
    FocusNode? focusNode,
    String? suffix,
    String? hint,
    bool isInteger = false,
    String? Function(String?)? validator,
    void Function(String)? onChanged,
  }) {
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      onChanged: onChanged,
      keyboardType: TextInputType.numberWithOptions(
        decimal: !isInteger,
        signed: false,
      ),
      inputFormatters: [
        FilteringTextInputFormatter.allow(
          isInteger ? RegExp(r'[0-9]') : RegExp(r'[0-9.]'),
        ),
      ],
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        suffixText: suffix,
      ),
      validator: validator,
    );
  }
}
