import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/theme/app_colors.dart';
import '../../models/project_model.dart';
import '../../services/local_data_service.dart';
import '../properties/map_location_picker_screen.dart';

class AddProjectScreen extends StatefulWidget {
  const AddProjectScreen({super.key});

  @override
  State<AddProjectScreen> createState() => _AddProjectScreenState();
}

class _AddProjectScreenState extends State<AddProjectScreen> {
  final _formKey = GlobalKey<FormState>();
  final ScrollController _scrollController = ScrollController();
  int _currentStep = 0;

  // ===== CONTROLLERS =====
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _areaController = TextEditingController();
  final _cityController = TextEditingController();
  final _neighborhoodController = TextEditingController();
  final _notesController = TextEditingController();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  // ===== SELECTIONS =====
  String _selectedCategory = 'بناء';
  String _selectedPropertyType = 'شقة';
  String _selectedDuration = '3-6 أشهر';
  String _selectedContactMethod = 'واتساب';
  double? _selectedLat;
  double? _selectedLng;
  int _floors = 1;
  int _bedrooms = 2;
  int _bathrooms = 1;
  int _livingRooms = 1;
  DateTime? _startDate;

  // Budget range
  RangeValues _budgetRange = const RangeValues(100000, 1000000);

  // Additional services
  bool _needsArchitecturalDesign = false;
  bool _needsSupervision = false;
  bool _needsMaterials = false;
  bool _needsBuildingPermit = false;
  bool _needsSoilReport = false;

  // Images
  final List<XFile> _selectedImages = [];
  final Map<String, Uint8List> _imageBytes = {};
  final ImagePicker _imagePicker = ImagePicker();

  final List<String> _categories = [
    'بناء',
    'تشطيب',
    'ترميم',
    'زفلتة',
    'تصميم',
    'صيانة',
  ];
  final List<String> _propertyTypes = [
    'شقة',
    'فيلا',
    'دوبلكس',
    'عمارة',
    'استراحة',
    'أرض',
    'محل تجاري',
  ];
  final List<String> _durations = [
    '1-3 أشهر',
    '3-6 أشهر',
    '6-12 شهر',
    'أكثر من سنة',
  ];
  final List<String> _contactMethods = ['اتصال', 'واتساب', 'محادثة داخلية'];

  final Map<String, IconData> _categoryIcons = {
    'بناء': Iconsax.building_4,
    'تشطيب': Iconsax.brush_1,
    'ترميم': Iconsax.recovery_convert,
    'زفلتة': Iconsax.truck,
    'تصميم': Iconsax.pen_tool,
    'صيانة': Iconsax.setting_2,
  };

  final Map<String, IconData> _propertyTypeIcons = {
    'شقة': Iconsax.building,
    'فيلا': Iconsax.house,
    'دوبلكس': Iconsax.buildings,
    'عمارة': Iconsax.building_3,
    'استراحة': Iconsax.tree,
    'أرض': Iconsax.map_1,
    'محل تجاري': Iconsax.shop,
  };

  final List<String> _cities = [
    'الرياض',
    'جدة',
    'مكة المكرمة',
    'المدينة المنورة',
    'الدمام',
    'الخبر',
    'الطائف',
    'تبوك',
    'بريدة',
    'خميس مشيط',
    'حائل',
    'الجبيل',
    'نجران',
    'ينبع',
    'أبها',
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    _titleController.dispose();
    _descriptionController.dispose();
    _areaController.dispose();
    _cityController.dispose();
    _neighborhoodController.dispose();
    _notesController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _goToStep(int step) {
    setState(() => _currentStep = step);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(0);
      }
    });
  }

  // ===== IMAGE PICKER =====
  Future<void> _pickImagesFromGallery() async {
    try {
      final images = await _imagePicker.pickMultiImage(
        imageQuality: 80,
        maxWidth: 1920,
        maxHeight: 1080,
      );
      if (images.isNotEmpty) {
        final remaining = 10 - _selectedImages.length;
        final toAdd = images.take(remaining).toList();
        for (final img in toAdd) {
          _imageBytes[img.path] = await img.readAsBytes();
        }
        setState(() => _selectedImages.addAll(toAdd));
        if (images.length > remaining && mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('الحد الأقصى 10 صور')));
        }
      }
    } catch (e) {
      if (mounted)
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('خطأ: $e')));
    }
  }

  Future<void> _pickImageFromCamera() async {
    try {
      if (_selectedImages.length >= 10) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('الحد الأقصى 10 صور')));
        return;
      }
      final image = await _imagePicker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
      );
      if (image != null) {
        _imageBytes[image.path] = await image.readAsBytes();
        setState(() => _selectedImages.add(image));
      }
    } catch (e) {
      if (mounted)
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('خطأ: $e')));
    }
  }

  String _formatBudget(double value) {
    if (value >= 1000000) {
      return '${(value / 1000000).toStringAsFixed(1)}م';
    } else if (value >= 1000) {
      return '${(value / 1000).toStringAsFixed(0)}ألف';
    }
    return value.toStringAsFixed(0);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'أضف مشروعك',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'إلغاء',
              style: TextStyle(color: theme.colorScheme.error),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildStepIndicator(theme),
          const SizedBox(height: 8),
          Expanded(
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: const EdgeInsets.all(16),
                child: _buildCurrentStep(theme),
              ),
            ),
          ),
          _buildBottomButtons(theme),
        ],
      ),
    );
  }

  // ===== STEP INDICATOR (3 STEPS) =====
  Widget _buildStepIndicator(ThemeData theme) {
    final steps = ['تفاصيل المشروع', 'الموقع والميزانية', 'الصور والتواصل'];
    final stepIcons = [
      Iconsax.document_text,
      Iconsax.location,
      Iconsax.gallery,
    ];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: List.generate(steps.length, (index) {
          final isActive = index == _currentStep;
          final isDone = index < _currentStep;
          return Expanded(
            child: GestureDetector(
              onTap: () {
                if (index < _currentStep) _goToStep(index);
              },
              child: Column(
                children: [
                  Row(
                    children: [
                      if (index > 0)
                        Expanded(
                          child: Container(
                            height: 3,
                            decoration: BoxDecoration(
                              color: isDone || isActive
                                  ? AppColors.primary
                                  : theme.colorScheme.onSurface.withOpacity(
                                      0.1,
                                    ),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: isActive || isDone
                              ? AppColors.primaryGradient
                              : null,
                          color: isActive || isDone
                              ? null
                              : theme.colorScheme.onSurface.withOpacity(0.08),
                          boxShadow: isActive
                              ? [
                                  BoxShadow(
                                    color: AppColors.primary.withOpacity(0.3),
                                    blurRadius: 8,
                                    spreadRadius: 1,
                                  ),
                                ]
                              : null,
                        ),
                        child: Center(
                          child: isDone
                              ? const Icon(
                                  Icons.check,
                                  size: 18,
                                  color: Colors.white,
                                )
                              : Icon(
                                  stepIcons[index],
                                  size: 17,
                                  color: isActive
                                      ? Colors.white
                                      : theme.colorScheme.onSurface.withOpacity(
                                          0.35,
                                        ),
                                ),
                        ),
                      ),
                      if (index < steps.length - 1)
                        Expanded(
                          child: Container(
                            height: 3,
                            decoration: BoxDecoration(
                              color: isDone
                                  ? AppColors.primary
                                  : theme.colorScheme.onSurface.withOpacity(
                                      0.1,
                                    ),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    steps[index],
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                      color: isActive
                          ? AppColors.primary
                          : theme.colorScheme.onSurface.withOpacity(0.45),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildCurrentStep(ThemeData theme) {
    switch (_currentStep) {
      case 0:
        return _buildStep1ProjectDetails(theme);
      case 1:
        return _buildStep2LocationBudget(theme);
      case 2:
        return _buildStep3PhotosContact(theme);
      default:
        return const SizedBox();
    }
  }

  // ======================================================================
  // STEP 1: تفاصيل المشروع
  // ======================================================================
  Widget _buildStep1ProjectDetails(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Category
        _sectionTitle(theme, 'تصنيف المشروع', Iconsax.category),
        const SizedBox(height: 10),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 2.4,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: _categories.length,
          itemBuilder: (context, index) {
            final cat = _categories[index];
            final isActive = _selectedCategory == cat;
            return GestureDetector(
              onTap: () => setState(() => _selectedCategory = cat),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  gradient: isActive ? AppColors.primaryGradient : null,
                  color: isActive ? null : theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: isActive
                      ? null
                      : Border.all(
                          color: theme.colorScheme.onSurface.withOpacity(0.08),
                        ),
                  boxShadow: isActive
                      ? [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.2),
                            blurRadius: 8,
                          ),
                        ]
                      : null,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _categoryIcons[cat] ?? Iconsax.building,
                      size: 18,
                      color: isActive
                          ? Colors.white
                          : theme.colorScheme.onSurface.withOpacity(0.5),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      cat,
                      style: TextStyle(
                        color: isActive
                            ? Colors.white
                            : theme.colorScheme.onSurface.withOpacity(0.65),
                        fontWeight: isActive
                            ? FontWeight.w700
                            : FontWeight.w500,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 24),

        // Property Type
        _sectionTitle(theme, 'نوع العقار', Iconsax.building),
        const SizedBox(height: 10),
        SizedBox(
          height: 46,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _propertyTypes.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final type = _propertyTypes[index];
              final isActive = _selectedPropertyType == type;
              return GestureDetector(
                onTap: () => setState(() => _selectedPropertyType = type),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    gradient: isActive ? AppColors.primaryGradient : null,
                    color: isActive ? null : theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: isActive
                        ? null
                        : Border.all(
                            color: theme.colorScheme.onSurface.withOpacity(
                              0.08,
                            ),
                          ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _propertyTypeIcons[type] ?? Iconsax.building,
                        size: 16,
                        color: isActive
                            ? Colors.white
                            : theme.colorScheme.onSurface.withOpacity(0.5),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        type,
                        style: TextStyle(
                          color: isActive
                              ? Colors.white
                              : theme.colorScheme.onSurface.withOpacity(0.65),
                          fontWeight: isActive
                              ? FontWeight.w700
                              : FontWeight.w500,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 24),

        // Title
        _sectionTitle(theme, 'عنوان المشروع', Iconsax.edit_2),
        const SizedBox(height: 10),
        _textField(
          theme,
          _titleController,
          'مثال: مطلوب بناء فيلا دوبلكس',
          Iconsax.text,
          validator: (v) =>
              v == null || v.isEmpty ? 'يرجى إدخال العنوان' : null,
        ),
        const SizedBox(height: 16),

        // Description
        _sectionTitle(theme, 'وصف المشروع', Iconsax.document_text),
        const SizedBox(height: 10),
        _textField(
          theme,
          _descriptionController,
          'اكتب تفاصيل المشروع المطلوب...',
          Iconsax.note_text,
          maxLines: 4,
          validator: (v) => v == null || v.isEmpty ? 'يرجى إدخال الوصف' : null,
        ),
        const SizedBox(height: 24),

        // Specs
        _sectionTitle(theme, 'المواصفات', Iconsax.ruler),
        const SizedBox(height: 10),
        _textField(
          theme,
          _areaController,
          'المساحة بالمتر المربع',
          Iconsax.maximize_3,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 16),
        _counterRow(
          theme,
          'عدد الأدوار',
          _floors,
          (v) => setState(() => _floors = v),
          Iconsax.building_4,
        ),
        _counterRow(
          theme,
          'غرف النوم',
          _bedrooms,
          (v) => setState(() => _bedrooms = v),
          Iconsax.lamp,
        ),
        _counterRow(
          theme,
          'دورات المياه',
          _bathrooms,
          (v) => setState(() => _bathrooms = v),
          Iconsax.drop,
        ),
        _counterRow(
          theme,
          'الصالات',
          _livingRooms,
          (v) => setState(() => _livingRooms = v),
          Iconsax.home_2,
        ),
      ],
    );
  }

  // ======================================================================
  // STEP 2: الموقع والميزانية
  // ======================================================================
  Widget _buildStep2LocationBudget(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // === LOCATION ===
        _sectionTitle(theme, 'الموقع', Iconsax.location),
        const SizedBox(height: 10),

        // City dropdown
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: theme.colorScheme.onSurface.withOpacity(0.08),
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _cityController.text.isEmpty ? null : _cityController.text,
              hint: Row(
                children: [
                  Icon(
                    Iconsax.global,
                    size: 20,
                    color: theme.colorScheme.onSurface.withOpacity(0.35),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'اختر المدينة',
                    style: TextStyle(
                      color: theme.colorScheme.onSurface.withOpacity(0.35),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              isExpanded: true,
              icon: Icon(
                Iconsax.arrow_down_1,
                size: 18,
                color: theme.colorScheme.onSurface.withOpacity(0.4),
              ),
              items: _cities
                  .map(
                    (city) => DropdownMenuItem(
                      value: city,
                      child: Text(city, style: const TextStyle(fontSize: 14)),
                    ),
                  )
                  .toList(),
              onChanged: (v) => setState(() => _cityController.text = v ?? ''),
            ),
          ),
        ),
        const SizedBox(height: 12),
        _textField(theme, _neighborhoodController, 'الحي', Iconsax.map_1),
        const SizedBox(height: 12),

        // Map picker
        GestureDetector(
          onTap: () async {
            final result = await Navigator.push<Map<String, dynamic>>(
              context,
              MaterialPageRoute(
                builder: (_) => MapLocationPickerScreen(
                  initialLat: _selectedLat,
                  initialLng: _selectedLng,
                ),
              ),
            );
            if (result != null) {
              setState(() {
                _selectedLat = (result['lat'] as num).toDouble();
                _selectedLng = (result['lng'] as num).toDouble();
                final city = result['city'] as String? ?? '';
                final district = result['district'] as String? ?? '';
                if (city.isNotEmpty) _cityController.text = city;
                if (district.isNotEmpty)
                  _neighborhoodController.text = district;
              });
            }
          },
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
            decoration: BoxDecoration(
              border: Border.all(
                color: _selectedLat != null
                    ? AppColors.primary
                    : theme.colorScheme.primary.withOpacity(0.3),
              ),
              borderRadius: BorderRadius.circular(12),
              color: _selectedLat != null
                  ? AppColors.primary.withOpacity(0.04)
                  : null,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _selectedLat != null ? Iconsax.tick_circle : Iconsax.map,
                  size: 20,
                  color: _selectedLat != null
                      ? AppColors.primary
                      : theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  _selectedLat != null
                      ? 'تم تحديد الموقع ✅'
                      : 'تحديد الموقع على الخريطة',
                  style: TextStyle(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (_selectedLat != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              'الإحداثيات: ${_selectedLat!.toStringAsFixed(6)}, ${_selectedLng!.toStringAsFixed(6)}',
              style: TextStyle(
                fontSize: 11,
                color: theme.colorScheme.onSurface.withOpacity(0.4),
                fontFamily: 'monospace',
              ),
            ),
          ),
        const SizedBox(height: 28),

        // === BUDGET ===
        _sectionTitle(theme, 'الميزانية المتوقعة', Iconsax.dollar_circle),
        const SizedBox(height: 6),
        Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.08),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '${_formatBudget(_budgetRange.start)} - ${_formatBudget(_budgetRange.end)} ريال',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
                fontSize: 16,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        SliderTheme(
          data: SliderThemeData(
            activeTrackColor: AppColors.primary,
            inactiveTrackColor: AppColors.primary.withOpacity(0.15),
            thumbColor: AppColors.primary,
            overlayColor: AppColors.primary.withOpacity(0.15),
            rangeThumbShape: const RoundRangeSliderThumbShape(
              enabledThumbRadius: 10,
            ),
            trackHeight: 4,
          ),
          child: RangeSlider(
            values: _budgetRange,
            min: 10000,
            max: 10000000,
            divisions: 100,
            onChanged: (v) => setState(() => _budgetRange = v),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '10 ألف',
                style: TextStyle(
                  fontSize: 11,
                  color: theme.colorScheme.onSurface.withOpacity(0.4),
                ),
              ),
              Text(
                '10 مليون',
                style: TextStyle(
                  fontSize: 11,
                  color: theme.colorScheme.onSurface.withOpacity(0.4),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // === DURATION ===
        _sectionTitle(theme, 'المدة المتوقعة', Iconsax.timer_1),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _durations.map((dur) {
            final isActive = _selectedDuration == dur;
            return GestureDetector(
              onTap: () => setState(() => _selectedDuration = dur),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  gradient: isActive ? AppColors.primaryGradient : null,
                  color: isActive ? null : theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(10),
                  border: isActive
                      ? null
                      : Border.all(
                          color: theme.colorScheme.onSurface.withOpacity(0.08),
                        ),
                ),
                child: Text(
                  dur,
                  style: TextStyle(
                    color: isActive
                        ? Colors.white
                        : theme.colorScheme.onSurface.withOpacity(0.65),
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                    fontSize: 13,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),

        // Start date
        GestureDetector(
          onTap: () async {
            final date = await showDatePicker(
              context: context,
              initialDate: _startDate ?? DateTime.now(),
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(const Duration(days: 730)),
              builder: (context, child) {
                return Theme(
                  data: Theme.of(context).copyWith(
                    colorScheme: Theme.of(
                      context,
                    ).colorScheme.copyWith(primary: AppColors.primary),
                  ),
                  child: child!,
                );
              },
            );
            if (date != null) setState(() => _startDate = date);
          },
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: theme.colorScheme.onSurface.withOpacity(0.08),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Iconsax.calendar_1,
                  size: 20,
                  color: theme.colorScheme.onSurface.withOpacity(0.4),
                ),
                const SizedBox(width: 10),
                Text(
                  _startDate != null
                      ? '${_startDate!.day}/${_startDate!.month}/${_startDate!.year}'
                      : 'تاريخ البدء المتوقع (اختياري)',
                  style: TextStyle(
                    color: _startDate != null
                        ? theme.colorScheme.onSurface
                        : theme.colorScheme.onSurface.withOpacity(0.35),
                    fontSize: 14,
                  ),
                ),
                const Spacer(),
                if (_startDate != null)
                  GestureDetector(
                    onTap: () => setState(() => _startDate = null),
                    child: Icon(
                      Icons.close,
                      size: 18,
                      color: theme.colorScheme.onSurface.withOpacity(0.4),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 28),

        // === ADDITIONAL SERVICES ===
        _sectionTitle(theme, 'خدمات إضافية', Iconsax.setting_4),
        const SizedBox(height: 10),
        _serviceSwitch(
          theme,
          'التصميم المعماري',
          Iconsax.pen_tool,
          _needsArchitecturalDesign,
          (v) => setState(() => _needsArchitecturalDesign = v),
        ),
        _serviceSwitch(
          theme,
          'الإشراف الهندسي',
          Iconsax.eye,
          _needsSupervision,
          (v) => setState(() => _needsSupervision = v),
        ),
        _serviceSwitch(
          theme,
          'توفير مواد البناء',
          Iconsax.box,
          _needsMaterials,
          (v) => setState(() => _needsMaterials = v),
        ),
        _serviceSwitch(
          theme,
          'رخصة البناء',
          Iconsax.document,
          _needsBuildingPermit,
          (v) => setState(() => _needsBuildingPermit = v),
        ),
        _serviceSwitch(
          theme,
          'تقرير فحص التربة',
          Iconsax.chart_square,
          _needsSoilReport,
          (v) => setState(() => _needsSoilReport = v),
        ),
      ],
    );
  }

  // ======================================================================
  // STEP 3: الصور والتواصل
  // ======================================================================
  Widget _buildStep3PhotosContact(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // === PHOTOS ===
        _sectionTitle(theme, 'صور المشروع / المخطط', Iconsax.gallery),
        const SizedBox(height: 6),
        Text(
          'أضف صور للموقع أو المخطط المطلوب (الحد الأقصى 10 صور)',
          style: TextStyle(
            fontSize: 12,
            color: theme.colorScheme.onSurface.withOpacity(0.5),
          ),
        ),
        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: _pickImagesFromGallery,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Iconsax.gallery, size: 20, color: Colors.white),
                      SizedBox(width: 8),
                      Text(
                        'من المعرض',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: GestureDetector(
                onTap: _pickImageFromCamera,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    border: Border.all(color: theme.colorScheme.primary),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Iconsax.camera,
                        size: 20,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'الكاميرا',
                        style: TextStyle(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),

        if (_selectedImages.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 40),
            decoration: BoxDecoration(
              border: Border.all(
                color: theme.colorScheme.onSurface.withOpacity(0.08),
                width: 2,
              ),
              borderRadius: BorderRadius.circular(14),
              color: theme.colorScheme.surface,
            ),
            child: Column(
              children: [
                Icon(
                  Iconsax.gallery_add,
                  size: 48,
                  color: theme.colorScheme.onSurface.withOpacity(0.2),
                ),
                const SizedBox(height: 10),
                Text(
                  'لم يتم اختيار صور بعد',
                  style: TextStyle(
                    fontSize: 14,
                    color: theme.colorScheme.onSurface.withOpacity(0.35),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'الصور اختيارية - يمكنك إضافتها لاحقاً',
                  style: TextStyle(
                    fontSize: 11,
                    color: theme.colorScheme.onSurface.withOpacity(0.25),
                  ),
                ),
              ],
            ),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
            ),
            itemCount: _selectedImages.length,
            itemBuilder: (context, index) {
              final bytes = _imageBytes[_selectedImages[index].path];
              return Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: bytes != null
                        ? Image.memory(
                            bytes,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                          )
                        : Container(
                            color: theme.colorScheme.onSurface.withOpacity(
                              0.05,
                            ),
                            child: Center(
                              child: Icon(
                                Iconsax.image,
                                color: theme.colorScheme.onSurface.withOpacity(
                                  0.2,
                                ),
                              ),
                            ),
                          ),
                  ),
                  Positioned(
                    top: 4,
                    left: 4,
                    child: GestureDetector(
                      onTap: () => setState(() {
                        _imageBytes.remove(_selectedImages[index].path);
                        _selectedImages.removeAt(index);
                      }),
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.close,
                          size: 14,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),

        if (_selectedImages.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              '${_selectedImages.length} صورة مختارة',
              style: TextStyle(
                fontSize: 12,
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        const SizedBox(height: 24),

        // === NOTES ===
        _sectionTitle(theme, 'ملاحظات إضافية', Iconsax.note_1),
        const SizedBox(height: 10),
        _textField(
          theme,
          _notesController,
          'أي تفاصيل أخرى تود إضافتها...',
          Iconsax.note_text,
          maxLines: 3,
        ),
        const SizedBox(height: 28),

        // === CONTACT INFO ===
        _sectionTitle(theme, 'معلومات التواصل', Iconsax.user),
        const SizedBox(height: 10),
        _textField(
          theme,
          _nameController,
          'الاسم الكامل',
          Iconsax.user,
          validator: (v) => v == null || v.isEmpty ? 'يرجى إدخال الاسم' : null,
        ),
        const SizedBox(height: 12),
        _textField(
          theme,
          _phoneController,
          '05XXXXXXXX',
          Iconsax.call,
          keyboardType: TextInputType.phone,
          validator: (v) =>
              v == null || v.isEmpty ? 'يرجى إدخال رقم الجوال' : null,
        ),
        const SizedBox(height: 16),

        // Contact method
        Text(
          'طريقة التواصل المفضلة',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13,
            color: theme.colorScheme.onSurface.withOpacity(0.7),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: _contactMethods.map((method) {
            final isActive = _selectedContactMethod == method;
            final IconData icon;
            switch (method) {
              case 'اتصال':
                icon = Iconsax.call;
                break;
              case 'واتساب':
                icon = Iconsax.message;
                break;
              default:
                icon = Iconsax.messages_1;
            }
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  left: method != _contactMethods.last ? 8 : 0,
                ),
                child: GestureDetector(
                  onTap: () => setState(() => _selectedContactMethod = method),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      gradient: isActive ? AppColors.primaryGradient : null,
                      color: isActive ? null : theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: isActive
                          ? null
                          : Border.all(
                              color: theme.colorScheme.onSurface.withOpacity(
                                0.08,
                              ),
                            ),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          icon,
                          size: 20,
                          color: isActive
                              ? Colors.white
                              : theme.colorScheme.onSurface.withOpacity(0.5),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          method,
                          style: TextStyle(
                            color: isActive
                                ? Colors.white
                                : theme.colorScheme.onSurface.withOpacity(0.65),
                            fontWeight: isActive
                                ? FontWeight.w700
                                : FontWeight.w500,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 28),

        // === SUMMARY ===
        _sectionTitle(theme, 'ملخص المشروع', Iconsax.document),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withOpacity(0.04),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: theme.colorScheme.primary.withOpacity(0.1),
            ),
          ),
          child: Column(
            children: [
              _summaryRow(theme, 'التصنيف', _selectedCategory),
              _summaryRow(theme, 'نوع العقار', _selectedPropertyType),
              _summaryRow(
                theme,
                'العنوان',
                _titleController.text.isEmpty ? '-' : _titleController.text,
              ),
              _summaryRow(
                theme,
                'المساحة',
                _areaController.text.isEmpty
                    ? '-'
                    : '${_areaController.text} م²',
              ),
              _summaryRow(
                theme,
                'الموقع',
                _cityController.text.isEmpty
                    ? '-'
                    : '${_neighborhoodController.text}، ${_cityController.text}',
              ),
              _summaryRow(
                theme,
                'الميزانية',
                '${_formatBudget(_budgetRange.start)} - ${_formatBudget(_budgetRange.end)} ريال',
              ),
              _summaryRow(theme, 'المدة', _selectedDuration),
              _summaryRow(theme, 'الصور', '${_selectedImages.length} صورة'),
            ],
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  // ===== BOTTOM BUTTONS =====
  Widget _buildBottomButtons(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Row(
        children: [
          if (_currentStep > 0)
            Expanded(
              child: OutlinedButton(
                onPressed: () => _goToStep(_currentStep - 1),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: BorderSide(color: theme.colorScheme.primary),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'السابق',
                  style: TextStyle(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          if (_currentStep > 0) const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: GestureDetector(
              onTap: () {
                if (_currentStep < 2) {
                  _goToStep(_currentStep + 1);
                } else {
                  _submitProject();
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _currentStep < 2 ? 'التالي' : 'إرسال المشروع',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        _currentStep < 2
                            ? Iconsax.arrow_left_2
                            : Iconsax.send_1,
                        size: 18,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===== SUBMIT =====
  void _submitProject() {
    final project = Project(
      id: 'proj_${DateTime.now().millisecondsSinceEpoch}',
      title: _titleController.text.isNotEmpty
          ? _titleController.text
          : 'مشروع جديد',
      description: _descriptionController.text,
      category: _selectedCategory,
      propertyType: _selectedPropertyType,
      area: double.tryParse(_areaController.text) ?? 0,
      floors: _floors,
      bedrooms: _bedrooms,
      bathrooms: _bathrooms,
      livingRooms: _livingRooms,
      city: _cityController.text.isNotEmpty ? _cityController.text : 'الرياض',
      neighborhood: _neighborhoodController.text.isNotEmpty
          ? _neighborhoodController.text
          : 'غير محدد',
      latitude: _selectedLat ?? 24.7136,
      longitude: _selectedLng ?? 46.6753,
      budgetMin: _budgetRange.start,
      budgetMax: _budgetRange.end,
      duration: _selectedDuration,
      startDate: _startDate,
      needsArchitecturalDesign: _needsArchitecturalDesign,
      needsSupervision: _needsSupervision,
      needsMaterials: _needsMaterials,
      needsBuildingPermit: _needsBuildingPermit,
      needsSoilReport: _needsSoilReport,
      images: _selectedImages.map((f) => f.path).toList(),
      notes: _notesController.text.isNotEmpty ? _notesController.text : null,
      ownerName: _nameController.text.isNotEmpty
          ? _nameController.text
          : 'مستخدم',
      ownerPhone: _phoneController.text.isNotEmpty ? _phoneController.text : '',
      contactMethod: _selectedContactMethod,
      status: ProjectStatus.open,
      createdAt: DateTime.now(),
    );

    LocalDataService().addProject(project);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: const Icon(Iconsax.clock, size: 40, color: Colors.orange),
            ),
            const SizedBox(height: 16),
            const Text(
              'تم إرسال مشروعك للمراجعة!',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'سيتم مراجعة مشروعك من قبل الإدارة ونشره للمقاولين خلال 24 ساعة.\n\nستتلقى العروض من المقاولين المهتمين مباشرة.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 13,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text(
                      'حسناً',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== REUSABLE WIDGETS =====

  Widget _sectionTitle(ThemeData theme, String title, IconData icon) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 18, color: AppColors.primary),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 15,
            color: theme.colorScheme.onSurface,
          ),
        ),
      ],
    );
  }

  Widget _textField(
    ThemeData theme,
    TextEditingController controller,
    String hint,
    IconData icon, {
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      textDirection: TextDirection.rtl,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          color: theme.colorScheme.onSurface.withOpacity(0.35),
          fontSize: 13,
        ),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 12, right: 12),
          child: Icon(
            icon,
            size: 20,
            color: theme.colorScheme.onSurface.withOpacity(0.4),
          ),
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 44),
        filled: true,
        fillColor: theme.colorScheme.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: theme.colorScheme.onSurface.withOpacity(0.08),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: theme.colorScheme.onSurface.withOpacity(0.08),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: theme.colorScheme.primary, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
      ),
    );
  }

  Widget _counterRow(
    ThemeData theme,
    String label,
    int value,
    Function(int) onChanged,
    IconData icon,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(
            icon,
            size: 18,
            color: theme.colorScheme.onSurface.withOpacity(0.5),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: theme.colorScheme.onSurface.withOpacity(0.7),
            ),
          ),
          const Spacer(),
          Container(
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: theme.colorScheme.onSurface.withOpacity(0.08),
              ),
            ),
            child: Row(
              children: [
                _counterButton(theme, Icons.remove, () {
                  if (value > 0) onChanged(value - 1);
                }),
                SizedBox(
                  width: 40,
                  child: Center(
                    child: Text(
                      '$value',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                ),
                _counterButton(theme, Icons.add, () {
                  if (value < 20) onChanged(value + 1);
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _counterButton(ThemeData theme, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: theme.colorScheme.primary.withOpacity(0.08),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 18, color: theme.colorScheme.primary),
      ),
    );
  }

  Widget _serviceSwitch(
    ThemeData theme,
    String label,
    IconData icon,
    bool value,
    Function(bool) onChanged,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      decoration: BoxDecoration(
        color: value
            ? AppColors.primary.withOpacity(0.04)
            : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: value
              ? AppColors.primary.withOpacity(0.2)
              : theme.colorScheme.onSurface.withOpacity(0.06),
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 20,
            color: value
                ? AppColors.primary
                : theme.colorScheme.onSurface.withOpacity(0.4),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: value ? FontWeight.w600 : FontWeight.w400,
                color: value
                    ? AppColors.primary
                    : theme.colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.primary,
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(ThemeData theme, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: theme.colorScheme.onSurface.withOpacity(0.5),
            ),
          ),
          Flexible(
            child: Text(
              value,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.left,
            ),
          ),
        ],
      ),
    );
  }
}
