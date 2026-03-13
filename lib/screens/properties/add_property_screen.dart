import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/theme/app_colors.dart';
import '../../models/property_model.dart';
import '../../services/user_ads_service.dart';
import 'map_location_picker_screen.dart';

class AddPropertyScreen extends StatefulWidget {
  const AddPropertyScreen({super.key});

  @override
  State<AddPropertyScreen> createState() => _AddPropertyScreenState();
}

class _AddPropertyScreenState extends State<AddPropertyScreen> {
  final _formKey = GlobalKey<FormState>();
  final ScrollController _scrollController = ScrollController();
  int _currentStep = 0;

  // ===== CONTROLLERS =====
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _areaController = TextEditingController();
  final _cityController = TextEditingController();
  final _neighborhoodController = TextEditingController();
  final _streetController = TextEditingController();
  final _floorController = TextEditingController();
  final _ageController = TextEditingController();
  final _videoUrlController = TextEditingController();

  // ===== SELECTIONS =====
  String _selectedType = 'شقة';
  String _selectedListingType = 'للبيع';
  String _selectedFurnishing = 'غير مفروشة';
  String _selectedDirection = 'شمال';
  double? _selectedLat;
  double? _selectedLng;
  int _bedrooms = 2;
  int _bathrooms = 1;
  int _livingRooms = 1;
  int _kitchens = 1;
  final List<XFile> _selectedImages = [];
  final Map<String, Uint8List> _imageBytes = {};
  final ImagePicker _imagePicker = ImagePicker();

  // ===== AMENITIES =====
  final Map<String, bool> _amenities = {
    'مواقف سيارات': false,
    'مصعد': false,
    'حارس أمن': false,
    'مسبح': false,
    'نادي رياضي': false,
    'حديقة': false,
    'غرفة خادمة': false,
    'غرفة غسيل': false,
    'مستودع': false,
    'مكيفات': false,
    'مطبخ راكب': false,
    'خزانات ملابس': false,
    'شرفة / بلكونة': false,
    'مجلس': false,
    'غرفة سائق': false,
    'تدفئة مركزية': false,
    'إنترنت': false,
    'دش مركزي': false,
  };

  // ===== NEARBY SERVICES =====
  final Map<String, bool> _nearbyServices = {
    'مسجد': false,
    'مدرسة': false,
    'مستشفى': false,
    'سوبر ماركت': false,
    'مركز تجاري': false,
    'حديقة عامة': false,
    'صيدلية': false,
    'مطعم': false,
    'محطة وقود': false,
    'بنك': false,
  };

  final List<String> _propertyTypes = [
    'شقة',
    'فيلا',
    'عمارة',
    'أرض',
    'مكتب',
    'محل تجاري',
    'استراحة',
    'مزرعة',
    'دوبلكس',
    'روف',
  ];
  final List<String> _listingTypes = ['للبيع', 'للإيجار', 'للحجز'];
  final List<String> _furnishingOptions = [
    'غير مفروشة',
    'مفروشة بالكامل',
    'مفروشة جزئياً',
  ];
  final List<String> _directions = [
    'شمال',
    'جنوب',
    'شرق',
    'غرب',
    'شمال شرقي',
    'شمال غربي',
    'جنوب شرقي',
    'جنوب غربي',
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    _titleController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _areaController.dispose();
    _cityController.dispose();
    _neighborhoodController.dispose();
    _streetController.dispose();
    _floorController.dispose();
    _ageController.dispose();
    _videoUrlController.dispose();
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

  // ===== IMAGE PICKER METHODS =====
  Future<void> _pickImagesFromGallery() async {
    try {
      final List<XFile> images = await _imagePicker.pickMultiImage(
        imageQuality: 80,
        maxWidth: 1920,
        maxHeight: 1080,
      );
      if (images.isNotEmpty) {
        final remaining = 20 - _selectedImages.length;
        final toAdd = images.take(remaining).toList();
        for (final img in toAdd) {
          final bytes = await img.readAsBytes();
          _imageBytes[img.path] = bytes;
        }
        setState(() => _selectedImages.addAll(toAdd));
        if (images.length > remaining) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('الحد الأقصى 20 صورة')),
            );
          }
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('خطأ في اختيار الصور: $e')));
      }
    }
  }

  Future<void> _pickImageFromCamera() async {
    try {
      if (_selectedImages.length >= 20) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('الحد الأقصى 20 صورة')));
        return;
      }
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
        maxWidth: 1920,
        maxHeight: 1080,
      );
      if (image != null) {
        final bytes = await image.readAsBytes();
        _imageBytes[image.path] = bytes;
        setState(() => _selectedImages.add(image));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('خطأ في التقاط الصورة: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'إضافة عقار',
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
          // ===== STEP INDICATOR =====
          _buildStepIndicator(theme),
          const SizedBox(height: 8),

          // ===== FORM CONTENT =====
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

          // ===== BOTTOM BUTTONS =====
          _buildBottomButtons(theme),
        ],
      ),
    );
  }

  // ===== STEP INDICATOR =====
  Widget _buildStepIndicator(ThemeData theme) {
    final steps = [
      'المعلومات الأساسية',
      'التفاصيل',
      'المميزات',
      'الصور والفيديو',
    ];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
                            height: 2,
                            color: isDone || isActive
                                ? AppColors.primary
                                : theme.colorScheme.onSurface.withOpacity(0.1),
                          ),
                        ),
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: isActive || isDone
                              ? AppColors.primaryGradient
                              : null,
                          color: isActive || isDone
                              ? null
                              : theme.colorScheme.onSurface.withOpacity(0.1),
                        ),
                        child: Center(
                          child: isDone
                              ? const Icon(
                                  Icons.check,
                                  size: 16,
                                  color: Colors.white,
                                )
                              : Text(
                                  '${index + 1}',
                                  style: TextStyle(
                                    color: isActive
                                        ? Colors.white
                                        : theme.colorScheme.onSurface
                                              .withOpacity(0.4),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                        ),
                      ),
                      if (index < steps.length - 1)
                        Expanded(
                          child: Container(
                            height: 2,
                            color: isDone
                                ? AppColors.primary
                                : theme.colorScheme.onSurface.withOpacity(0.1),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    steps[index],
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                      color: isActive
                          ? AppColors.primary
                          : theme.colorScheme.onSurface.withOpacity(0.5),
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

  // ===== CURRENT STEP =====
  Widget _buildCurrentStep(ThemeData theme) {
    switch (_currentStep) {
      case 0:
        return _buildStep1BasicInfo(theme);
      case 1:
        return _buildStep2Details(theme);
      case 2:
        return _buildStep3Amenities(theme);
      case 3:
        return _buildStep4Media(theme);
      default:
        return const SizedBox();
    }
  }

  // ===== STEP 1: BASIC INFO =====
  Widget _buildStep1BasicInfo(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(theme, 'نوع العقار', Iconsax.building),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _propertyTypes
              .map(
                (type) => _selectableChip(
                  type,
                  _selectedType == type,
                  () => setState(() => _selectedType = type),
                  theme,
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 20),

        _sectionTitle(theme, 'نوع العرض', Iconsax.tag),
        const SizedBox(height: 10),
        Row(
          children: _listingTypes
              .map(
                (type) => Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(left: type == 'للبيع' ? 8 : 0),
                    child: _selectableButton(
                      type,
                      _selectedListingType == type,
                      () => setState(() => _selectedListingType = type),
                      theme,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 20),

        _sectionTitle(theme, 'عنوان الإعلان', Iconsax.edit_2),
        const SizedBox(height: 10),
        _textField(
          theme,
          _titleController,
          'مثال: شقة فاخرة في حي النخيل',
          Iconsax.text,
          validator: (v) =>
              v == null || v.isEmpty ? 'يرجى إدخال العنوان' : null,
        ),
        const SizedBox(height: 16),

        _sectionTitle(theme, 'الوصف', Iconsax.document_text),
        const SizedBox(height: 10),
        _textField(
          theme,
          _descriptionController,
          'اكتب وصف تفصيلي للعقار...',
          Iconsax.note_text,
          maxLines: 5,
          validator: (v) => v == null || v.isEmpty ? 'يرجى إدخال الوصف' : null,
        ),
        const SizedBox(height: 16),

        _sectionTitle(theme, 'السعر', Iconsax.dollar_circle),
        const SizedBox(height: 10),
        _textField(
          theme,
          _priceController,
          _selectedListingType == 'للبيع'
              ? 'السعر بالريال'
              : _selectedListingType == 'للإيجار'
              ? 'الإيجار السنوي بالريال'
              : 'مبلغ الحجز بالريال',
          Iconsax.money,
          keyboardType: TextInputType.number,
          validator: (v) => v == null || v.isEmpty ? 'يرجى إدخال السعر' : null,
        ),
      ],
    );
  }

  // ===== STEP 2: DETAILS =====
  Widget _buildStep2Details(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(theme, 'الموقع', Iconsax.location),
        const SizedBox(height: 10),
        _textField(theme, _cityController, 'المدينة', Iconsax.global),
        const SizedBox(height: 12),
        _textField(theme, _neighborhoodController, 'الحي', Iconsax.map_1),
        const SizedBox(height: 12),
        _textField(
          theme,
          _streetController,
          'الشارع (اختياري)',
          Iconsax.routing,
        ),
        const SizedBox(height: 12),
        // Map button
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
        const SizedBox(height: 24),

        _sectionTitle(theme, 'المساحة', Iconsax.ruler),
        const SizedBox(height: 10),
        _textField(
          theme,
          _areaController,
          'المساحة بالمتر المربع',
          Iconsax.maximize_3,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 24),

        _sectionTitle(theme, 'الغرف', Icons.bed_outlined),
        const SizedBox(height: 10),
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
          'صالات',
          _livingRooms,
          (v) => setState(() => _livingRooms = v),
          Iconsax.home_2,
        ),
        _counterRow(
          theme,
          'مطابخ',
          _kitchens,
          (v) => setState(() => _kitchens = v),
          Iconsax.coffee,
        ),
        const SizedBox(height: 24),

        _sectionTitle(theme, 'معلومات إضافية', Iconsax.info_circle),
        const SizedBox(height: 10),

        // Furnishing
        Text(
          'التأثيث',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13,
            color: theme.colorScheme.onSurface.withOpacity(0.7),
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _furnishingOptions
              .map(
                (f) => _selectableChip(
                  f,
                  _selectedFurnishing == f,
                  () => setState(() => _selectedFurnishing = f),
                  theme,
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 16),

        // Direction
        Text(
          'الواجهة',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13,
            color: theme.colorScheme.onSurface.withOpacity(0.7),
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _directions
              .map(
                (d) => _selectableChip(
                  d,
                  _selectedDirection == d,
                  () => setState(() => _selectedDirection = d),
                  theme,
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 16),

        // Floor & Age
        Row(
          children: [
            Expanded(
              child: _textField(
                theme,
                _floorController,
                'رقم الطابق',
                Iconsax.building_4,
                keyboardType: TextInputType.number,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _textField(
                theme,
                _ageController,
                'عمر العقار (سنة)',
                Iconsax.calendar,
                keyboardType: TextInputType.number,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ===== STEP 3: AMENITIES =====
  Widget _buildStep3Amenities(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(theme, 'مميزات العقار', Iconsax.star),
        const SizedBox(height: 12),
        ..._amenities.entries.map(
          (entry) => _checkboxTile(
            theme,
            entry.key,
            entry.value,
            (v) => setState(() => _amenities[entry.key] = v!),
          ),
        ),
        const SizedBox(height: 24),

        _sectionTitle(theme, 'الخدمات القريبة', Iconsax.location),
        const SizedBox(height: 12),
        ..._nearbyServices.entries.map(
          (entry) => _checkboxTile(
            theme,
            entry.key,
            entry.value,
            (v) => setState(() => _nearbyServices[entry.key] = v!),
          ),
        ),
      ],
    );
  }

  // ===== STEP 4: MEDIA =====
  Widget _buildStep4Media(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(theme, 'صور العقار', Iconsax.gallery),
        const SizedBox(height: 6),
        Text(
          'أضف صور واضحة للعقار (الحد الأقصى 20 صورة)',
          style: TextStyle(
            fontSize: 12,
            color: theme.colorScheme.onSurface.withOpacity(0.5),
          ),
        ),
        const SizedBox(height: 12),

        // Image source buttons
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

        // Image grid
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
              mainAxisAlignment: MainAxisAlignment.center,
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
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'اضغط على "من المعرض" أو "الكاميرا" لإضافة صور',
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
              final file = _selectedImages[index];
              final bytes = _imageBytes[file.path];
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
                  if (index == 0)
                    Positioned(
                      bottom: 4,
                      right: 4,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'رئيسية',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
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

        _sectionTitle(theme, 'فيديو (اختياري)', Iconsax.video),
        const SizedBox(height: 10),
        _textField(
          theme,
          _videoUrlController,
          'رابط الفيديو (YouTube أو غيره)',
          Iconsax.link,
        ),
        const SizedBox(height: 24),

        // Upload video button
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            border: Border.all(
              color: theme.colorScheme.primary.withOpacity(0.3),
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Iconsax.video_add,
                size: 20,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 8),
              Text(
                'رفع فيديو من الجهاز',
                style: TextStyle(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Summary preview
        _sectionTitle(theme, 'ملخص الإعلان', Iconsax.document),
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
              _summaryRow(theme, 'النوع', _selectedType),
              _summaryRow(theme, 'العرض', _selectedListingType),
              _summaryRow(
                theme,
                'العنوان',
                _titleController.text.isEmpty ? '-' : _titleController.text,
              ),
              _summaryRow(
                theme,
                'السعر',
                _priceController.text.isEmpty
                    ? '-'
                    : '${_priceController.text} ريال',
              ),
              _summaryRow(
                theme,
                'المدينة',
                _cityController.text.isEmpty ? '-' : _cityController.text,
              ),
              _summaryRow(
                theme,
                'الحي',
                _neighborhoodController.text.isEmpty
                    ? '-'
                    : _neighborhoodController.text,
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
                'الغرف',
                '$_bedrooms نوم · $_bathrooms حمام · $_livingRooms صالة',
              ),
              _summaryRow(theme, 'التأثيث', _selectedFurnishing),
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
                if (_currentStep < 3) {
                  _goToStep(_currentStep + 1);
                } else {
                  _submitProperty();
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    _currentStep < 3 ? 'التالي' : 'نشر الإعلان',
                    style: const TextStyle(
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
    );
  }

  // ===== SUBMIT =====
  void _submitProperty() {
    // Create and save the property
    final property = Property(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      title: _titleController.text.isNotEmpty
          ? _titleController.text
          : 'عقار جديد',
      description: _descriptionController.text,
      type: _selectedType,
      listingType: _selectedListingType,
      price: double.tryParse(_priceController.text) ?? 0,
      priceLabel: _selectedListingType == 'للبيع'
          ? 'للبيع'
          : _selectedListingType == 'للإيجار'
          ? 'سنوي'
          : 'حجز',
      location: '${_neighborhoodController.text}، ${_cityController.text}',
      city: _cityController.text.isNotEmpty ? _cityController.text : 'الرياض',
      neighborhood: _neighborhoodController.text.isNotEmpty
          ? _neighborhoodController.text
          : 'غير محدد',
      latitude: _selectedLat ?? 24.7136,
      longitude: _selectedLng ?? 46.6753,
      area: double.tryParse(_areaController.text) ?? 0,
      bedrooms: _bedrooms,
      bathrooms: _bathrooms,
      livingRooms: _livingRooms,
      images: _selectedImages.map((f) => f.path).toList(),
      videoUrl: _videoUrlController.text.isNotEmpty
          ? _videoUrlController.text
          : null,
      agentId: 'user_1',
      agentName: 'أحمد العتيبي',
      agentPhone: '+966500000000',
      agentAvatar: 'https://i.pravatar.cc/150?img=11',
      createdAt: DateTime.now(),
      extras: {
        'furnishing': _selectedFurnishing,
        'direction': _selectedDirection,
        'floor': _floorController.text,
        'age': _ageController.text,
        'kitchens': _kitchens,
        'amenities': _amenities.entries
            .where((e) => e.value)
            .map((e) => e.key)
            .toList(),
        'nearbyServices': _nearbyServices.entries
            .where((e) => e.value)
            .map((e) => e.key)
            .toList(),
      },
      adStatus: AdStatus.pending,
    );

    UserAdsService().addAd(property);

    showDialog(
      context: context,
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
              '\u062a\u0645 \u0625\u0631\u0633\u0627\u0644 \u0625\u0639\u0644\u0627\u0646\u0643 \u0644\u0644\u0645\u0631\u0627\u062c\u0639\u0629!',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text(
              '\u0633\u064a\u062a\u0645 \u0645\u0631\u0627\u062c\u0639\u0629 \u0625\u0639\u0644\u0627\u0646\u0643 \u0645\u0646 \u0642\u0628\u0644 \u0627\u0644\u0625\u062f\u0627\u0631\u0629 \u0648\u0627\u0644\u0645\u0648\u0627\u0641\u0642\u0629 \u0639\u0644\u064a\u0647 \u062e\u0644\u0627\u0644 24 \u0633\u0627\u0639\u0629.\n\u064a\u0645\u0643\u0646\u0643 \u0645\u062a\u0627\u0628\u0639\u0629 \u062d\u0627\u0644\u0629 \u0625\u0639\u0644\u0627\u0646\u0643 \u0645\u0646 \u0635\u0641\u062d\u0629 \u0625\u0639\u0644\u0627\u0646\u0627\u062a\u0643.',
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
        Icon(icon, size: 20, color: theme.colorScheme.primary),
        const SizedBox(width: 8),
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

  Widget _selectableChip(
    String label,
    bool isActive,
    VoidCallback onTap,
    ThemeData theme,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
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
          label,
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
  }

  Widget _selectableButton(
    String label,
    bool isActive,
    VoidCallback onTap,
    ThemeData theme,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          gradient: isActive ? AppColors.primaryGradient : null,
          color: isActive ? null : theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: isActive
              ? null
              : Border.all(
                  color: theme.colorScheme.onSurface.withOpacity(0.08),
                ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: isActive
                  ? Colors.white
                  : theme.colorScheme.onSurface.withOpacity(0.65),
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
          ),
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

  Widget _checkboxTile(
    ThemeData theme,
    String label,
    bool value,
    Function(bool?) onChanged,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      decoration: BoxDecoration(
        color: value
            ? theme.colorScheme.primary.withOpacity(0.04)
            : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: value
              ? theme.colorScheme.primary.withOpacity(0.2)
              : theme.colorScheme.onSurface.withOpacity(0.06),
        ),
      ),
      child: CheckboxListTile(
        value: value,
        onChanged: onChanged,
        title: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: value ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
        dense: true,
        controlAffinity: ListTileControlAffinity.trailing,
        activeColor: AppColors.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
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
