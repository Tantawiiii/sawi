import '../constant/app_texts.dart';
import 'app_language.dart';

class AppLocalizations {
  final AppLanguage _language;

  AppLocalizations(this._language);

  // Helper to get text based on language
  String getText(String enText, String arText) {
    return _language == AppLanguage.ar ? arText : enText;
  }

  // App
  String get appTitle => getText(AppTexts.appTitle, 'ساوي');

  // Common Buttons
  String get skip => getText(AppTexts.skip, 'تخطي');
  String get next => getText(AppTexts.next, 'التالي');
  String get getStarted => getText(AppTexts.getStarted, 'ابدأ');
  String get login => getText(AppTexts.login, 'تسجيل الدخول');
  String get createAccount => getText(AppTexts.createAccount, 'إنشاء حساب');

  // Onboarding
  String get onboarding1Title =>
      getText(AppTexts.onboarding1Title, 'إدارة الفواتير');
  String get onboarding1Highlight =>
      getText(AppTexts.onboarding1Highlight, 'البسيطة');
  String get onboarding1CardTitle =>
      getText(AppTexts.onboarding1CardTitle, 'جميع فواتيرك في مكان واحد');
  String get onboarding1CardBody => getText(
    AppTexts.onboarding1CardBody,
    'أنشئ وعدّل وتتبع الفواتير في ثوانٍ.\nوفر الوقت وركز على نمو عملك.',
  );
  String get onboarding2Title =>
      getText(AppTexts.onboarding2Title, 'تتبع المدفوعات');
  String get onboarding2Highlight =>
      getText(AppTexts.onboarding2Highlight, 'والضرائب');
  String get onboarding2CardTitle =>
      getText(AppTexts.onboarding2CardTitle, 'تتبع كل دفعة');
  String get onboarding2CardBody => getText(
    AppTexts.onboarding2CardBody,
    'احصل على نظرة شاملة لمدفوعاتك وعملائك وضرائبك — كل ذلك في لوحة تحكم واحدة نظيفة.',
  );
  String get onboarding3Title =>
      getText(AppTexts.onboarding3Title, 'التقارير الذكية');
  String get onboarding3Highlight =>
      getText(AppTexts.onboarding3Highlight, 'والرؤى');
  String get onboarding3CardTitle => getText(
    AppTexts.onboarding3CardTitle,
    'تقارير تساعدك على اتخاذ قرارات أفضل',
  );
  String get onboarding3CardBody => getText(
    AppTexts.onboarding3CardBody,
    'افهم أداء عملك مع رؤى مفصلة وتقارير واضحة ومرئية.',
  );

  // Welcome Screen
  String get welcomeToSawi =>
      getText(AppTexts.welcomeToSawi, 'مرحباً بك في ساوي');
  String get welcomeDescription => getText(
    AppTexts.welcomeDescription,
    'يرجى تسجيل الدخول إلى حسابك أو إنشاء حساب جديد للمتابعة.',
  );

  // Login Screen
  String get welcomeBack => getText(AppTexts.welcomeBack, 'مرحباً بعودتك!');
  String get welcomeBackSubtitle =>
      getText(AppTexts.welcomeBackSubtitle, 'مرحباً بعودتك، افتقدناك');
  String get username => getText(AppTexts.username, 'اسم المستخدم');
  String get email => getText(AppTexts.email, 'البريد الإلكتروني');
  String get emailHint => getText(AppTexts.emailHint, 'name@example.com');
  String get password => getText(AppTexts.password, 'كلمة المرور');
  String get forgotPassword =>
      getText(AppTexts.forgotPassword, 'نسيت كلمة المرور؟');
  String get signIn => getText(AppTexts.signIn, 'تسجيل الدخول');
  String get useMfa => getText(AppTexts.useMfa, 'استخدم المصادقة الثنائية');
  String get orContinueWith => getText(AppTexts.orContinueWith, 'أو تابع مع');

  // Forget Password
  String get forgetPasswordTitle =>
      getText(AppTexts.forgetPasswordTitle, 'نسيت كلمة المرور');
  String get forgetPasswordSubtitle => getText(
    AppTexts.forgetPasswordSubtitle,
    'أدخل بريدك الإلكتروني لإعادة تعيين كلمة المرور',
  );
  String get emailOrPhone =>
      getText(AppTexts.emailOrPhone, 'البريد الإلكتروني أو الهاتف');
  String get emailOrPhoneHint =>
      getText(AppTexts.emailOrPhoneHint, 'أدخل بريدك الإلكتروني أو رقم هاتفك');
  String get verify => getText(AppTexts.verify, 'تحقق');
  String get backToNormalLogin =>
      getText(AppTexts.backToNormalLogin, 'العودة لتسجيل الدخول العادي');
  String get or => getText(AppTexts.or, 'أو');

  // MFA Screen
  String get mfaTitle => getText(AppTexts.mfaTitle, 'المصادقة الثنائية');
  String get mfaSubtitle =>
      getText(AppTexts.mfaSubtitle, 'اختر طريقة المصادقة');
  String get smsOtp => getText(AppTexts.smsOtp, 'رمز SMS');
  String get enterSmsCode => getText(AppTexts.enterSmsCode, 'أدخل رمز SMS');
  String get verifyAndSignIn =>
      getText(AppTexts.verifyAndSignIn, 'تحقق وتسجيل الدخول');

  // New Password Screen
  String get newPasswordTitle =>
      getText(AppTexts.newPasswordTitle, 'كلمة المرور الجديدة');
  String get newPasswordSubtitle => getText(
    AppTexts.newPasswordSubtitle,
    'أدخل كلمة المرور الجديدة لإكمال عملية إعادة التعيين',
  );
  String get otp => getText(AppTexts.otp, 'رمز OTP');
  String get otpHint => getText(AppTexts.otpHint, 'أدخل رمز OTP');
  String get newPassword =>
      getText(AppTexts.newPassword, 'كلمة المرور الجديدة');
  String get newPasswordHint =>
      getText(AppTexts.newPasswordHint, 'كلمة المرور الجديدة');
  String get confirmNewPassword =>
      getText(AppTexts.confirmNewPassword, 'تأكيد كلمة المرور الجديدة');
  String get confirmNewPasswordHint =>
      getText(AppTexts.confirmNewPasswordHint, 'تأكيد..');
  String get save => getText(AppTexts.save, 'حفظ');

  // Validation Messages
  String get pleaseEnterEmailOrPhone => getText(
    AppTexts.pleaseEnterEmailOrPhone,
    'يرجى إدخال بريدك الإلكتروني أو رقم هاتفك',
  );
  String get pleaseEnterValidEmailOrPhone => getText(
    AppTexts.pleaseEnterValidEmailOrPhone,
    'يرجى إدخال بريد إلكتروني أو رقم هاتف صحيح',
  );
  String get pleaseEnterUsername =>
      getText(AppTexts.pleaseEnterUsername, 'يرجى إدخال اسم المستخدم');
  String get pleaseEnterPassword =>
      getText(AppTexts.pleaseEnterPassword, 'يرجى إدخال كلمة المرور');
  String get pleaseEnterOtp =>
      getText(AppTexts.pleaseEnterOtp, 'يرجى إدخال رمز OTP');
  String get pleaseEnterNewPassword => getText(
    AppTexts.pleaseEnterNewPassword,
    'يرجى إدخال كلمة المرور الجديدة',
  );
  String get pleaseConfirmPassword =>
      getText(AppTexts.pleaseConfirmPassword, 'يرجى تأكيد كلمة المرور');
  String get passwordMinLength => getText(
    AppTexts.passwordMinLength,
    'يجب أن تكون كلمة المرور 8 أحرف على الأقل',
  );
  String get passwordsDoNotMatch =>
      getText(AppTexts.passwordsDoNotMatch, 'كلمات المرور غير متطابقة');

  // Register Screen
  String get registerSubtitle => getText(
    AppTexts.registerSubtitle,
    'أخبرنا عن شركتك للمساعدة في إعداد حسابك.',
  );
  String get continueButton => getText(AppTexts.continueButton, 'متابعة');

  // Progress Steps
  String get stepCompany => getText(AppTexts.stepCompany, 'الشركة');
  String get stepLegal => getText(AppTexts.stepLegal, 'القانوني');
  String get stepAuth => getText(AppTexts.stepAuth, 'التفويض');
  String get stepBank => getText(AppTexts.stepBank, 'المصرفي');
  String get stepReview => getText(AppTexts.stepReview, 'المراجعة');

  // Basic Information
  String get basicInformation =>
      getText(AppTexts.basicInformation, 'المعلومات الأساسية');
  String get companyLegalNameArabic =>
      getText(AppTexts.companyLegalNameArabic, 'الاسم القانوني للشركة (عربي)');
  String get companyLegalNameArabicHint => getText(
    AppTexts.companyLegalNameArabicHint,
    'إسم الشركة الرسمي بالعربية',
  );
  String get companyLegalNameEnglish => getText(
    AppTexts.companyLegalNameEnglish,
    'الاسم القانوني للشركة (إنجليزي)',
  );
  String get companyLegalNameEnglishHint => getText(
    AppTexts.companyLegalNameEnglishHint,
    'أدخل الاسم القانوني للشركة',
  );
  String get telephoneNumber => getText(AppTexts.telephoneNumber, 'رقم الهاتف');
  String get telephoneNumberHint =>
      getText(AppTexts.telephoneNumberHint, '+966 5X XXX XXXX');
  String get companyType => getText(AppTexts.companyType, 'نوع الشركة');
  String get chooseCompanyType =>
      getText(AppTexts.chooseCompanyType, 'اختر نوع الشركة');
  String get companyLogo =>
      getText(AppTexts.companyLogo, 'شعار الشركة (PNG أو JPEG)');
  String get uploadLogoOptional => getText(
    AppTexts.uploadLogoOptional,
    'قم بتحميل شعارك الرسمي (اختياري ولكن موصى به)',
  );
  String get logoUploadInstructions => getText(
    AppTexts.logoUploadInstructions,
    'استخدم صورة مربعة للحصول على أفضل عرض (PNG أو JPG، بحد أقصى 2 ميجابايت).',
  );
  String get uploadLogo => getText(AppTexts.uploadLogo, 'تحميل الشعار');
  String get emailAddress =>
      getText(AppTexts.emailAddress, 'عنوان البريد الإلكتروني');
  String get emailAddressHint =>
      getText(AppTexts.emailAddressHint, 'أدخل عنوان بريدك الإلكتروني');
  String get passwordHint => getText(AppTexts.passwordHint, 'أدخل كلمة المرور');
  String get confirmPassword =>
      getText(AppTexts.confirmPassword, 'تأكيد كلمة المرور');
  String get confirmPasswordHint =>
      getText(AppTexts.confirmPasswordHint, 'تأكيد كلمة المرور');
  String get city => getText(AppTexts.city, 'المدينة');
  String get chooseCity => getText(AppTexts.chooseCity, 'اختر المدينة');
  String get companyNationalAddressId =>
      getText(AppTexts.companyNationalAddressId, 'معرف العنوان الوطني للشركة');
  String get companyNationalAddressIdHint => getText(
    AppTexts.companyNationalAddressIdHint,
    'أدخل معرف العنوان الوطني',
  );

  // Company Types
  String get limitedLiabilityCompany =>
      getText(AppTexts.limitedLiabilityCompany, 'شركة ذات مسؤولية محدودة');
  String get jointStockCompany =>
      getText(AppTexts.jointStockCompany, 'شركة مساهمة');
  String get partnership => getText(AppTexts.partnership, 'شراكة');
  String get soleProprietorship =>
      getText(AppTexts.soleProprietorship, 'مؤسسة فردية');
  String get branchOfForeignCompany =>
      getText(AppTexts.branchOfForeignCompany, 'فرع لشركة أجنبية');

  // Business Details
  String get businessDetails =>
      getText(AppTexts.businessDetails, 'تفاصيل العمل');
  String get businessActivity =>
      getText(AppTexts.businessActivity, 'نشاط العمل');
  String get businessActivityHint => getText(
    AppTexts.businessActivityHint,
    'مثال: تطوير البرمجيات، البيع بالتجزئة',
  );
  String get yearsInOperation =>
      getText(AppTexts.yearsInOperation, 'سنوات التشغيل');
  String get yearsInOperationHint =>
      getText(AppTexts.yearsInOperationHint, 'مثال: 5');
  String get companyNationalAddress =>
      getText(AppTexts.companyNationalAddress, 'العنوان الوطني للشركة');
  String get companyNationalAddressHint =>
      getText(AppTexts.companyNationalAddressHint, 'أدخل عنوان عملك الكامل');
  String get companySize => getText(AppTexts.companySize, 'حجم الشركة');
  String get chooseCompanySize =>
      getText(AppTexts.chooseCompanySize, 'اختر حجم الشركة');
  String get revenueSar =>
      getText(AppTexts.revenueSar, 'الإيرادات (ريال سعودي)');
  String get selectRevenueRange =>
      getText(AppTexts.selectRevenueRange, 'اختر نطاق الإيرادات');
  String get back => getText(AppTexts.back, 'رجوع');

  // Company Sizes
  String get micro => getText(AppTexts.micro, 'صغير جداً (1-5 موظفين)');
  String get small => getText(AppTexts.small, 'صغير (6-20 موظف)');
  String get medium => getText(AppTexts.medium, 'متوسط (21-50 موظف)');
  String get large => getText(AppTexts.large, 'كبير (51-200 موظف)');
  String get enterprise => getText(AppTexts.enterprise, 'مؤسسة (200+ موظف)');

  // Revenue Ranges
  String get revenueUnder50k =>
      getText(AppTexts.revenueUnder50k, 'أقل من 50,000 ريال سعودي');
  String get revenue50kTo100k =>
      getText(AppTexts.revenue50kTo100k, '50,000 - 100,000 ريال سعودي');
  String get revenue100kTo500k =>
      getText(AppTexts.revenue100kTo500k, '100,000 - 500,000 ريال سعودي');
  String get revenue500kTo1m =>
      getText(AppTexts.revenue500kTo1m, '500,000 - 1,000,000 ريال سعودي');
  String get revenue1mTo5m =>
      getText(AppTexts.revenue1mTo5m, '1,000,000 - 5,000,000 ريال سعودي');
  String get revenueOver5m =>
      getText(AppTexts.revenueOver5m, 'أكثر من 5,000,000 ريال سعودي');

  // Register Validation Messages
  String get pleaseEnterCompanyNameArabic => getText(
    AppTexts.pleaseEnterCompanyNameArabic,
    'يرجى إدخال اسم الشركة بالعربية',
  );
  String get pleaseEnterCompanyNameEnglish => getText(
    AppTexts.pleaseEnterCompanyNameEnglish,
    'يرجى إدخال اسم الشركة بالإنجليزية',
  );
  String get pleaseEnterTelephoneNumber =>
      getText(AppTexts.pleaseEnterTelephoneNumber, 'يرجى إدخال رقم الهاتف');
  String get pleaseSelectCompanyType =>
      getText(AppTexts.pleaseSelectCompanyType, 'يرجى اختيار نوع الشركة');
  String get pleaseEnterEmail =>
      getText(AppTexts.pleaseEnterEmail, 'يرجى إدخال عنوان البريد الإلكتروني');
  String get pleaseEnterValidEmail => getText(
    AppTexts.pleaseEnterValidEmail,
    'يرجى إدخال عنوان بريد إلكتروني صحيح',
  );
  String get invalidEmail =>
      getText(AppTexts.invalidEmail, 'عنوان البريد الإلكتروني غير صحيح');
  String get invalidPhone =>
      getText(AppTexts.invalidPhone, 'رقم الهاتف غير صحيح');
  String get pleaseEnterConfirmPassword =>
      getText(AppTexts.pleaseEnterConfirmPassword, 'يرجى تأكيد كلمة المرور');
  String get pleaseSelectCity =>
      getText(AppTexts.pleaseSelectCity, 'يرجى اختيار المدينة');
  String get pleaseEnterCompanyNationalAddressId => getText(
    AppTexts.pleaseEnterCompanyNationalAddressId,
    'يرجى إدخال معرف العنوان الوطني للشركة',
  );
  String get pleaseEnterBusinessActivity =>
      getText(AppTexts.pleaseEnterBusinessActivity, 'يرجى إدخال نشاط العمل');
  String get pleaseEnterYearsInOperation =>
      getText(AppTexts.pleaseEnterYearsInOperation, 'يرجى إدخال سنوات التشغيل');
  String get pleaseEnterCompanyAddress =>
      getText(AppTexts.pleaseEnterCompanyAddress, 'يرجى إدخال عنوان الشركة');
  String get pleaseSelectCompanySize =>
      getText(AppTexts.pleaseSelectCompanySize, 'يرجى اختيار حجم الشركة');
  String get pleaseSelectRevenueRange =>
      getText(AppTexts.pleaseSelectRevenueRange, 'يرجى اختيار نطاق الإيرادات');

  // Legal Information
  String get legalInformation =>
      getText(AppTexts.legalInformation, 'المعلومات القانونية');
  String get commercialRegistration =>
      getText(AppTexts.commercialRegistration, 'السجل التجاري');
  String get commercialRegistrationNumber =>
      getText(AppTexts.commercialRegistrationNumber, 'رقم السجل التجاري');
  String get commercialRegistrationNumberHint => getText(
    AppTexts.commercialRegistrationNumberHint,
    'أدخل رقم السجل التجاري المكون من 10 أرقام',
  );
  String get commercialRegistrationCertificate => getText(
    AppTexts.commercialRegistrationCertificate,
    'شهادة السجل التجاري',
  );
  String get taxInformation =>
      getText(AppTexts.taxInformation, 'المعلومات الضريبية');
  String get taxIdNumber =>
      getText(AppTexts.taxIdNumber, 'رقم الهوية الضريبية');
  String get taxIdNumberHint => getText(
    AppTexts.taxIdNumberHint,
    'أدخل رقم الهوية الضريبية المكون من 15 رقم',
  );
  String get zatcaRegistrationCertificate => getText(
    AppTexts.zatcaRegistrationCertificate,
    'شهادة تسجيل الهيئة العامة للزكاة والضريبة (ضريبة القيمة المضافة)',
  );
  String get addressVerification =>
      getText(AppTexts.addressVerification, 'التحقق من العنوان');
  String get addressProof => getText(AppTexts.addressProof, 'إثبات العنوان');
  String get uploadValidProof =>
      getText(AppTexts.uploadValidProof, 'قم بتحميل إثبات صحيح');
  String get addressProofHint => getText(
    AppTexts.addressProofHint,
    '(فاتورة خدمات، كشف حساب بنكي، أو اتفاقية إيجار)',
  );
  String get clickToUploadOrDragDrop => getText(
    AppTexts.clickToUploadOrDragDrop,
    'انقر للتحميل أو اسحب وأفلت (PDF - بحد أقصى 5 ميجابايت)',
  );
  String get pleaseEnterCommercialRegistrationNumber => getText(
    AppTexts.pleaseEnterCommercialRegistrationNumber,
    'يرجى إدخال رقم السجل التجاري',
  );
  String get pleaseEnterValidCommercialRegistrationNumber => getText(
    AppTexts.pleaseEnterValidCommercialRegistrationNumber,
    'يجب أن يكون رقم السجل التجاري 10 أرقام',
  );
  String get pleaseUploadCommercialRegistrationCertificate => getText(
    AppTexts.pleaseUploadCommercialRegistrationCertificate,
    'يرجى تحميل شهادة السجل التجاري',
  );
  String get pleaseEnterTaxIdNumber => getText(
    AppTexts.pleaseEnterTaxIdNumber,
    'يرجى إدخال رقم الهوية الضريبية',
  );
  String get pleaseEnterValidTaxIdNumber => getText(
    AppTexts.pleaseEnterValidTaxIdNumber,
    'يجب أن يكون رقم الهوية الضريبية 15 رقم',
  );
  String get pleaseUploadZatcaCertificate => getText(
    AppTexts.pleaseUploadZatcaCertificate,
    'يرجى تحميل شهادة تسجيل الهيئة العامة للزكاة والضريبة',
  );
  String get pleaseUploadAddressProof =>
      getText(AppTexts.pleaseUploadAddressProof, 'يرجى تحميل إثبات العنوان');

  // Authorization Information
  String get authorizationInformation =>
      getText(AppTexts.authorizationInformation, 'معلومات التفويض');
  String get authorizedPersonFullName =>
      getText(AppTexts.authorizedPersonFullName, 'الاسم الكامل للشخص المفوض');
  String get authorizedPersonFullNameHint => getText(
    AppTexts.authorizedPersonFullNameHint,
    'أدخل الاسم الكامل كما هو في الهوية الوطنية',
  );
  String get authorizedPersonNationalId => getText(
    AppTexts.authorizedPersonNationalId,
    'رقم الهوية الوطنية للشخص المفوض',
  );
  String get authorizedPersonNationalIdHint =>
      getText(AppTexts.authorizedPersonNationalIdHint, '1XXXXXXXXX');
  String get officialAuthorizationLetter =>
      getText(AppTexts.officialAuthorizationLetter, 'خطاب التفويض الرسمي');
  String get uploadAttestedLetter =>
      getText(AppTexts.uploadAttestedLetter, 'قم بتحميل الخطاب المصدق');
  String get fromMinistryOfCommerce => getText(
    AppTexts.fromMinistryOfCommerce,
    'من وزارة التجارة (بحد أقصى 5 ميجابايت)',
  );
  String get pleaseEnterAuthorizedPersonFullName => getText(
    AppTexts.pleaseEnterAuthorizedPersonFullName,
    'يرجى إدخال الاسم الكامل للشخص المفوض',
  );
  String get pleaseEnterFirstAndLastName => getText(
    AppTexts.pleaseEnterFirstAndLastName,
    'يرجى إدخال الاسم الأول والاسم الأخير',
  );
  String get pleaseEnterAuthorizedPersonNationalId => getText(
    AppTexts.pleaseEnterAuthorizedPersonNationalId,
    'يرجى إدخال رقم الهوية الوطنية للشخص المفوض',
  );
  String get pleaseEnterValidNationalId => getText(
    AppTexts.pleaseEnterValidNationalId,
    'يجب أن يكون رقم الهوية الوطنية 10 أرقام',
  );
  String get pleaseUploadAuthorizationLetter => getText(
    AppTexts.pleaseUploadAuthorizationLetter,
    'يرجى تحميل خطاب التفويض الرسمي',
  );

  // Banking Details
  String get bankingDetails =>
      getText(AppTexts.bankingDetails, 'التفاصيل المصرفية');
  String get bankName => getText(AppTexts.bankName, 'اسم البنك');
  String get chooseBank => getText(AppTexts.chooseBank, 'اختر بنكك');
  String get bankIbanNumber =>
      getText(AppTexts.bankIbanNumber, 'رقم الآيبان البنكي');
  String get bankIbanNumberHint =>
      getText(AppTexts.bankIbanNumberHint, '00 0000 0000 0000 0000 0000');
  String get uploadBankIbanCertificate => getText(
    AppTexts.uploadBankIbanCertificate,
    'تحميل شهادة الآيبان البنكية',
  );
  String get uploadOfficialIban =>
      getText(AppTexts.uploadOfficialIban, 'قم بتحميل الآيبان الرسمي');
  String get certificateFromYourBank =>
      getText(AppTexts.certificateFromYourBank, 'شهادة من بنكك.');
  String get pleaseSelectBank =>
      getText(AppTexts.pleaseSelectBank, 'يرجى اختيار بنك');
  String get pleaseEnterIbanNumber =>
      getText(AppTexts.pleaseEnterIbanNumber, 'يرجى إدخال رقم الآيبان');
  String get pleaseEnterValidIbanNumber => getText(
    AppTexts.pleaseEnterValidIbanNumber,
    'يجب أن يكون رقم الآيبان 24 حرف',
  );
  String get pleaseUploadIbanCertificate =>
      getText(AppTexts.pleaseUploadIbanCertificate, 'يرجى تحميل شهادة الآيبان');

  // File Upload Messages
  String get storagePermissionRequired => getText(
    AppTexts.storagePermissionRequired,
    'إذن التخزين مطلوب. يرجى تمكينه في إعدادات التطبيق.',
  );
  String get storagePermissionRequiredForPdf => getText(
    AppTexts.storagePermissionRequiredForPdf,
    'إذن التخزين مطلوب لاختيار ملفات PDF',
  );
  String get fileSizeTooLarge => getText(
    AppTexts.fileSizeTooLarge,
    'يجب أن يكون حجم الملف أقل من 5 ميجابايت',
  );
  String get manageYourCompanyInfo => getText(
    AppTexts.manageYourCompanyInfo,
    'إدارة معلومات شركتك وإعداداتها.',
  );
  String get settings => getText(AppTexts.settings, 'الإعدادات');

  // Saudi Banks
  String get alRajhiBank => getText(AppTexts.alRajhiBank, 'البنك الأهلي');
  String get alinmaBank => getText(AppTexts.alinmaBank, 'بنك الإنماء');
  String get alBiladBank => getText(AppTexts.alBiladBank, 'بنك البلاد');
  String get alJaziraBank => getText(AppTexts.alJaziraBank, 'بنك الجزيرة');
  String get arabNationalBank =>
      getText(AppTexts.arabNationalBank, 'البنك العربي الوطني');
  String get bankAlBilad => getText(AppTexts.bankAlBilad, 'بنك البلاد');
  String get bankAlJazira => getText(AppTexts.bankAlJazira, 'بنك الجزيرة');
  String get banqueSaudiFransi =>
      getText(AppTexts.banqueSaudiFransi, 'البنك السعودي الفرنسي');
  String get emiratesNbd =>
      getText(AppTexts.emiratesNbd, 'بنك الإمارات دبي الوطني');
  String get firstAbuDhabiBank =>
      getText(AppTexts.firstAbuDhabiBank, 'بنك أبوظبي الأول');
  String get gulfInternationalBank =>
      getText(AppTexts.gulfInternationalBank, 'بنك الخليج الدولي');
  String get riyadBank => getText(AppTexts.riyadBank, 'بنك الرياض');
  String get saudiAwwalBank =>
      getText(AppTexts.saudiAwwalBank, 'البنك السعودي الأول');
  String get saudiInvestmentBank =>
      getText(AppTexts.saudiInvestmentBank, 'البنك السعودي للاستثمار');
  String get saudiNationalBank =>
      getText(AppTexts.saudiNationalBank, 'البنك الأهلي السعودي');
  String get theSaudiBritishBank =>
      getText(AppTexts.theSaudiBritishBank, 'البنك السعودي البريطاني');

  // Review Step
  String get reviewInformation =>
      getText(AppTexts.reviewInformation, 'مراجعة المعلومات');
  String get reviewSubtitle =>
      getText(AppTexts.reviewSubtitle, 'يرجى مراجعة جميع معلوماتك قبل الإرسال');
  String get submitRegistration =>
      getText(AppTexts.submitRegistration, 'إرسال التسجيل');
  String get reviewWelcomeSubtitle => getText(
    AppTexts.reviewWelcomeSubtitle,
    'أخبرنا عن شركتك للمساعدة في إعداد حسابك.',
  );

  // Review Card Labels
  String get reviewCompanyNameArabic =>
      getText(AppTexts.reviewCompanyNameArabic, 'اسم الشركة (عربي)');
  String get reviewCompanyNameEnglish =>
      getText(AppTexts.reviewCompanyNameEnglish, 'اسم الشركة (إنجليزي)');
  String get reviewTelephone => getText(AppTexts.reviewTelephone, 'الهاتف');
  String get reviewCompanyType =>
      getText(AppTexts.reviewCompanyType, 'نوع الشركة');
  String get reviewBusinessActivity =>
      getText(AppTexts.reviewBusinessActivity, 'نشاط العمل');
  String get reviewYearsInOperation =>
      getText(AppTexts.reviewYearsInOperation, 'سنوات التشغيل');
  String get reviewCompanyAddress =>
      getText(AppTexts.reviewCompanyAddress, 'عنوان الشركة');
  String get reviewCompanySize =>
      getText(AppTexts.reviewCompanySize, 'حجم الشركة');
  String get reviewRevenue => getText(AppTexts.reviewRevenue, 'الإيرادات');
  String get reviewCompanyLogo =>
      getText(AppTexts.reviewCompanyLogo, 'شعار الشركة');
  String get reviewCommercialRegistrationNumber =>
      getText(AppTexts.reviewCommercialRegistrationNumber, 'رقم السجل التجاري');
  String get reviewCommercialRegistrationCertificate => getText(
    AppTexts.reviewCommercialRegistrationCertificate,
    'شهادة السجل التجاري',
  );
  String get reviewTaxIdNumber =>
      getText(AppTexts.reviewTaxIdNumber, 'رقم الهوية الضريبية');
  String get reviewZatcaCertificate => getText(
    AppTexts.reviewZatcaCertificate,
    'شهادة الهيئة العامة للزكاة والضريبة',
  );
  String get reviewAddressProof =>
      getText(AppTexts.reviewAddressProof, 'إثبات العنوان');
  String get reviewAuthorizedPersonFullName => getText(
    AppTexts.reviewAuthorizedPersonFullName,
    'الاسم الكامل للشخص المفوض',
  );
  String get reviewAuthorizedPersonNationalId => getText(
    AppTexts.reviewAuthorizedPersonNationalId,
    'رقم الهوية الوطنية للشخص المفوض',
  );
  String get reviewAuthorizationLetter =>
      getText(AppTexts.reviewAuthorizationLetter, 'خطاب التفويض');
  String get reviewBankName => getText(AppTexts.reviewBankName, 'اسم البنك');
  String get reviewIbanNumber =>
      getText(AppTexts.reviewIbanNumber, 'رقم الآيبان');
  String get reviewIbanCertificate =>
      getText(AppTexts.reviewIbanCertificate, 'شهادة الآيبان');

  // Review Card Status
  String get uploaded => getText(AppTexts.uploaded, 'تم التحميل');
  String get notUploaded => getText(AppTexts.notUploaded, 'لم يتم التحميل');
  String get notProvided => getText(AppTexts.notProvided, 'غير متوفر');

  // Submission Screen
  String get uploadingFiles =>
      getText(AppTexts.uploadingFiles, 'جاري تحميل الملفات والصور...');
  String get registrationSuccessful =>
      getText(AppTexts.registrationSuccessful, 'تم التسجيل بنجاح!');

  // Bottom Navigation Bar
  String get dashboard => getText(AppTexts.dashboard, 'لوحة التحكم');
  String get invoices => getText(AppTexts.invoices, 'الفواتير');
  String get payments => getText(AppTexts.payments, 'المدفوعات');
  String get clients => getText(AppTexts.clients, 'العملاء');
  String get products => getText(AppTexts.products, 'المنتجات');

  // Home Screen
  String get logout => getText(AppTexts.logout, 'تسجيل الخروج');
  String get loggedOutSuccessfully =>
      getText(AppTexts.loggedOutSuccessfully, 'تم تسجيل الخروج بنجاح');
  String get errorLoggingOut =>
      getText(AppTexts.errorLoggingOut, 'خطأ في تسجيل الخروج');

  // Dashboard Screen
  String get revenueOverview =>
      getText(AppTexts.revenueOverview, 'نظرة عامة على الإيرادات');
  String get invoiceStatus => getText(AppTexts.invoiceStatus, 'حالة الفاتورة');
  String get paid => getText(AppTexts.paid, 'مدفوع');
  String get processed => getText(AppTexts.processed, 'معالج');
  String get pending => getText(AppTexts.pending, 'معلق');
  String get thisMonth => getText(AppTexts.thisMonth, 'هذا الشهر');
  String get paymentStatus => getText(AppTexts.paymentStatus, 'حالة الدفع');
  String get receivables => getText(AppTexts.receivables, 'الذمم المدينة');
  String get payables => getText(AppTexts.payables, 'الذمم الدائنة');
  String get topClientsByOutstandingBalance => getText(
    AppTexts.topClientsByOutstandingBalance,
    'أفضل العملاء حسب الرصيد المستحق',
  );
  String get overdue => getText(AppTexts.overdue, 'متأخر');

  // Drawer Menu
  String get companyDashboard =>
      getText(AppTexts.companyDashboard, 'لوحة تحكم الشركة');
  String get generalSetting =>
      getText(AppTexts.generalSetting, 'الإعدادات العامة');
  String get invoiceSetting =>
      getText(AppTexts.invoiceSetting, 'إعدادات الفاتورة');
  String get productSetting =>
      getText(AppTexts.productSetting, 'إعدادات المنتج');
  String get userSetting => getText(AppTexts.userSetting, 'إعدادات المستخدم');
  String get paymentTerms => getText(AppTexts.paymentTerms, 'شروط الدفع');

  // Invoice Settings Screen
  String get invoiceSettingsSubtitle => getText(
    AppTexts.invoiceSettingsSubtitle,
    'إدارة تكوين الفاتورة والأتمتة.',
  );

  // Product Settings Screen
  String get productSettingsSubtitle => getText(
    AppTexts.productSettingsSubtitle,
    'تكوين تفضيلات المنتج والباركود.',
  );
  String get productRules => getText(AppTexts.productRules, 'قواعد المنتج');
  String get allowRepeatedProductSerialNumber => getText(
    AppTexts.allowRepeatedProductSerialNumber,
    'السماح بتكرار الرقم التسلسلي للمنتج',
  );
  String get allowRepeatedProductBarcode => getText(
    AppTexts.allowRepeatedProductBarcode,
    'السماح بتكرار الباركود للمنتج',
  );
  String get yes => getText(AppTexts.yes, 'نعم');
  String get no => getText(AppTexts.no, 'لا');
  String get productTypes => getText(AppTexts.productTypes, 'أنواع المنتجات');
  String get isActive => getText(AppTexts.isActive, 'نشط');
  String get actions => getText(AppTexts.actions, 'الإجراءات');
  String get unitMeasures => getText(AppTexts.unitMeasures, 'مقاييس الوحدة');
  String get nameAr => getText(AppTexts.nameAr, 'الاسم (عربي)');
  String get electronics => getText(AppTexts.electronics, 'إلكترونيات');
  String get piece => getText(AppTexts.piece, 'قطعة');
  String get pieceAr => getText(AppTexts.pieceAr, 'قطعة');
  String get box => getText(AppTexts.box, 'صندوق');
  String get boxAr => getText(AppTexts.boxAr, 'صندوق');
  String get kilogram => getText(AppTexts.kilogram, 'كيلوغرام');
  String get kilogramAr => getText(AppTexts.kilogramAr, 'كيلوغرام');

  // Barcode Print Settings
  String get barcodePrintSettings =>
      getText(AppTexts.barcodePrintSettings, 'إعدادات طباعة الباركود');
  String get selectWhatToIncludeInPrintedBarcodes => getText(
    AppTexts.selectWhatToIncludeInPrintedBarcodes,
    'اختر ما يجب تضمينه في الباركود المطبوع',
  );
  String get sellingPrice => getText(AppTexts.sellingPrice, 'سعر البيع');
  String get productName => getText(AppTexts.productName, 'اسم المنتج');
  String get companyName => getText(AppTexts.companyName, 'اسم الشركة');
  String get serialNumber => getText(AppTexts.serialNumber, 'الرقم التسلسلي');
  String get barcodePreview =>
      getText(AppTexts.barcodePreview, 'معاينة الباركود');
  String get sampleProduct => getText(AppTexts.sampleProduct, 'منتج نموذجي');
  String get serial => getText(AppTexts.serial, 'تسلسلي');
  String get sar => getText(AppTexts.sar, 'ريال سعودي');
  String get sampleSerialNumber =>
      getText(AppTexts.sampleSerialNumber, 'SN-12345');

  // Tax Settings Screen
  String get taxSetting => getText(AppTexts.taxSetting, 'إعدادات الضريبة');
  String get taxSettingsSubtitle =>
      getText(AppTexts.taxSettingsSubtitle, 'إدارة معدلات الضريبة والتكوينات.');
  String get addNewTax => getText(AppTexts.addNewTax, 'إضافة ضريبة جديدة');
  String get arabicName => getText(AppTexts.arabicName, 'الاسم العربي');
  String get englishName => getText(AppTexts.englishName, 'الاسم الإنجليزي');
  String get percentage => getText(AppTexts.percentage, 'النسبة المئوية %');
  String get enterTaxNameInArabic =>
      getText(AppTexts.enterTaxNameInArabic, 'أدخل اسم الضريبة بالعربية');
  String get enterTaxNameInEnglish =>
      getText(AppTexts.enterTaxNameInEnglish, 'أدخل اسم الضريبة بالإنجليزية');
  String get enterTaxRate =>
      getText(AppTexts.enterTaxRate, 'أدخل معدل الضريبة مثال: 15%');
  String get percentageHeader =>
      getText(AppTexts.percentageHeader, 'النسبة المئوية');
  String get options => getText(AppTexts.options, 'الخيارات');
  String get select => getText(AppTexts.select, 'اختر');
  String get vat => getText(AppTexts.vat, 'ضريبة القيمة المضافة');
  String get totalViewInPage =>
      getText(AppTexts.totalViewInPage, 'إجمالي العرض في الصفحة:');

  // User Settings Screen
  String get userSettingsSubtitle => getText(
    AppTexts.userSettingsSubtitle,
    'إدارة معلوماتك الشخصية وإعدادات الحساب.',
  );
  String get personalInformation =>
      getText(AppTexts.personalInformation, 'المعلومات الشخصية');
  String get firstName => getText(AppTexts.firstName, 'الاسم الأول');
  String get lastName => getText(AppTexts.lastName, 'اسم العائلة');
  String get companyEmail =>
      getText(AppTexts.companyEmail, 'بريد الشركة الإلكتروني');
  String get currentPassword =>
      getText(AppTexts.currentPassword, 'كلمة المرور الحالية');
  String get enterNewPassword =>
      getText(AppTexts.enterNewPassword, 'أدخل كلمة المرور الجديدة');
  String get reEnterNewPasswordToConfirm => getText(
    AppTexts.reEnterNewPasswordToConfirm,
    'أعد إدخال كلمة المرور الجديدة للتأكيد',
  );

  // 2FA Settings
  String get twoFactorAuthentication =>
      getText(AppTexts.twoFactorAuthentication, 'المصادقة الثنائية');
  String get scanQrCode => getText(
    AppTexts.scanQrCode,
    'امسح رمز QR باستخدام Google Authenticator أو Microsoft Authenticator',
  );
  String get confirmYour2FACode => getText(
    AppTexts.confirmYour2FACode,
    'أكد رمز المصادقة الثنائية أدناه لتفعيل الحماية',
  );
  String get application6DigitCode =>
      getText(AppTexts.application6DigitCode, 'رمز التطبيق المكون من 6 أرقام');
  String get enterThe6DigitCodeFromApp => getText(
    AppTexts.enterThe6DigitCodeFromApp,
    'أدخل الرمز المكون من 6 أرقام من التطبيق',
  );
  String get disable2FAAuthentication =>
      getText(AppTexts.disable2FAAuthentication, 'تعطيل المصادقة الثنائية');
  String get enable2FAAuthentication =>
      getText(AppTexts.enable2FAAuthentication, 'تفعيل المصادقة الثنائية');

  // Payment Terms Screen
  String get paymentTermsSubtitle => getText(
    AppTexts.paymentTermsSubtitle,
    'إدارة شروط وبنود الدفع لفواتيرك.',
  );
  String get addPaymentCondition =>
      getText(AppTexts.addPaymentCondition, 'إضافة شرط دفع');
  String get paymentCondition =>
      getText(AppTexts.paymentCondition, 'شرط الدفع');
  String get enterPaymentConditionName =>
      getText(AppTexts.enterPaymentConditionName, 'أدخل اسم شرط الدفع');
  String get paymentConditionExample => getText(
    AppTexts.paymentConditionExample,
    'مثال: "30 يوم"، "نفس اليوم"، "60 يوم"',
  );
  String get numberOfDaysDue =>
      getText(AppTexts.numberOfDaysDue, 'عدد الأيام المستحقة');
  String get enterNumberOfDays =>
      getText(AppTexts.enterNumberOfDays, 'أدخل عدد الأيام');
  String get daysAfterIssuingInvoicePaymentIsDue => getText(
    AppTexts.daysAfterIssuingInvoicePaymentIsDue,
    'الأيام بعد إصدار الفاتورة يكون الدفع مستحق',
  );
  String get paymentTermDescription =>
      getText(AppTexts.paymentTermDescription, 'الوصف');
  String get enterDescriptionOptional =>
      getText(AppTexts.enterDescriptionOptional, 'أدخل الوصف (اختياري)');
  String get addShortDescriptionToClarifyPaymentTerm => getText(
    AppTexts.addShortDescriptionToClarifyPaymentTerm,
    'أضف وصفاً قصيراً لتوضيح شرط الدفع هذا',
  );

  // Payments Screen
  String get paymentOverview =>
      getText(AppTexts.paymentOverview, 'نظرة عامة على المدفوعات');
  String get totalPendingInvoices =>
      getText(AppTexts.totalPendingInvoices, 'إجمالي الفواتير المعلقة');
  String get searchAndFilter =>
      getText(AppTexts.searchAndFilter, 'البحث والتصفية');
  String get enterReferenceNumber =>
      getText(AppTexts.enterReferenceNumber, 'أدخل رقم المرجع');
  String get enterClientName =>
      getText(AppTexts.enterClientName, 'أدخل اسم العميل');
  String get allStatus => getText(AppTexts.allStatus, 'جميع الحالات');
  String get minValue => getText(AppTexts.minValue, 'الحد الأدنى للقيمة');
  String get maxValue => getText(AppTexts.maxValue, 'الحد الأقصى للقيمة');
  String get search => getText(AppTexts.search, 'بحث');
  String get reset => getText(AppTexts.reset, 'إعادة تعيين');
  String get ref => getText(AppTexts.ref, 'المرجع');
  String get clientName => getText(AppTexts.clientName, 'اسم العميل');
  String get issueDate => getText(AppTexts.issueDate, 'تاريخ الإصدار');

  // Clients Screen
  String get typeLegalNameOfCompany =>
      getText(AppTexts.typeLegalNameOfCompany, 'اكتب الاسم القانوني للشركة');
  String get enterClientReferenceNumber =>
      getText(AppTexts.enterClientReferenceNumber, 'أدخل رقم مرجع العميل');
  String get enterClientsTaxNumber =>
      getText(AppTexts.enterClientsTaxNumber, 'أدخل الرقم الضريبي للعميل');
  String get phone => getText(AppTexts.phone, 'الهاتف');
  String get latePayments =>
      getText(AppTexts.latePayments, 'المدفوعات المتأخرة');
  String get totalBalance => getText(AppTexts.totalBalance, 'إجمالي الرصيد');
  String get perPage => getText(AppTexts.perPage, 'لكل صفحة');

  // Products Screen
  String get enterProductSerialNumber =>
      getText(AppTexts.enterProductSerialNumber, 'أدخل الرقم التسلسلي للمنتج');
  String get searchByProductName =>
      getText(AppTexts.searchByProductName, 'البحث باسم المنتج');
  String get enterBarcodeNumber =>
      getText(AppTexts.enterBarcodeNumber, 'أدخل رقم الباركود');
  String get selectCategory => getText(AppTexts.selectCategory, 'اختر فئة');
  String get allCategories => getText(AppTexts.allCategories, 'الكل');
  String get invalidCategory =>
      getText(AppTexts.invalidCategory, 'يرجى اختيار فئة صالحة');
  String get serialNo => getText(AppTexts.serialNo, 'الرقم التسلسلي');
  String get product => getText(AppTexts.product, 'المنتج');
  String get price => getText(AppTexts.price, 'السعر');

  // Invoices Screen
  String get paidInvoices =>
      getText(AppTexts.paidInvoices, 'الفواتير المدفوعة');
  String get pendingInvoices =>
      getText(AppTexts.pendingInvoices, 'الفواتير المعلقة');
  String get draftInvoices =>
      getText(AppTexts.draftInvoices, 'مسودات الفواتير');
  String get draft => getText(AppTexts.draft, 'مسودة');
  String get total => getText(AppTexts.total, 'الإجمالي');
  String get noInvoicesFound =>
      getText(AppTexts.noInvoicesFound, 'لم يتم العثور على فواتير');
  String get dateFormatPlaceholder =>
      getText(AppTexts.dateFormatPlaceholder, 'مم/يوم/سنة');
  String get amount => getText(AppTexts.amount, 'المبلغ');
  String get client => getText(AppTexts.client, 'العميل');
  String get description => getText(AppTexts.description, 'الوصف');
  String get dueDate => getText(AppTexts.dueDate, 'تاريخ الاستحقاق');
  String get productItems => getText(AppTexts.productItems, 'عناصر المنتج');
  String get qty => getText(AppTexts.qty, 'الكمية');
  String get discount => getText(AppTexts.discount, 'الخصم');
  String get discountFixed => getText(AppTexts.discountFixed, 'محدد');
  String get discountValue => getText(AppTexts.discountValue, 'قيمة الخصم');
  String get termsAndConditions =>
      getText(AppTexts.termsAndConditions, 'الشروط والأحكام');
  String get addProduct => getText(AppTexts.addProduct, 'إضافة منتج');
  String get selectClient => getText(AppTexts.selectClient, 'اختر العميل');
  String get noProductsAdded =>
      getText(AppTexts.noProductsAdded, 'لم تتم إضافة منتجات');
  String get unknownState => getText(AppTexts.unknownState, 'حالة غير معروفة');
  String get pleaseSelectClient =>
      getText(AppTexts.pleaseSelectClient, 'يرجى اختيار عميل');
  String get pleaseSelectIssueDate =>
      getText(AppTexts.pleaseSelectIssueDate, 'يرجى اختيار تاريخ الإصدار');
  String get pleaseSelectPaymentTerm => getText(
      AppTexts.pleaseSelectPaymentTerm, 'يرجى اختيار شرط الدفع');
  String get pleaseAddAtLeastOneProduct => getText(
    AppTexts.pleaseAddAtLeastOneProduct,
    'يرجى إضافة منتج واحد على الأقل',
  );
  String get createInvoice => getText(AppTexts.createInvoice, 'إنشاء فاتورة');
  String get invoiceCreatedSuccessfully =>
      getText(AppTexts.invoiceCreatedSuccessfully, 'تم إنشاء الفاتورة بنجاح');
  String get enterInvoiceDescription =>
      getText(AppTexts.enterInvoiceDescription, 'أدخل وصف الفاتورة');
  String get enterTermsAndConditions =>
      getText(AppTexts.enterTermsAndConditions, 'أدخل الشروط والأحكام');
  String get enterNotes => getText(AppTexts.enterNotes, 'أدخل الملاحظات');
  String get notes => getText(AppTexts.notes, 'الملاحظات');
  String get selectDate => getText(AppTexts.selectDate, 'اختر التاريخ');
  String get invoiceSettingsNotConfigured => getText(
    AppTexts.invoiceSettingsNotConfigured,
    'إعدادات الفاتورة غير مهيأة',
  );
  String get configureInvoiceSettingsBeforeCreating => getText(
    AppTexts.configureInvoiceSettingsBeforeCreating,
    'يرجى تهيئة إعدادات الفاتورة قبل إنشاء فاتورة جديدة.',
  );
  String get goToInvoiceSettings =>
      getText(AppTexts.goToInvoiceSettings, 'الذهاب إلى إعدادات الفاتورة');
  String get dates => getText(AppTexts.dates, 'التواريخ');
  String get pleaseSelect => getText(AppTexts.pleaseSelect, 'يرجى اختيار');
  String get pricingInformation =>
      getText(AppTexts.pricingInformation, 'معلومات التسعير');
  String get barcodeInformation =>
      getText(AppTexts.barcodeInformation, 'معلومات الباركود');
  String get unit => getText(AppTexts.unit, 'الوحدة');
  String get tax => getText(AppTexts.tax, 'الضريبة');
  String get barcode => getText(AppTexts.barcode, 'الباركود');
  String get pleaseSelectProductType =>
      getText(AppTexts.pleaseSelectProductType, 'يرجى اختيار نوع المنتج');

  // Routing
  String get routeNotFound =>
      getText(AppTexts.routeNotFound, 'المسار غير موجود');

  // Auth Error Dialog
  String get sessionExpired => getText(AppTexts.sessionExpired, 'انتهت الجلسة');
  String get sessionExpiredMessage => getText(
    AppTexts.sessionExpiredMessage,
    'انتهت جلستك. يرجى تسجيل الدخول مرة أخرى للمتابعة.',
  );
  String get loginAgain =>
      getText(AppTexts.loginAgain, 'تسجيل الدخول مرة أخرى');

  // Client Details Screen
  String get retry => getText(AppTexts.retry, 'إعادة المحاولة');
  String get companyLegalNameAr =>
      getText(AppTexts.companyLegalNameAr, 'الاسم القانوني للشركة (عربي)');
  String get companyLegalNameEn =>
      getText(AppTexts.companyLegalNameEn, 'الاسم القانوني للشركة (إنجليزي)');
  String get taxNumber => getText(AppTexts.taxNumber, 'الرقم الضريبي');
  String get address => getText(AppTexts.address, 'العنوان');
  String get nationalAddress =>
      getText(AppTexts.nationalAddress, 'العنوان الوطني');
  String get company => getText(AppTexts.company, 'شركة');
  String get individual => getText(AppTexts.individual, 'فرد');
  String get contactInformation =>
      getText(AppTexts.contactInformation, 'معلومات الاتصال');
  String get secondaryEmail =>
      getText(AppTexts.secondaryEmail, 'البريد الإلكتروني الثانوي');
  String get secondaryPhone =>
      getText(AppTexts.secondaryPhone, 'الهاتف الثانوي');
  String get financialInformation =>
      getText(AppTexts.financialInformation, 'المعلومات المالية');
  String get totalInvoices =>
      getText(AppTexts.totalInvoices, 'إجمالي الفواتير');
  String get bankingInformation =>
      getText(AppTexts.bankingInformation, 'المعلومات المصرفية');
  String get ibanNumber => getText(AppTexts.ibanNumber, 'رقم الآيبان');
  String get documents => getText(AppTexts.documents, 'المستندات');
  String get history => getText(AppTexts.history, 'السجل');
  String get deleteClient => getText(AppTexts.deleteClient, 'حذف العميل');
  String get deleteClientConfirmation => getText(
    AppTexts.deleteClientConfirmation,
    'هل أنت متأكد من حذف هذا العميل؟ لا يمكن التراجع عن هذا الإجراء.',
  );
  String get cancel => getText(AppTexts.cancel, 'إلغاء');
  String get delete => getText(AppTexts.delete, 'حذف');
  String get clientDeletedSuccessfully =>
      getText(AppTexts.clientDeletedSuccessfully, 'تم حذف العميل بنجاح');

  // Edit Client Screen
  String get editClient => getText(AppTexts.editClient, 'تعديل العميل');
  String get clientInformation =>
      getText(AppTexts.clientInformation, 'معلومات العميل');
  String get clientNameRequired =>
      getText(AppTexts.clientNameRequired, 'اسم العميل مطلوب');
  String get clientNameMaxLength => getText(
    AppTexts.clientNameMaxLength,
    'يجب أن يكون اسم العميل أقل من 255 حرف',
  );
  String get companyLegalNameArRequired => getText(
    AppTexts.companyLegalNameArRequired,
    'الاسم القانوني للشركة (عربي) مطلوب',
  );
  String get companyLegalNameEnRequired => getText(
    AppTexts.companyLegalNameEnRequired,
    'الاسم القانوني للشركة (إنجليزي) مطلوب',
  );
  String get maxLength255 =>
      getText(AppTexts.maxLength255, 'يجب أن يكون أقل من 255 حرف');
  String get taxNumberRequired =>
      getText(AppTexts.taxNumberRequired, 'الرقم الضريبي مطلوب');
  String get taxNumberMustBe15Digits => getText(
    AppTexts.taxNumberMustBe15Digits,
    'يجب أن يتكون الرقم الضريبي من 15 رقمًا',
  );
  String get taxNumberMustContainOnlyDigits => getText(
    AppTexts.taxNumberMustContainOnlyDigits,
    'يجب أن يحتوي الرقم الضريبي على أرقام فقط',
  );
  String get taxNumberMustBeUnique => getText(
    AppTexts.taxNumberMustBeUnique,
    'يجب أن يكون الرقم الضريبي فريدًا.',
  );
  String get streetAddress1 =>
      getText(AppTexts.streetAddress1, 'عنوان الشارع 1 *');
  String get streetAddressRequired =>
      getText(AppTexts.streetAddressRequired, 'عنوان الشارع مطلوب');
  String get streetAddress2 =>
      getText(AppTexts.streetAddress2, 'عنوان الشارع 2');
  String get website => getText(AppTexts.website, 'الموقع الإلكتروني');
  String get pleaseEnterValidUrl =>
      getText(AppTexts.pleaseEnterValidUrl, 'يرجى إدخال رابط صحيح');
  String get cityRequired => getText(AppTexts.cityRequired, 'المدينة مطلوبة');
  String get isCompany => getText(AppTexts.isCompany, 'شركة');
  String get clientStatus => getText(AppTexts.clientStatus, 'حالة العميل');
  String get primaryContactNumber =>
      getText(AppTexts.primaryContactNumber, 'رقم الاتصال الأساسي *');
  String get primaryContactNumberRequired => getText(
    AppTexts.primaryContactNumberRequired,
    'رقم الاتصال الأساسي مطلوب',
  );
  String get maxLength20 =>
      getText(AppTexts.maxLength20, 'يجب أن يكون أقل من 20 حرف');
  String get secondaryContactNumber =>
      getText(AppTexts.secondaryContactNumber, 'رقم الاتصال الثانوي');
  String get primaryContactEmail =>
      getText(AppTexts.primaryContactEmail, 'البريد الإلكتروني الأساسي *');
  String get primaryContactEmailRequired => getText(
    AppTexts.primaryContactEmailRequired,
    'البريد الإلكتروني الأساسي مطلوب',
  );
  String get secondaryContactEmail =>
      getText(AppTexts.secondaryContactEmail, 'البريد الإلكتروني الثانوي');
  String get bank => getText(AppTexts.bank, 'البنك');
  String get maxLength50 =>
      getText(AppTexts.maxLength50, 'يجب أن يكون أقل من 50 حرف');
  String get zatcaRegistration => getText(
    AppTexts.zatcaRegistration,
    'تسجيل الهيئة العامة للزكاة والضريبة',
  );
  String get updateClient => getText(AppTexts.updateClient, 'تحديث العميل');
  String get clientUpdatedSuccessfully =>
      getText(AppTexts.clientUpdatedSuccessfully, 'تم تحديث العميل بنجاح');
  String get noFileSelected =>
      getText(AppTexts.noFileSelected, 'لم يتم اختيار ملف');
  String get change => getText(AppTexts.change, 'تغيير');
  String get upload => getText(AppTexts.upload, 'تحميل');
  String get errorPickingFile =>
      getText(AppTexts.errorPickingFile, 'خطأ في اختيار الملف');
  String get cannotOpenDocument =>
      getText(AppTexts.cannotOpenDocument, 'لا يمكن فتح المستند');
  String get errorOpeningDocument =>
      getText(AppTexts.errorOpeningDocument, 'خطأ في فتح المستند');
  String get canBeChanged => getText(AppTexts.canBeChanged, 'يمكن تغييره');
  String get cantBeChanged => getText(AppTexts.cantBeChanged, 'لا يمكن تغييره');
  String get invoiceReferenceCanBeChangedDescription => getText(
    AppTexts.invoiceReferenceCanBeChangedDescription,
    'السماح بتعديل مرجع الفاتورة يدوياً.',
  );
  String get invoiceReferenceFixedDescription => getText(
    AppTexts.invoiceReferenceFixedDescription,
    'إبقاء مرجع الفاتورة ثابتاً لجميع الفواتير.',
  );
  String get cropImage => getText(AppTexts.cropImage, 'قص الصورة');
  String get amountPlaceholder => getText(AppTexts.amountPlaceholder, '0.00');

  // Clients Screen
  String get editClientMenu => getText(AppTexts.editClientMenu, 'تعديل العميل');
  String get deleteClientMenu =>
      getText(AppTexts.deleteClientMenu, 'حذف العميل');
  String get noClientsFound =>
      getText(AppTexts.noClientsFound, 'لم يتم العثور على عملاء');
  String get addNewClient => getText(AppTexts.addNewClient, 'إضافة عميل جديد');
  String get quickAddClient => getText(AppTexts.quickAddClient, 'إضافة عميل سريع');
  String get createClient => getText(AppTexts.createClient, 'إنشاء عميل');
  String get clientCreatedSuccessfully =>
      getText(AppTexts.clientCreatedSuccessfully, 'تم إنشاء العميل بنجاح');

  // Products Screen
  String get noProductsFound =>
      getText(AppTexts.noProductsFound, 'لم يتم العثور على منتجات');
  String get deleteProduct => getText(AppTexts.deleteProduct, 'حذف المنتج');
  String get deleteProductConfirmation => getText(
    AppTexts.deleteProductConfirmation,
    'هل أنت متأكد من حذف هذا المنتج؟',
  );
  String get deleteProductType =>
      getText(AppTexts.deleteProductType, 'حذف نوع المنتج');
  String get deleteProductTypeConfirmation => getText(
    AppTexts.deleteProductTypeConfirmation,
    'هل أنت متأكد من رغبتك في حذف نوع المنتج هذا؟',
  );
  String get productDeletedSuccessfully =>
      getText(AppTexts.productDeletedSuccessfully, 'تم حذف المنتج بنجاح');
  String get editProduct => getText(AppTexts.editProduct, 'تعديل المنتج');
  String get updateProduct => getText(AppTexts.updateProduct, 'تحديث المنتج');
  String get productUpdatedSuccessfully =>
      getText(AppTexts.productUpdatedSuccessfully, 'تم تحديث المنتج بنجاح');
  String get productCreatedSuccessfully =>
      getText(AppTexts.productCreatedSuccessfully, 'تم إنشاء المنتج بنجاح');
  String get nameEnglish => getText(AppTexts.nameEnglish, 'الاسم (إنجليزي)');
  String get nameArabic => getText(AppTexts.nameArabic, 'الاسم (عربي)');
  String get descriptionEnglish =>
      getText(AppTexts.descriptionEnglish, 'الوصف (إنجليزي)');
  String get descriptionArabic =>
      getText(AppTexts.descriptionArabic, 'الوصف (عربي)');
  String get unitMeasure => getText(AppTexts.unitMeasure, 'مقياس الوحدة');
  String get productTypeOptional =>
      getText(AppTexts.productTypeOptional, 'نوع المنتج (اختياري)');
  String get unitPrice => getText(AppTexts.unitPrice, 'سعر الوحدة');
  String get barcodeText => getText(AppTexts.barcodeText, 'نص الباركود');
  String get barcodeImage => getText(AppTexts.barcodeImage, 'صورة الباركود');
  String get pleaseEnterProductNameEnglish => getText(
    AppTexts.pleaseEnterProductNameEnglish,
    'يرجى إدخال اسم المنتج بالإنجليزية',
  );
  String get pleaseEnterProductNameArabic => getText(
    AppTexts.pleaseEnterProductNameArabic,
    'يرجى إدخال اسم المنتج بالعربية',
  );
  String get nameMustBeLessThan255 => getText(
    AppTexts.nameMustBeLessThan255,
    'يجب أن يكون الاسم أقل من 255 حرف',
  );
  String get invalidEnglishName => getText(
    AppTexts.invalidEnglishName,
    'يُسمح فقط بالأحرف الإنجليزية والأرقام والمسافات',
  );
  String get invalidArabicName => getText(
    AppTexts.invalidArabicName,
    'يُسمح فقط بالأحرف العربية والأرقام والمسافات',
  );
  String get pleaseEnterDescriptionEnglish => getText(
    AppTexts.pleaseEnterDescriptionEnglish,
    'يرجى إدخال الوصف بالإنجليزية',
  );
  String get pleaseEnterDescriptionArabic => getText(
    AppTexts.pleaseEnterDescriptionArabic,
    'يرجى إدخال الوصف بالعربية',
  );
  String get pleaseSelectUnitMeasure =>
      getText(AppTexts.pleaseSelectUnitMeasure, 'يرجى اختيار مقياس الوحدة');
  String get pleaseSelectTaxSetting =>
      getText(AppTexts.pleaseSelectTaxSetting, 'يرجى اختيار إعدادات الضريبة');
  String get pleaseEnterUnitPrice =>
      getText(AppTexts.pleaseEnterUnitPrice, 'يرجى إدخال سعر الوحدة');
  String get pleaseEnterValidNumber =>
      getText(AppTexts.pleaseEnterValidNumber, 'يرجى إدخال رقم صحيح');
  String get pleaseEnterSerialNumber =>
      getText(AppTexts.pleaseEnterSerialNumber, 'يرجى إدخال الرقم التسلسلي');
  String get serialNumberMustBe10Characters => getText(
    AppTexts.serialNumberMustBe10Characters,
    'يجب أن يكون الرقم التسلسلي 10 أحرف بالضبط',
  );
  String get pleaseEnterBarcodeText =>
      getText(AppTexts.pleaseEnterBarcodeText, 'يرجى إدخال نص الباركود');
  String get barcodeTextMustBeLessThan25 => getText(
    AppTexts.barcodeTextMustBeLessThan25,
    'يجب أن يكون نص الباركود أقل من 25 حرف',
  );
  String get pleaseEnterBarcodeImage =>
      getText(AppTexts.pleaseEnterBarcodeImage, 'يرجى إدخال صورة الباركود');

  // Invoice Details Screen
  String get invoiceDetails =>
      getText(AppTexts.invoiceDetails, 'تفاصيل الفاتورة');
  String get editInvoice => getText(AppTexts.editInvoice, 'تعديل الفاتورة');
  String get deleteInvoice => getText(AppTexts.deleteInvoice, 'حذف الفاتورة');
  String get deleteInvoiceConfirmation => getText(
    AppTexts.deleteInvoiceConfirmation,
    'هل أنت متأكد من حذف هذه الفاتورة؟ لا يمكن التراجع عن هذا الإجراء.',
  );
  String get invoiceUpdatedSuccessfully =>
      getText(AppTexts.invoiceUpdatedSuccessfully, 'تم تحديث الفاتورة بنجاح');
  String get invoiceDeletedSuccessfully =>
      getText(AppTexts.invoiceDeletedSuccessfully, 'تم حذف الفاتورة بنجاح');
  String get invoiceDescription =>
      getText(AppTexts.invoiceDescription, 'الوصف');
  String get invoiceNotes => getText(AppTexts.invoiceNotes, 'ملاحظات');
  String get updateInvoice => getText(AppTexts.updateInvoice, 'تحديث الفاتورة');
  String get pendingStatus => getText(AppTexts.pendingStatus, 'معلق');
  String get paidStatus => getText(AppTexts.paidStatus, 'مدفوع');
  String get cancelledStatus => getText(AppTexts.cancelledStatus, 'ملغى');
  String get draftStatus => getText(AppTexts.draftStatus, 'مسودة');
  String get partiallyStatus => getText(AppTexts.partiallyStatus, 'جزئي');
  String get failedStatus => getText(AppTexts.failedStatus, 'فشل');
  String get refundedStatus => getText(AppTexts.refundedStatus, 'مسترد');

  // Payments statistics
  String get paymentsStatus =>
      getText(AppTexts.paymentsStatus, 'حالة المدفوعات');

  // Register submission screen
  String get pleaseCorrectTheFollowingErrors => getText(
    AppTexts.pleaseCorrectTheFollowingErrors,
    'الرجاء تصحيح الأخطاء التالية:',
  );

  // Payment Card Widget
  String get amountDue => getText(AppTexts.amountDue, 'المبلغ المستحق');
  String get paidLabel => getText(AppTexts.paidLabel, 'مدفوع');
  String get remaining => getText(AppTexts.remaining, 'المتبقي');
  String get due => getText(AppTexts.due, 'مستحق');

  // Payment Details Screen
  String get paymentDetails => getText(AppTexts.paymentDetails, 'تفاصيل الدفع');
  String get paymentStatusUpdatedSuccessfully => getText(
    AppTexts.paymentStatusUpdatedSuccessfully,
    'تم تحديث حالة الدفع بنجاح',
  );
  String get paymentInformation =>
      getText(AppTexts.paymentInformation, 'معلومات الدفع');
  String get invoiceReference =>
      getText(AppTexts.invoiceReference, 'مرجع الفاتورة');
  String get totalPaid => getText(AppTexts.totalPaid, 'إجمالي المدفوع');
  String get amountRemaining =>
      getText(AppTexts.amountRemaining, 'المبلغ المتبقي');
  String get invoiceInformation =>
      getText(AppTexts.invoiceInformation, 'معلومات الفاتورة');
  String get reference => getText(AppTexts.reference, 'المرجع');
  String get issueDateLabel =>
      getText(AppTexts.issueDateLabel, 'تاريخ الإصدار');
  String get totalAmount => getText(AppTexts.totalAmount, 'المبلغ الإجمالي');
  String get type => getText(AppTexts.type, 'النوع');
  String get clientInformationLabel =>
      getText(AppTexts.clientInformationLabel, 'معلومات العميل');
  String get name => getText(AppTexts.name, 'الاسم');
  String get legalNameEn =>
      getText(AppTexts.legalNameEn, 'الاسم القانوني (EN)');
  String get updateStatus => getText(AppTexts.updateStatus, 'تحديث الحالة');
  String get transactions => getText(AppTexts.transactions, 'المعاملات');
  String get date => getText(AppTexts.date, 'التاريخ');
  String get updatePaymentStatus =>
      getText(AppTexts.updatePaymentStatus, 'تحديث حالة الدفع');
  String get update => getText(AppTexts.update, 'تحديث');

  // Payment Transactions
  String get addPaymentTransaction =>
      getText(AppTexts.addPaymentTransaction, 'إضافة معاملة دفع');
  String get transactionAmount =>
      getText(AppTexts.transactionAmount, 'قيمة المعاملة');
  String get paymentMethodLabel =>
      getText(AppTexts.paymentMethodLabel, 'طريقة المعاملة');
  String get transactionDate =>
      getText(AppTexts.transactionDate, 'تاريخ المعاملة');
  String get proofImageOptional =>
      getText(AppTexts.proofImageOptional, 'صورة الدليل (اختياري)');
  String get uploadImage => getText(AppTexts.uploadImage, 'ارفع صورة');
  String get notesOptional =>
      getText(AppTexts.notesOptional, 'ملاحظات (اختياري)');
  String get transactionCreatedSuccessfully => getText(
    AppTexts.transactionCreatedSuccessfully,
    'تم إضافة معاملة الدفع بنجاح',
  );
  String get transactionDeletedSuccessfully => getText(
    AppTexts.transactionDeletedSuccessfully,
    'تم حذف معاملة الدفع بنجاح',
  );
  String get pleaseEnterTransactionAmount => getText(
    AppTexts.pleaseEnterTransactionAmount,
    'يرجى إدخال قيمة المعاملة',
  );
  String get amountCannotBeZeroOrNegative => getText(
    AppTexts.amountCannotBeZeroOrNegative,
    'يجب أن تكون قيمة المعاملة أكبر من 0.01',
  );
  String get amountCannotExceedRemaining => getText(
    AppTexts.amountCannotExceedRemaining,
    'لا يمكن أن تتجاوز قيمة المعاملة المبلغ المتبقي',
  );
  String get pleaseSelectPaymentMethod =>
      getText(AppTexts.pleaseSelectPaymentMethod, 'يرجى اختيار طريقة المعاملة');
  String get pleaseSelectPaymentDate =>
      getText(AppTexts.pleaseSelectPaymentDate, 'يرجى اختيار تاريخ المعاملة');
  String get paymentDateCannotBeInFuture => getText(
    AppTexts.paymentDateCannotBeInFuture,
    'لا يمكن أن يكون تاريخ المعاملة في المستقبل',
  );
  String get deleteTransaction =>
      getText(AppTexts.deleteTransaction, 'حذف المعاملة');
  String get deleteTransactionConfirmation => getText(
    AppTexts.deleteTransactionConfirmation,
    'هل أنت متأكد أنك تريد حذف هذه المعاملة؟ لا يمكن التراجع عن هذا الإجراء.',
  );
  String get cash => getText(AppTexts.cash, 'نقداً');
  String get bankTransfer => getText(AppTexts.bankTransfer, 'تحويل بنكي');
  String get sadad => getText(AppTexts.sadad, 'سداد');
  String get creditCard => getText(AppTexts.creditCard, 'بطاقة ائتمان');
  String get onlinePayment => getText(AppTexts.onlinePayment, 'دفع إلكتروني');

  // Payments Screen
  String get noPaymentsFound =>
      getText(AppTexts.noPaymentsFound, 'لم يتم العثور على مدفوعات');
  String get tryAdjustingSearchFilters => getText(
    AppTexts.tryAdjustingSearchFilters,
    'حاول تعديل عوامل تصفية البحث',
  );

  // Archive Payments
  String get archivePayments =>
      getText(AppTexts.archivePayments, 'أرشفة المدفوعات');
  String get archivedPayments =>
      getText(AppTexts.archivedPayments, 'المدفوعات المؤرشفة');
  String get noArchivedPaymentsFound => getText(
    AppTexts.noArchivedPaymentsFound,
    'لم يتم العثور على مدفوعات مؤرشفة',
  );

  // Archive Invoices
  String get archivedInvoices =>
      getText(AppTexts.archivedInvoices, 'الفواتير المؤرشفة');

  // Pagination Widget
  String get showing => getText(AppTexts.showing, 'عرض');
  String get of => getText(AppTexts.of, 'من');
  String get page => getText(AppTexts.page, 'صفحة');

  // Theme
  String get darkMode => getText(AppTexts.darkMode, 'الوضع الداكن');

  // Language (Language Switcher)
  String get language => getText(AppTexts.language, 'اللغة');
  String get english => getText(AppTexts.english, 'الإنجليزية');
  String get arabic => getText(AppTexts.arabic, 'العربية');
  String get selectLanguage => getText(AppTexts.selectLanguage, 'اختر اللغة');
  String get enShort => getText(AppTexts.enShort, 'EN');
  String get arShort => getText(AppTexts.arShort, 'AR');

  // MFA Screen
  String get emailOtp => getText(AppTexts.emailOtp, 'رمز البريد الإلكتروني');
  String get authenticatorApp =>
      getText(AppTexts.authenticatorApp, 'تطبيق المصادقة');

  // User Settings / Profile
  String get discard => getText(AppTexts.discard, 'تجاهل');
  String get saveUpdates => getText(AppTexts.saveUpdates, 'حفظ التحديثات');
  String get failedToLoadProfile =>
      getText(AppTexts.failedToLoadProfile, 'فشل تحميل الملف الشخصي');
  String get unexpectedErrorOccurred =>
      getText(AppTexts.unexpectedErrorOccurred, 'حدث خطأ غير متوقع');
  String get userIdNotAvailable =>
      getText(AppTexts.userIdNotAvailable, 'معرف المستخدم غير متاح');
  String get currentPasswordRequiredToChange => getText(
    AppTexts.currentPasswordRequiredToChange,
    'كلمة المرور الحالية مطلوبة لتغيير كلمة المرور',
  );
  String get newPasswordRequired =>
      getText(AppTexts.newPasswordRequired, 'كلمة المرور الجديدة مطلوبة');
  String get newPasswordAndConfirmationDoNotMatch => getText(
    AppTexts.newPasswordAndConfirmationDoNotMatch,
    'كلمة المرور الجديدة والتأكيد غير متطابقتين',
  );
  String get failedToUpdateProfile =>
      getText(AppTexts.failedToUpdateProfile, 'فشل تحديث الملف الشخصي');
  String get pleaseEnter6DigitCode => getText(
    AppTexts.pleaseEnter6DigitCode,
    'يرجى إدخال الرمز المكون من 6 أرقام',
  );
  String get codeMustBe6Digits =>
      getText(AppTexts.codeMustBe6Digits, 'يجب أن يكون الرمز 6 أرقام');
  String get failedToEnable2FA =>
      getText(AppTexts.failedToEnable2FA, 'فشل تفعيل المصادقة الثنائية');
  String get failedToDisable2FA =>
      getText(AppTexts.failedToDisable2FA, 'فشل تعطيل المصادقة الثنائية');
  String get enterCurrentPasswordHint =>
      getText(AppTexts.enterCurrentPasswordHint, 'أدخل كلمة المرور الحالية');

  // Payment Terms
  String get paymentConditionRequired =>
      getText(AppTexts.paymentConditionRequired, 'شرط الدفع مطلوب');
  String get numberOfDaysMustBeValid => getText(
    AppTexts.numberOfDaysMustBeValid,
    'يجب أن يكون عدد الأيام رقماً موجباً صالحاً',
  );
  String get paymentTermDeletedSuccessfully => getText(
    AppTexts.paymentTermDeletedSuccessfully,
    'تم حذف شرط الدفع بنجاح',
  );
  String get paymentTermUpdatedSuccessfully => getText(
    AppTexts.paymentTermUpdatedSuccessfully,
    'تم تحديث شرط الدفع بنجاح',
  );
  String get paymentTermCreatedSuccessfully => getText(
    AppTexts.paymentTermCreatedSuccessfully,
    'تم إنشاء شرط الدفع بنجاح',
  );
  String get failedToLoadPaymentTerms =>
      getText(AppTexts.failedToLoadPaymentTerms, 'فشل تحميل شروط الدفع');
  String get failedToSavePaymentTerm =>
      getText(AppTexts.failedToSavePaymentTerm, 'فشل حفظ شرط الدفع');
  String get failedToDeletePaymentTerm =>
      getText(AppTexts.failedToDeletePaymentTerm, 'فشل حذف شرط الدفع');
  String get failedToUpdatePaymentTerm =>
      getText(AppTexts.failedToUpdatePaymentTerm, 'فشل تحديث شرط الدفع');
  String get deletePaymentTerm =>
      getText(AppTexts.deletePaymentTerm, 'حذف شرط الدفع');
  String get deletePaymentTermConfirmation => getText(
    AppTexts.deletePaymentTermConfirmation,
    'هل أنت متأكد من حذف شرط الدفع هذا؟ لا يمكن التراجع عن هذا الإجراء.',
  );

  // General
  String get close => getText(AppTexts.close, 'إغلاق');
  String get create => getText(AppTexts.create, 'إنشاء');
  String get add => getText(AppTexts.add, 'إضافة');
  String get active => getText(AppTexts.active, 'نشط');
  String get inactive => getText(AppTexts.inactive, 'غير نشط');
  String get status => getText(AppTexts.status, 'الحالة');
  String get activate => getText(AppTexts.activate, 'تفعيل');
  String get deactivate => getText(AppTexts.deactivate, 'إلغاء التفعيل');
  String get edit => getText(AppTexts.edit, 'تعديل');
  String get noPaymentTermsFound =>
      getText(AppTexts.noPaymentTermsFound, 'لم يتم العثور على شروط دفع');
  String get errorPreparingForm =>
      getText(AppTexts.errorPreparingForm, 'خطأ في إعداد النموذج');
  String get operationalData =>
      getText(AppTexts.operationalData, 'البيانات التشغيلية');
  String get contactPerson => getText(AppTexts.contactPerson, 'جهة الاتصال');
  String get companyProfile => getText(AppTexts.companyProfile, 'ملف الشركة');
  String get companyProfileUpdatedSuccessfully => getText(
    AppTexts.companyProfileUpdatedSuccessfully,
    'تم تحديث ملف الشركة بنجاح',
  );
  String get saving => getText(AppTexts.saving, 'جاري الحفظ...');
  String get companyAddress => getText(AppTexts.companyAddress, 'عنوان الشركة');
  String get streetAddress2Optional =>
      getText(AppTexts.streetAddress2Optional, 'العنوان الثاني (اختياري)');
  String get streetAddress1Hint =>
      getText(AppTexts.streetAddress1Hint, '123 Business Boulevard');
  String get streetAddress2Hint =>
      getText(AppTexts.streetAddress2Hint, 'Suite 400');
  String get selectCity => getText(AppTexts.selectCity, 'اختر المدينة');
  String get companyNameCantBeChanged =>
      getText(AppTexts.companyNameCantBeChanged, 'لا يمكن تغيير اسم الشركة.');
  String get telephoneCantBeChanged =>
      getText(AppTexts.telephoneCantBeChanged, 'لا يمكن تغيير رقم الهاتف.');
  String get taxNumberCantBeEdited => getText(
    AppTexts.taxNumberCantBeEdited,
    'لا يمكن تعديل الرقم الضريبي المسجل.',
  );
  String get settingsSavedSuccessfully =>
      getText(AppTexts.settingsSavedSuccessfully, 'تم حفظ الإعدادات بنجاح');
  String get noTaxSettingsFound =>
      getText(AppTexts.noTaxSettingsFound, 'لم يتم العثور على إعدادات ضريبية');
  String get taxAddedSuccessfully =>
      getText(AppTexts.taxAddedSuccessfully, 'تمت إضافة الضريبة بنجاح');
  String get pleaseEnterArabicNameEnglishNameAndPercentage => getText(
    AppTexts.pleaseEnterArabicNameEnglishNameAndPercentage,
    'يرجى إدخال الاسم بالعربية والاسم بالإنجليزية والنسبة المئوية',
  );

  // Router / Navigation
  String get invoiceIdRequired =>
      getText(AppTexts.invoiceIdRequired, 'معرف الفاتورة مطلوب');
  String get clientIdRequired =>
      getText(AppTexts.clientIdRequired, 'معرف العميل مطلوب');
  String get productIdRequired =>
      getText(AppTexts.productIdRequired, 'معرف المنتج مطلوب');
  String get paymentIdRequired =>
      getText(AppTexts.paymentIdRequired, 'معرف الدفع مطلوب');
}
