import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        AppLocalizations(const Locale('ar', 'SA'));
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  bool get isArabic => locale.languageCode == 'ar';
  bool get isEnglish => locale.languageCode == 'en';

  // ============ TRANSLATIONS MAP ============
  static final Map<String, Map<String, String>> _localizedValues = {
    'ar': {
      // App
      'app_name': 'عقاري',
      'app_subtitle': 'منصة العقارات الأولى',

      // Auth / User Type
      'choose_account_type': 'اختر نوع حسابك للمتابعة',
      'client': 'عميل',
      'client_subtitle': 'أبحث عن عقار للشراء أو الإيجار',
      'client_description':
          'تصفح العقارات، احفظ المفضلة، وتواصل مع الملاك مباشرة',
      'provider': 'مؤسسة خدمات',
      'provider_subtitle': 'أقدم خدمات عقارية',
      'provider_description':
          'أعلن عن خدماتك، أدر مشاريعك، واستقبل طلبات العملاء',
      'change_account_later': 'يمكنك تغيير نوع حسابك لاحقاً من الإعدادات',

      // Login
      'welcome_back': 'مرحباً بك',
      'login': 'تسجيل الدخول',
      'login_subtitle': 'سجل دخولك للمتابعة',
      'email': 'البريد الإلكتروني',
      'email_hint': 'example@email.com',
      'password': 'كلمة المرور',
      'forgot_password': 'نسيت كلمة المرور؟',
      'no_account': 'ليس لديك حساب؟',
      'create_account': 'إنشاء حساب',
      'or_login_with': 'أو سجل دخولك عبر',

      // Bottom Nav
      'nav_home': 'الرئيسية',
      'nav_services': 'الخدمات',
      'nav_projects': 'مشاريع',
      'nav_properties': 'العقارات',
      'nav_auction': 'المزاد',
      'nav_my_projects': 'مشاريعي',
      'nav_bids': 'المناقصات',
      'nav_profile': 'حسابي',

      // Home
      'home_title': 'الرئيسية',
      'search_hint': 'ابحث عن عقار...',
      'featured_properties': 'العقارات المميزة',
      'view_all': 'عرض الكل',
      'properties_available': 'عقار متاح',
      'all': 'الجميع',
      'for_sale': 'للبيع',
      'for_rent': 'للإيجار',

      // Projects
      'projects_page_title': 'مشاريع عقارية',
      'projects_page_subtitle': 'عروض عقارية متنوعة للبيع',
      'project_type_all': 'الكل',
      'project_type_apartment': 'شقق',
      'project_type_villa': 'فلل',
      'project_type_building': 'عمائر',
      'project_type_land': 'أراضي',
      'project_area': 'المساحة',
      'project_rooms': 'غرف',
      'project_bathrooms': 'دورات مياه',
      'project_for_sale': 'للبيع',
      'project_details': 'التفاصيل',
      'project_contact': 'تواصل',
      'projects_search_hint': 'ابحث عن مشروع عقاري...',
      'no_projects_found': 'لا توجد مشاريع',
      'sqm': 'م²',

      // Services (legacy)
      'services_title': 'الخدمات',
      'services_subtitle': 'خدمات متكاملة لتسهيل رحلتك العقارية',
      'pro_photography': 'تصوير احترافي',
      'pro_photography_desc': 'مصورين محترفين لعقارك',
      'virtual_tour': 'جولة افتراضية 360°',
      'virtual_tour_desc': 'جولات تفاعلية للعقارات',
      'property_valuation': 'تقييم عقاري',
      'property_valuation_desc': 'تقييم احترافي معتمد',
      'legal_consulting': 'استشارات قانونية',
      'legal_consulting_desc': 'محامون متخصصون',
      'moving_services': 'خدمات النقل',
      'moving_services_desc': 'شركات نقل موثوقة',
      'interior_design': 'تصميم داخلي',
      'interior_design_desc': 'مصممين محترفين',
      'maintenance': 'صيانة',
      'maintenance_desc': 'فنيين موثوقين',
      'insurance': 'تأمين عقاري',
      'insurance_desc': 'حماية شاملة',

      // Properties
      'properties_title': 'العقارات',
      'add_property': 'إضافة عقار',

      // Profile
      'profile_title': 'حسابي',
      'my_account': 'حسابي',
      'reports': 'التقارير',
      'your_property_ads': 'إعلاناتك للعقار',
      'contracts': 'مقاولات',
      'messages': 'الرسائل',
      'notifications': 'الإشعارات',
      'favorites': 'المفضلة',
      'account_section': 'الحساب',
      'management_section': 'الإدارة',
      'dashboard': 'لوحة التحكم',
      'subscriptions_section': 'الاشتراكات',
      'subscription_plans': 'باقات الإشتراكات',
      'promote_ad': 'روّج إعلانك أسرع',
      'auction_ads': 'إعلانات مزاد',
      'residential_project_ads': 'إعلانات مشاريع سكنية',
      'premium_subscribe': 'اشتراك باقة احترافية',
      'premium_package': 'باقة احترافية',
      'basic_package': 'الباقة الأساسية',
      'pro_package': 'باقة بريميوم',
      'premium_pro_package': 'باقة بريميوم احترافية',
      'subscribe_now': 'اشترك الآن',
      'per_month': '/ شهرياً',
      'current_plan': 'باقتك الحالية',
      'subscription_features': 'مميزات الباقة',
      'settings_section': 'الإعدادات',
      'dark_mode': 'الوضع الداكن',
      'language': 'اللغة',
      'language_arabic': 'العربية',
      'language_english': 'English',
      'settings': 'الإعدادات',
      'support_section': 'الدعم',
      'contact_us': 'تواصل معنا',
      'privacy_policy': 'سياسة الخصوصية',
      'terms': 'الشروط والأحكام',
      'logout': 'تسجيل الخروج',
      'property_count': 'عقار',
      'views_count': 'مشاهدة',
      'rating': 'تقييم',

      // Language Dialog
      'choose_language': 'اختر اللغة',
      'cancel': 'إلغاء',

      // Notifications
      'notifications_title': 'الإشعارات',

      // Messages
      'messages_title': 'الرسائل',

      // Auction
      'auction_title': 'المزاد',
      'live_auctions': 'مزادات مباشرة',
      'upcoming_auctions': 'قادمة قريباً',
      'bid_now': 'زايد الآن',
      'coming_soon': 'قريباً',
      'highest_bid': 'أعلى مزايدة',
      'bidders': 'المزايدون',
      'time_remaining': 'الوقت المتبقي',
      'hot_deal': 'مطلوب بشدة الآن',
      'live': 'مباشر',
      'promo_banner_title': 'مزادات الخدمات المميزة قريباً',
      'promo_banner_subtitle': 'فرص استثنائية بأسعار تبدأ من 100 ر.س',
      'discover_now': 'اكتشف الآن',
      'no_auctions': 'لا توجد مزادات حالياً',
      'no_auctions_subtitle': 'سيتم إضافة مزادات جديدة قريباً',
      'submit_bid': 'تقديم مزايدة',
      'confirm_bid': 'تأكيد المزايدة',
      'current_highest_bid': 'أعلى مزايدة حالية',
      'min_bid': 'الحد الأدنى للمزايدة',
      'enter_bid_amount': 'أدخل مبلغ المزايدة',
      'bid_success': 'تم تقديم مزايدتك بنجاح!',
      'sar': 'ر.س',

      // Contact Us
      'contact_category_title': 'اختر نوع الرسالة',
      'contact_complaint': 'شكوى',
      'contact_complaint_desc': 'تقديم شكوى حول خدمة أو مشكلة واجهتك',
      'contact_inquiry': 'إستفسار',
      'contact_inquiry_desc': 'استفسار عن خدمة أو معلومة معينة',
      'contact_suggestion': 'إقتراح',
      'contact_suggestion_desc': 'شاركنا اقتراحاتك لتحسين التطبيق',
      'contact_subject': 'الموضوع',
      'contact_subject_hint': 'أدخل عنوان الموضوع',
      'contact_message': 'الرسالة',
      'contact_message_hint': 'اكتب رسالتك هنا...',
      'contact_send': 'إرسال',
      'contact_success_title': 'تم الإرسال بنجاح!',
      'contact_success_message':
          'شكراً لتواصلك معنا، سنقوم بالرد عليك في أقرب وقت',
      'contact_done': 'تم',

      // Property Details
      'verified': 'موثق',
    },
    'en': {
      // App
      'app_name': 'Aqari',
      'app_subtitle': 'The First Real Estate Platform',

      // Auth / User Type
      'choose_account_type': 'Choose your account type to continue',
      'client': 'Client',
      'client_subtitle': 'Looking for a property to buy or rent',
      'client_description':
          'Browse properties, save favorites, and contact owners directly',
      'provider': 'Service Provider',
      'provider_subtitle': 'I provide real estate services',
      'provider_description':
          'Advertise your services, manage projects, and receive client requests',
      'change_account_later':
          'You can change your account type later from settings',

      // Login
      'welcome_back': 'Welcome Back',
      'login': 'Login',
      'login_subtitle': 'Sign in to continue',
      'email': 'Email',
      'email_hint': 'example@email.com',
      'password': 'Password',
      'forgot_password': 'Forgot Password?',
      'no_account': "Don't have an account?",
      'create_account': 'Create Account',
      'or_login_with': 'Or sign in with',

      // Bottom Nav
      'nav_home': 'Home',
      'nav_services': 'Services',
      'nav_projects': 'Projects',
      'nav_properties': 'Properties',
      'nav_auction': 'Auction',
      'nav_my_projects': 'My Projects',
      'nav_bids': 'Bids',
      'nav_profile': 'Profile',

      // Home
      'home_title': 'Home',
      'search_hint': 'Search for a property...',
      'featured_properties': 'Featured Properties',
      'view_all': 'View All',
      'properties_available': 'properties available',
      'all': 'All',
      'for_sale': 'For Sale',
      'for_rent': 'For Rent',

      // Projects
      'projects_page_title': 'Real Estate Projects',
      'projects_page_subtitle': 'Various real estate offers for sale',
      'project_type_all': 'All',
      'project_type_apartment': 'Apartments',
      'project_type_villa': 'Villas',
      'project_type_building': 'Buildings',
      'project_type_land': 'Land',
      'project_area': 'Area',
      'project_rooms': 'Rooms',
      'project_bathrooms': 'Bathrooms',
      'project_for_sale': 'For Sale',
      'project_details': 'Details',
      'project_contact': 'Contact',
      'projects_search_hint': 'Search for a real estate project...',
      'no_projects_found': 'No projects found',
      'sqm': 'sqm',

      // Services (legacy)
      'services_title': 'Services',
      'services_subtitle':
          'Comprehensive services for your real estate journey',
      'pro_photography': 'Pro Photography',
      'pro_photography_desc': 'Professional photographers for your property',
      'virtual_tour': 'Virtual Tour 360°',
      'virtual_tour_desc': 'Interactive property tours',
      'property_valuation': 'Property Valuation',
      'property_valuation_desc': 'Certified professional appraisal',
      'legal_consulting': 'Legal Consulting',
      'legal_consulting_desc': 'Specialized lawyers',
      'moving_services': 'Moving Services',
      'moving_services_desc': 'Trusted moving companies',
      'interior_design': 'Interior Design',
      'interior_design_desc': 'Professional designers',
      'maintenance': 'Maintenance',
      'maintenance_desc': 'Trusted technicians',
      'insurance': 'Property Insurance',
      'insurance_desc': 'Comprehensive protection',

      // Properties
      'properties_title': 'Properties',
      'add_property': 'Add Property',

      // Profile
      'profile_title': 'My Profile',
      'my_account': 'My Account',
      'reports': 'Reports',
      'your_property_ads': 'Your Property Ads',
      'contracts': 'Contracts',
      'messages': 'Messages',
      'notifications': 'Notifications',
      'favorites': 'Favorites',
      'account_section': 'Account',
      'management_section': 'Management',
      'dashboard': 'Dashboard',
      'subscriptions_section': 'Subscriptions',
      'subscription_plans': 'Subscription Plans',
      'promote_ad': 'Promote Your Ad Faster',
      'auction_ads': 'Auction Ads',
      'residential_project_ads': 'Residential Project Ads',
      'premium_subscribe': 'Subscribe Premium',
      'premium_package': 'Premium Package',
      'basic_package': 'Basic Package',
      'pro_package': 'Pro Package',
      'premium_pro_package': 'Premium Pro Package',
      'subscribe_now': 'Subscribe Now',
      'per_month': '/ month',
      'current_plan': 'Current Plan',
      'subscription_features': 'Package Features',
      'settings_section': 'Settings',
      'dark_mode': 'Dark Mode',
      'language': 'Language',
      'language_arabic': 'العربية',
      'language_english': 'English',
      'settings': 'Settings',
      'support_section': 'Support',
      'contact_us': 'Contact Us',
      'privacy_policy': 'Privacy Policy',
      'terms': 'Terms & Conditions',
      'logout': 'Logout',
      'property_count': 'Property',
      'views_count': 'Views',
      'rating': 'Rating',

      // Language Dialog
      'choose_language': 'Choose Language',
      'cancel': 'Cancel',

      // Notifications
      'notifications_title': 'Notifications',

      // Messages
      'messages_title': 'Messages',

      // Auction
      'auction_title': 'Auction',
      'live_auctions': 'Live Auctions',
      'upcoming_auctions': 'Coming Soon',
      'bid_now': 'Bid Now',
      'coming_soon': 'Coming Soon',
      'highest_bid': 'Highest Bid',
      'bidders': 'Bidders',
      'time_remaining': 'Time Remaining',
      'hot_deal': 'Hot Deal Now',
      'live': 'Live',
      'promo_banner_title': 'Premium Services Auction',
      'promo_banner_subtitle': 'Exceptional deals starting from 100 SAR',
      'discover_now': 'Discover Now',
      'no_auctions': 'No auctions available',
      'no_auctions_subtitle': 'New auctions will be added soon',
      'submit_bid': 'Submit Bid',
      'confirm_bid': 'Confirm Bid',
      'current_highest_bid': 'Current Highest Bid',
      'min_bid': 'Minimum Bid',
      'enter_bid_amount': 'Enter bid amount',
      'bid_success': 'Your bid was submitted successfully!',
      'sar': 'SAR',

      // Contact Us
      'contact_category_title': 'Choose message type',
      'contact_complaint': 'Complaint',
      'contact_complaint_desc': 'Submit a complaint about a service or issue',
      'contact_inquiry': 'Inquiry',
      'contact_inquiry_desc': 'Ask about a service or specific information',
      'contact_suggestion': 'Suggestion',
      'contact_suggestion_desc': 'Share your suggestions to improve the app',
      'contact_subject': 'Subject',
      'contact_subject_hint': 'Enter the subject',
      'contact_message': 'Message',
      'contact_message_hint': 'Write your message here...',
      'contact_send': 'Send',
      'contact_success_title': 'Sent successfully!',
      'contact_success_message':
          'Thank you for contacting us, we will reply as soon as possible',
      'contact_done': 'Done',

      // Property Details
      'verified': 'Verified',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }

  // Convenient getters
  String get appName => translate('app_name');
  String get appSubtitle => translate('app_subtitle');
  String get chooseAccountType => translate('choose_account_type');
  String get client => translate('client');
  String get clientSubtitle => translate('client_subtitle');
  String get clientDescription => translate('client_description');
  String get provider => translate('provider');
  String get providerSubtitle => translate('provider_subtitle');
  String get providerDescription => translate('provider_description');
  String get changeAccountLater => translate('change_account_later');
  String get welcomeBack => translate('welcome_back');
  String get login => translate('login');
  String get loginSubtitle => translate('login_subtitle');
  String get email => translate('email');
  String get emailHint => translate('email_hint');
  String get password => translate('password');
  String get forgotPassword => translate('forgot_password');
  String get noAccount => translate('no_account');
  String get createAccount => translate('create_account');
  String get orLoginWith => translate('or_login_with');
  String get navHome => translate('nav_home');
  String get navServices => translate('nav_services');
  String get navProjects => translate('nav_projects');
  String get navProperties => translate('nav_properties');
  String get navAuction => translate('nav_auction');
  String get navMyProjects => translate('nav_my_projects');
  String get navBids => translate('nav_bids');
  String get navProfile => translate('nav_profile');
  String get homeTitle => translate('home_title');
  String get searchHint => translate('search_hint');
  String get featuredProperties => translate('featured_properties');
  String get viewAll => translate('view_all');
  String get propertiesAvailable => translate('properties_available');
  String get all => translate('all');
  String get forSale => translate('for_sale');
  String get forRent => translate('for_rent');
  String get servicesTitle => translate('services_title');
  String get servicesSubtitle => translate('services_subtitle');
  String get projectsPageTitle => translate('projects_page_title');
  String get projectsPageSubtitle => translate('projects_page_subtitle');
  String get projectTypeAll => translate('project_type_all');
  String get projectTypeApartment => translate('project_type_apartment');
  String get projectTypeVilla => translate('project_type_villa');
  String get projectTypeBuilding => translate('project_type_building');
  String get projectTypeLand => translate('project_type_land');
  String get projectArea => translate('project_area');
  String get projectRooms => translate('project_rooms');
  String get projectBathrooms => translate('project_bathrooms');
  String get projectForSale => translate('project_for_sale');
  String get projectDetails => translate('project_details');
  String get projectContact => translate('project_contact');
  String get projectsSearchHint => translate('projects_search_hint');
  String get noProjectsFound => translate('no_projects_found');
  String get sqm => translate('sqm');
  String get proPhotography => translate('pro_photography');
  String get proPhotographyDesc => translate('pro_photography_desc');
  String get virtualTour => translate('virtual_tour');
  String get virtualTourDesc => translate('virtual_tour_desc');
  String get propertyValuation => translate('property_valuation');
  String get propertyValuationDesc => translate('property_valuation_desc');
  String get legalConsulting => translate('legal_consulting');
  String get legalConsultingDesc => translate('legal_consulting_desc');
  String get movingServices => translate('moving_services');
  String get movingServicesDesc => translate('moving_services_desc');
  String get interiorDesign => translate('interior_design');
  String get interiorDesignDesc => translate('interior_design_desc');
  String get maintenance => translate('maintenance');
  String get maintenanceDesc => translate('maintenance_desc');
  String get insurance => translate('insurance');
  String get insuranceDesc => translate('insurance_desc');
  String get propertiesTitle => translate('properties_title');
  String get addProperty => translate('add_property');
  String get profileTitle => translate('profile_title');
  String get myAccount => translate('my_account');
  String get reports => translate('reports');
  String get yourPropertyAds => translate('your_property_ads');
  String get contracts => translate('contracts');
  String get messages => translate('messages');
  String get notifications => translate('notifications');
  String get favorites => translate('favorites');
  String get accountSection => translate('account_section');
  String get managementSection => translate('management_section');
  String get dashboard => translate('dashboard');
  String get subscriptionsSection => translate('subscriptions_section');
  String get subscriptionPlans => translate('subscription_plans');
  String get promoteAd => translate('promote_ad');
  String get auctionAds => translate('auction_ads');
  String get residentialProjectAds => translate('residential_project_ads');
  String get premiumSubscribe => translate('premium_subscribe');
  String get premiumPackage => translate('premium_package');
  String get basicPackage => translate('basic_package');
  String get proPackage => translate('pro_package');
  String get premiumProPackage => translate('premium_pro_package');
  String get subscribeNow => translate('subscribe_now');
  String get perMonth => translate('per_month');
  String get currentPlan => translate('current_plan');
  String get subscriptionFeatures => translate('subscription_features');
  String get settingsSection => translate('settings_section');
  String get darkMode => translate('dark_mode');
  String get language => translate('language');
  String get languageArabic => translate('language_arabic');
  String get languageEnglish => translate('language_english');
  String get settings => translate('settings');
  String get supportSection => translate('support_section');
  String get contactUs => translate('contact_us');
  String get privacyPolicy => translate('privacy_policy');
  String get terms => translate('terms');
  String get logout => translate('logout');
  String get propertyCount => translate('property_count');
  String get viewsCount => translate('views_count');
  String get rating => translate('rating');
  String get chooseLanguage => translate('choose_language');
  String get cancel => translate('cancel');
  String get notificationsTitle => translate('notifications_title');
  String get messagesTitle => translate('messages_title');
  String get verified => translate('verified');
  String get auctionTitle => translate('auction_title');
  String get liveAuctions => translate('live_auctions');
  String get upcomingAuctions => translate('upcoming_auctions');
  String get bidNow => translate('bid_now');
  String get comingSoon => translate('coming_soon');
  String get highestBid => translate('highest_bid');
  String get bidders => translate('bidders');
  String get timeRemaining => translate('time_remaining');
  String get hotDeal => translate('hot_deal');
  String get live => translate('live');
  String get promoBannerTitle => translate('promo_banner_title');
  String get promoBannerSubtitle => translate('promo_banner_subtitle');
  String get discoverNow => translate('discover_now');
  String get noAuctions => translate('no_auctions');
  String get noAuctionsSubtitle => translate('no_auctions_subtitle');
  String get submitBid => translate('submit_bid');
  String get confirmBid => translate('confirm_bid');
  String get currentHighestBid => translate('current_highest_bid');
  String get minBid => translate('min_bid');
  String get enterBidAmount => translate('enter_bid_amount');
  String get bidSuccess => translate('bid_success');
  String get sar => translate('sar');
  String get contactCategoryTitle => translate('contact_category_title');
  String get contactComplaint => translate('contact_complaint');
  String get contactComplaintDesc => translate('contact_complaint_desc');
  String get contactInquiry => translate('contact_inquiry');
  String get contactInquiryDesc => translate('contact_inquiry_desc');
  String get contactSuggestion => translate('contact_suggestion');
  String get contactSuggestionDesc => translate('contact_suggestion_desc');
  String get contactSubject => translate('contact_subject');
  String get contactSubjectHint => translate('contact_subject_hint');
  String get contactMessage => translate('contact_message');
  String get contactMessageHint => translate('contact_message_hint');
  String get contactSend => translate('contact_send');
  String get contactSuccessTitle => translate('contact_success_title');
  String get contactSuccessMessage => translate('contact_success_message');
  String get contactDone => translate('contact_done');
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['ar', 'en'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
