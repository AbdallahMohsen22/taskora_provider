// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ar locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'ar';

  static String m0(product) => "عن المنتج <a>(${product})</a>";

  static String m1(amount) =>
      "سيتم خصم مبلغ قدره ${amount} ريال سعودي للتحقق من بطاقتك. سيتم استرداد المبلغ فورًا";

  static String m2(errCode) => "خطأ: ${errCode}";

  static String m3(date) => "${date} ساعة";

  static String m4(invoiceNo) => "الفاتورة رقم #${invoiceNo}";

  static String m5(meter) => "${meter} متر";

  static String m6(orderNumber) => "رقم الطلب ${orderNumber}";

  static String m7(email) => "تم إرسال رمز التحقق إلى ${email}";

  static String m8(product) => "تفاصيل المنتج <a>(${product})</a>";

  static String m9(amount) => "${amount} ريال";

  static String m10(id) => "الرقم الضريبي: ${id}";

  static String m11(count) =>
      "${Intl.plural(count, one: 'منذ يوم واحد', other: 'منذ ${count} أيام')}";

  static String m12(count) =>
      "${Intl.plural(count, one: 'منذ ساعة واحدة', other: 'منذ ${count} ساعات')}";

  static String m13(count) =>
      "${Intl.plural(count, one: 'منذ دقيقة واحدة', other: 'منذ ${count} دقائق')}";

  static String m14(count) =>
      "${Intl.plural(count, zero: 'الآن', one: 'منذ ثانية واحدة', other: 'منذ ${count} ثوانٍ')}";

  static String m15(vat) => "القيمة المضافة (${vat})";

  static String m16(points) => "لديك ${points} نقطة";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "A_fee_of_SAR_will_be_deducted_from_your_card":
        MessageLookupByLibrary.simpleMessage(
          "سيتم خصم مبلغ 3.67 ريال سعودي للتحقق من بطاقتك. سيتم استرداد المبلغ على الفور",
        ),
    "No_results_found": MessageLookupByLibrary.simpleMessage(
      "لم يتم العثور على نتائج",
    ),
    "The_best_technician_in_your_area_has_been_found":
        MessageLookupByLibrary.simpleMessage("تم العثور على أفضل فني منطقتك"),
    "The_final_price_for_services_will_be_confirmed_after_the_visit_and_completion_of_the_inspection":
        MessageLookupByLibrary.simpleMessage(
          "يتم تأكيد السعر النهائي للخدمات بعد الزيارة والانتهاء من الفحص",
        ),
    "Your_request_has_been_confirmed_and_we_are_searching_for_the_best_technician_in_your_area":
        MessageLookupByLibrary.simpleMessage(
          "تم تأكيد طلبك وجاري البحث عن أفضل فني في منطقتك",
        ),
    "aboutProduct": m0,
    "aboutSupplier": MessageLookupByLibrary.simpleMessage("حول المورد"),
    "about_app": MessageLookupByLibrary.simpleMessage("عن التطبيق"),
    "about_app_description": MessageLookupByLibrary.simpleMessage(
      "\"تاسكورا بروفايدر\" هو تطبيق شامل يربطك بمجموعة واسعة من مزودي الخدمات المنزلية والفنية بكل سهولة واحترافية. سواء كنت بحاجة إلى سباك، فني أجهزة منزلية، مختص في الإلكترونيات، أو أي خدمة أخرى، يوفر لك التطبيق تجربة مرنة وآمنة لحجز الخدمة المناسبة في الوقت الذي تختاره. يهدف \"رغوة بروفايدر\" إلى تسهيل حياتك اليومية من خلال واجهة استخدام بسيطة، وتقييمات شفافة لمزودي الخدمة، وتحديثات لحظية لحالة الطلب.",
    ),
    "about_the_product": MessageLookupByLibrary.simpleMessage("عن المنتج"),
    "accept_order": MessageLookupByLibrary.simpleMessage("قبول الطلب"),
    "accepted": MessageLookupByLibrary.simpleMessage("تم قبول الطلب"),
    "account": MessageLookupByLibrary.simpleMessage("الحساب"),
    "account_number": MessageLookupByLibrary.simpleMessage("رقم الحساب"),
    "account_settings": MessageLookupByLibrary.simpleMessage("إعدادات الحساب"),
    "active": MessageLookupByLibrary.simpleMessage("نشط"),
    "active_auctions": MessageLookupByLibrary.simpleMessage("المزادات النشطة"),
    "ad_address": MessageLookupByLibrary.simpleMessage("عنوان الاعلان"),
    "ad_description": MessageLookupByLibrary.simpleMessage("وصف الاعلان"),
    "ad_details": MessageLookupByLibrary.simpleMessage("تفاصيل الاعلان"),
    "ad_image_conditions": MessageLookupByLibrary.simpleMessage(
      "يجب أن تكون الصور بصيغة JPG أو PNG، بدقة لا تقل عن 600×600 بكسل، وحجم لا يزيد عن 5MB، مع عدم وجود علامات مائية أو شعارات، وعدد الصور المسموح به حتى 10 صور فقط.",
    ),
    "ad_images": MessageLookupByLibrary.simpleMessage("صور الاعلان"),
    "ad_more_attention": MessageLookupByLibrary.simpleMessage(
      "يحظى الإعلان المميز بمزيد من الاهتمام مقارنة بالإعلان البسيط",
    ),
    "ad_number": MessageLookupByLibrary.simpleMessage("رقم الاعلان"),
    "ad_purpose": MessageLookupByLibrary.simpleMessage("غرض الاعلان"),
    "ad_title": MessageLookupByLibrary.simpleMessage("عنوان الاعلان"),
    "add": MessageLookupByLibrary.simpleMessage("اضف"),
    "addRecleanSmartBagToMyOrder": MessageLookupByLibrary.simpleMessage(
      "إضافة شنطة ريكلين الذكية إلى طلبي",
    ),
    "addToCart": MessageLookupByLibrary.simpleMessage("أضف إلى السلة"),
    "add_ad": MessageLookupByLibrary.simpleMessage("اضافة اعلان"),
    "add_auction": MessageLookupByLibrary.simpleMessage("اضافة مزاد"),
    "add_coupon_code": MessageLookupByLibrary.simpleMessage("اضف رمز القسيمه"),
    "add_new_location": MessageLookupByLibrary.simpleMessage("اضافة موقع جديد"),
    "add_video": MessageLookupByLibrary.simpleMessage("اضافة فيديو"),
    "added_value": MessageLookupByLibrary.simpleMessage("رسوم إضافية"),
    "additionalDetergents": MessageLookupByLibrary.simpleMessage(
      "منظفات إضافية",
    ),
    "additionalNotes": MessageLookupByLibrary.simpleMessage("ملاحظات إضافية"),
    "additional_services": MessageLookupByLibrary.simpleMessage("خدمات اضافية"),
    "address": MessageLookupByLibrary.simpleMessage("العنوان"),
    "address_location": MessageLookupByLibrary.simpleMessage("عنوان موقع"),
    "advantages": MessageLookupByLibrary.simpleMessage("المميزات"),
    "advertisement": MessageLookupByLibrary.simpleMessage("اعلان"),
    "advertisements": MessageLookupByLibrary.simpleMessage("اعلانات"),
    "agree": MessageLookupByLibrary.simpleMessage("موافق"),
    "agreeToTermsAndPolicies": MessageLookupByLibrary.simpleMessage(
      "بإنشائك حسابًا، فإنك توافق على جميع <a>الشروط والأحكام</a> و<b>سياسات الخصوصية</b> الخاصة بنا",
    ),
    "airConditioning": MessageLookupByLibrary.simpleMessage("تكييف"),
    "air_conditioning": MessageLookupByLibrary.simpleMessage("تكييف"),
    "alerts": MessageLookupByLibrary.simpleMessage("التنبيهات"),
    "all": MessageLookupByLibrary.simpleMessage("الكل"),
    "all_services_for_home": MessageLookupByLibrary.simpleMessage(
      "جمعنا لك كل الخدمات اللي يحتاجها بيتك",
    ),
    "alreadyHaveAccount": MessageLookupByLibrary.simpleMessage(
      "لديك حساب بالفعل",
    ),
    "alreadyHaveAnAccountLogin": MessageLookupByLibrary.simpleMessage(
      "هل لديك حساب بالفعل؟ <a>تسجيل الدخول</a>",
    ),
    "amount": MessageLookupByLibrary.simpleMessage("المبلغ"),
    "amountWillBeCharged": m1,
    "amount_reserved": MessageLookupByLibrary.simpleMessage(
      "حجز المبلغ عبر Xescrow",
    ),
    "announced_limit": MessageLookupByLibrary.simpleMessage("الحد المعلن"),
    "announced_limit_hint": MessageLookupByLibrary.simpleMessage(
      "توضيح: يخير المعلن في توضيح حد المطلوب وفي حالة الرغبه المشتري، سيقوم بضغط زر \"اشتر الأن\" بالمزاد دون انتظار نهاية العد التنازلي وخصم العربون منه مباشرة",
    ),
    "app_experience": MessageLookupByLibrary.simpleMessage(
      "التجربة العامة للتطبيق",
    ),
    "app_name": MessageLookupByLibrary.simpleMessage("تاسكورا - رغوة"),
    "appliances": MessageLookupByLibrary.simpleMessage("أجهزة منزلية"),
    "approve": MessageLookupByLibrary.simpleMessage("موافقة"),
    "approved_price": MessageLookupByLibrary.simpleMessage(
      "تمت الموافقة على السعر من جهة العميل",
    ),
    "areYouSureYouWantToCloseTheApp": MessageLookupByLibrary.simpleMessage(
      "هل انت متاكد انك تريد اغلاق التطبيق؟",
    ),
    "areYouSureYouWantToContinueOrdering": MessageLookupByLibrary.simpleMessage(
      "متأكد في استمرار الطلب؟",
    ),
    "areYouSureYouWantToKeepOrdering": MessageLookupByLibrary.simpleMessage(
      "هل أنت متأكد أنك تريد الاستمرار في الطلب؟",
    ),
    "are_you_sure_delete_location": MessageLookupByLibrary.simpleMessage(
      "هل انت متاكد انك تريد حذف الموقع؟",
    ),
    "are_you_sure_you_want_to_exit": MessageLookupByLibrary.simpleMessage(
      "هل انت متأكد انك تريد الخروج؟",
    ),
    "are_you_sure_you_want_to_logout": MessageLookupByLibrary.simpleMessage(
      "هل أنت متأكد أنك تريد تسجيل الخروج؟",
    ),
    "aromaticScent": MessageLookupByLibrary.simpleMessage("رائحة عطرية"),
    "auction": MessageLookupByLibrary.simpleMessage("مزاد"),
    "auction_details": MessageLookupByLibrary.simpleMessage("تفاصيل المزاد"),
    "auction_duration": MessageLookupByLibrary.simpleMessage("مدة المزاد"),
    "auction_end_date": MessageLookupByLibrary.simpleMessage(
      "تاريخ انتهاء المزاد",
    ),
    "auction_end_time": MessageLookupByLibrary.simpleMessage(
      "وقت انتهاء المزاد",
    ),
    "auction_images": MessageLookupByLibrary.simpleMessage("صور المزاد"),
    "auction_number": MessageLookupByLibrary.simpleMessage("رقم المزاد"),
    "auction_purpose": MessageLookupByLibrary.simpleMessage("غرض المزاد"),
    "auction_start_date": MessageLookupByLibrary.simpleMessage(
      "تاريخ بدء المزاد",
    ),
    "auction_start_time": MessageLookupByLibrary.simpleMessage(
      "وقت بدء المزاد",
    ),
    "auction_winner": MessageLookupByLibrary.simpleMessage("الفائز"),
    "auctions": MessageLookupByLibrary.simpleMessage("المزادات"),
    "auto_bid_increment": MessageLookupByLibrary.simpleMessage(
      "مزايدة زيادة تلقائية",
    ),
    "auto_increment": MessageLookupByLibrary.simpleMessage("زيادة تلقائية"),
    "automaticPayment": MessageLookupByLibrary.simpleMessage(
      "تفعيل خاصية الدفع الاوتوماتيكي من الرصيد",
    ),
    "available": MessageLookupByLibrary.simpleMessage("متاح"),
    "back": MessageLookupByLibrary.simpleMessage("عودة"),
    "back_to_home": MessageLookupByLibrary.simpleMessage(
      "العودة إلى الصفحة الرئيسية",
    ),
    "bad": MessageLookupByLibrary.simpleMessage("سيئة"),
    "balance": MessageLookupByLibrary.simpleMessage("الرصيد"),
    "balanceAmount": MessageLookupByLibrary.simpleMessage("مبلغ الرصيد"),
    "bank_details": MessageLookupByLibrary.simpleMessage("البيانات البنكية"),
    "bid_increment": MessageLookupByLibrary.simpleMessage(
      "السعر الأدنى للزيادة",
    ),
    "bidding": MessageLookupByLibrary.simpleMessage("مزايدة"),
    "bidding_is_at_a_value_of": MessageLookupByLibrary.simpleMessage(
      "يتم المزايدة بقيمة",
    ),
    "book": MessageLookupByLibrary.simpleMessage("حجز"),
    "book_service": MessageLookupByLibrary.simpleMessage("حجز الخدمة"),
    "booking_details": MessageLookupByLibrary.simpleMessage("تفاصيل الحجز"),
    "brand": MessageLookupByLibrary.simpleMessage("العلامة التجارية"),
    "buy": MessageLookupByLibrary.simpleMessage("شراء"),
    "buy_now": MessageLookupByLibrary.simpleMessage("اشتر الان"),
    "buyerInformation": MessageLookupByLibrary.simpleMessage("معلومات المشتري"),
    "byClickingContinueYouAgreeToAtermsOfUseAnd":
        MessageLookupByLibrary.simpleMessage(
          "بالنقر على متابعة، فإنك توافق على <a>شروط الاستخدام والسياسة</a>",
        ),
    "byCreatingAnAccountYouAgreeToOurTermsConditions":
        MessageLookupByLibrary.simpleMessage(
          "بإنشائك حسابًا، فإنك توافق على <a>الشروط والأحكام</a> و<b>سياسة الخصوصية</b> الخاصة بنا",
        ),
    "call": MessageLookupByLibrary.simpleMessage("اتصال"),
    "cancel": MessageLookupByLibrary.simpleMessage("الغاء"),
    "cancel_order": MessageLookupByLibrary.simpleMessage("الغاء الطلب"),
    "canceled": MessageLookupByLibrary.simpleMessage("تم الالغاء"),
    "car_type": MessageLookupByLibrary.simpleMessage("نوع السيارة"),
    "card_number": MessageLookupByLibrary.simpleMessage("رقم البطاقة البنكية"),
    "carpentry": MessageLookupByLibrary.simpleMessage("نجارة"),
    "cars": MessageLookupByLibrary.simpleMessage("سيارات"),
    "cars_wash": MessageLookupByLibrary.simpleMessage("غسيل السيارات"),
    "cart": MessageLookupByLibrary.simpleMessage("السلة"),
    "cash": MessageLookupByLibrary.simpleMessage("كاش"),
    "cashOnDelivery": MessageLookupByLibrary.simpleMessage(
      "الدفع عند الاستلام",
    ),
    "categories_carpentry": MessageLookupByLibrary.simpleMessage("نجارة"),
    "categories_cleaning": MessageLookupByLibrary.simpleMessage("تنظيف"),
    "categories_home_appliances": MessageLookupByLibrary.simpleMessage(
      "أجهزة منزلية",
    ),
    "categories_installation": MessageLookupByLibrary.simpleMessage("تركيب"),
    "categories_laundry": MessageLookupByLibrary.simpleMessage("Laundry"),
    "categories_plumbing": MessageLookupByLibrary.simpleMessage("سباكة"),
    "categories_security": MessageLookupByLibrary.simpleMessage("أمن وسلامة"),
    "categories_swimming_pool": MessageLookupByLibrary.simpleMessage("سباحة"),
    "categories_tiling": MessageLookupByLibrary.simpleMessage("تبليط"),
    "changePassword": MessageLookupByLibrary.simpleMessage("تغيير كلمة المرور"),
    "change_language": MessageLookupByLibrary.simpleMessage("تغيير اللغة"),
    "chargeYourBalance": MessageLookupByLibrary.simpleMessage("اشحن رصيدك"),
    "checkout": MessageLookupByLibrary.simpleMessage("الدفع"),
    "choose_ad_category": MessageLookupByLibrary.simpleMessage(
      "اختر فئة الاعلان",
    ),
    "choose_category": MessageLookupByLibrary.simpleMessage("اختر الفئة"),
    "choose_package_discount": MessageLookupByLibrary.simpleMessage(
      "اختر الباقة التي تناسبك واحصل على خصم يصل إلى 18% على جميع الخدمات",
    ),
    "choose_payment_method": MessageLookupByLibrary.simpleMessage(
      "اختر طريقة الدفع",
    ),
    "choose_service": MessageLookupByLibrary.simpleMessage("اختر الخدمة"),
    "cleaning": MessageLookupByLibrary.simpleMessage("تنظيف"),
    "clothesAreNotConsideredForYou": MessageLookupByLibrary.simpleMessage(
      "لا تعد الملابس نحسبها عنك",
    ),
    "clothingArrangementMechanism": MessageLookupByLibrary.simpleMessage(
      "آلية ترتيب الملابس",
    ),
    "come_back": MessageLookupByLibrary.simpleMessage("عودة"),
    "comment": MessageLookupByLibrary.simpleMessage("تعليق"),
    "comments": MessageLookupByLibrary.simpleMessage("التعليقات"),
    "commitment_to_deadlines": MessageLookupByLibrary.simpleMessage(
      "الالتزام بالمواعيد",
    ),
    "common_cancel": MessageLookupByLibrary.simpleMessage("إلغاء"),
    "common_confirm": MessageLookupByLibrary.simpleMessage("تأكيد"),
    "common_delete": MessageLookupByLibrary.simpleMessage("حذف"),
    "common_error": MessageLookupByLibrary.simpleMessage("خطأ"),
    "common_next": MessageLookupByLibrary.simpleMessage("التالى"),
    "common_no": MessageLookupByLibrary.simpleMessage("لا"),
    "common_ok": MessageLookupByLibrary.simpleMessage("حسنًا"),
    "common_somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ ما. يرجى إعادة تشغيل التطبيق.",
    ),
    "common_success": MessageLookupByLibrary.simpleMessage("نجاح"),
    "common_yes": MessageLookupByLibrary.simpleMessage("نعم"),
    "complete_booking": MessageLookupByLibrary.simpleMessage(
      "اتمام عمليه الحجز",
    ),
    "complete_order": MessageLookupByLibrary.simpleMessage("اكمال الطلب"),
    "completed": MessageLookupByLibrary.simpleMessage("تم تنفيذ الطلب"),
    "condition": MessageLookupByLibrary.simpleMessage("الحالة"),
    "confirm": MessageLookupByLibrary.simpleMessage("أكيد"),
    "confirmOrder": MessageLookupByLibrary.simpleMessage("اجراء الطلب"),
    "confirm_delete": MessageLookupByLibrary.simpleMessage("تاكيد الحذف"),
    "confirm_location": MessageLookupByLibrary.simpleMessage("تاكيد الموقع"),
    "confirm_order": MessageLookupByLibrary.simpleMessage("تأكيد الطلب"),
    "confirmation": MessageLookupByLibrary.simpleMessage("تأكيد"),
    "contact_the_advertiser": MessageLookupByLibrary.simpleMessage(
      "مراسلة المعلن",
    ),
    "contribute_to_the_development_of_our_services":
        MessageLookupByLibrary.simpleMessage("ساهم بتطوير خدماتنا"),
    "countdown_timer": MessageLookupByLibrary.simpleMessage(
      "العد التنازلي للمزاد",
    ),
    "coupon_code": MessageLookupByLibrary.simpleMessage("رمز القسيمة"),
    "createNewAccount": MessageLookupByLibrary.simpleMessage("إنشاء حساب جديد"),
    "currentOrders": MessageLookupByLibrary.simpleMessage("الطلبات الحالية"),
    "currentPassword": MessageLookupByLibrary.simpleMessage(
      "كلمة المرور الحالية",
    ),
    "currentPasswordIsRequired": MessageLookupByLibrary.simpleMessage(
      "كلمة المرور الحالية مطلوبة",
    ),
    "current_balance": MessageLookupByLibrary.simpleMessage("الرصيد الحالي"),
    "current_location": MessageLookupByLibrary.simpleMessage("الموقع الحالي"),
    "current_price": MessageLookupByLibrary.simpleMessage("السعر الحالى"),
    "currently": MessageLookupByLibrary.simpleMessage("حاليا"),
    "customer_address": MessageLookupByLibrary.simpleMessage("عنوان العميل"),
    "customer_information": MessageLookupByLibrary.simpleMessage(
      "معلومات العميل",
    ),
    "customer_name": MessageLookupByLibrary.simpleMessage("اسم العميل"),
    "customer_rating": MessageLookupByLibrary.simpleMessage("تقييم العميل"),
    "cvv": MessageLookupByLibrary.simpleMessage("CVV"),
    "daily": MessageLookupByLibrary.simpleMessage("يومي"),
    "date": MessageLookupByLibrary.simpleMessage("التاريخ"),
    "deleteAccount": MessageLookupByLibrary.simpleMessage("حذف الحساب"),
    "deleteAccountDescription": MessageLookupByLibrary.simpleMessage(
      "هل أنت متأكد من رغبتك في حذف حسابك؟ هذا الإجراء نهائي وسيؤدي إلى إزالة جميع بياناتك.",
    ),
    "delete_location": MessageLookupByLibrary.simpleMessage("حذف الموقع"),
    "deliveryDate": MessageLookupByLibrary.simpleMessage("تاريخ التسليم"),
    "deliveryFee": MessageLookupByLibrary.simpleMessage("رسوم التوصيل"),
    "descending_auction_fairness": MessageLookupByLibrary.simpleMessage(
      "العدل التنازلي للمزاد:",
    ),
    "details": MessageLookupByLibrary.simpleMessage("تفاصيل"),
    "didNotReceiveTheCode": MessageLookupByLibrary.simpleMessage(
      "لم يصلك الرمز؟ قم بالتواصل الان",
    ),
    "discount": MessageLookupByLibrary.simpleMessage("الخصم"),
    "discount23": MessageLookupByLibrary.simpleMessage("خصم 23 %"),
    "do_you_want_send": MessageLookupByLibrary.simpleMessage(
      "هل تريد ارسال النقود الى",
    ),
    "dontHaveAnAccountAregistera": MessageLookupByLibrary.simpleMessage(
      "ليس لديك حساب؟ <a>سجل الآن</a>",
    ),
    "downloadInvoice": MessageLookupByLibrary.simpleMessage("حمل الفاتورة"),
    "dryClean": MessageLookupByLibrary.simpleMessage("غسيل جاف"),
    "dryCleaning": MessageLookupByLibrary.simpleMessage("غسيل جاف"),
    "ease_of_communication": MessageLookupByLibrary.simpleMessage(
      "سهولة التعامل والتواصل",
    ),
    "ease_of_use": MessageLookupByLibrary.simpleMessage(
      "سهولة التعامل والتواصل",
    ),
    "eightAMToTenAM": MessageLookupByLibrary.simpleMessage("8 مساء - 10 مساء"),
    "eightPMToTenPM": MessageLookupByLibrary.simpleMessage("8 مساء - 10 مساء"),
    "electrical_devices": MessageLookupByLibrary.simpleMessage(
      "اجهزة كهربائية",
    ),
    "electricity": MessageLookupByLibrary.simpleMessage("كهرباء"),
    "email": MessageLookupByLibrary.simpleMessage("البريد الإلكتروني"),
    "enable_location": MessageLookupByLibrary.simpleMessage("تفعيل الموقع"),
    "end_date": MessageLookupByLibrary.simpleMessage("نهايه التاريخ"),
    "end_time": MessageLookupByLibrary.simpleMessage("نهايه الوقت"),
    "ended": MessageLookupByLibrary.simpleMessage("منتهي"),
    "ended_auctions": MessageLookupByLibrary.simpleMessage("المزادات المنتهية"),
    "enterConfirmationCode": MessageLookupByLibrary.simpleMessage(
      "ادخل رمز التأكيد",
    ),
    "enterCurrentPassword": MessageLookupByLibrary.simpleMessage(
      "أدخل كلمة المرور الحالية",
    ),
    "enterNewPassword": MessageLookupByLibrary.simpleMessage(
      "أدخل كلمة المرور الجديدة",
    ),
    "enterTheShippingBalanceAmount": MessageLookupByLibrary.simpleMessage(
      "أدخل مبلغ رصيد الشحن",
    ),
    "enter_mobile": MessageLookupByLibrary.simpleMessage(
      "سجل رقم جوالتا لإرسال رمز التفعيل",
    ),
    "enter_otp": MessageLookupByLibrary.simpleMessage("ادخل رمز OTP"),
    "enter_price": MessageLookupByLibrary.simpleMessage("أدخل السعر"),
    "enter_reason": MessageLookupByLibrary.simpleMessage("أدخل السبب"),
    "error": MessageLookupByLibrary.simpleMessage("خطأ"),
    "errorHandler_badGateway": MessageLookupByLibrary.simpleMessage(
      "بيانات غير صالحة. يرجى المحاولة مرة أخرى.",
    ),
    "errorHandler_badRequest": MessageLookupByLibrary.simpleMessage(
      "طلب غير صالح. حاول مرة أخرى لاحقًا.",
    ),
    "errorHandler_cacheError": MessageLookupByLibrary.simpleMessage(
      "خطأ في ذاكرة التخزين المؤقت. حاول مرة أخرى لاحقًا.",
    ),
    "errorHandler_conflict": MessageLookupByLibrary.simpleMessage(
      "تم العثور على تعارض. حاول مرة أخرى لاحقًا.",
    ),
    "errorHandler_connectionError": MessageLookupByLibrary.simpleMessage(
      "فشل الاتصال بالخادم.",
    ),
    "errorHandler_connectionTimeout": MessageLookupByLibrary.simpleMessage(
      "انتهت مهلة الاتصال بالخادم.",
    ),
    "errorHandler_forbidden": MessageLookupByLibrary.simpleMessage(
      "طلب محظور. حاول مرة أخرى لاحقًا.",
    ),
    "errorHandler_genericError": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ ما. يرجى المحاولة مرة أخرى لاحقًا.",
    ),
    "errorHandler_internalServerError": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ ما. يرجى المحاولة مرة أخرى لاحقًا.",
    ),
    "errorHandler_methodNotAllowed": MessageLookupByLibrary.simpleMessage(
      "غير مدعوم. يرجى المحاولة مرة أخرى لاحقًا.",
    ),
    "errorHandler_movedPermanently": MessageLookupByLibrary.simpleMessage(
      "لم يعد هذا الرابط متاحًا.",
    ),
    "errorHandler_multipleChoices": MessageLookupByLibrary.simpleMessage(
      "يرجى اختيار خيار للمتابعة.",
    ),
    "errorHandler_noContent": MessageLookupByLibrary.simpleMessage(
      "تم بنجاح ولكن بدون محتوى.",
    ),
    "errorHandler_noInternet": MessageLookupByLibrary.simpleMessage(
      "يرجى التحقق من اتصالك بالإنترنت.",
    ),
    "errorHandler_notFound": MessageLookupByLibrary.simpleMessage(
      "لم يتم العثور على الرابط. حاول مرة أخرى لاحقًا.",
    ),
    "errorHandler_paymentRequired": MessageLookupByLibrary.simpleMessage(
      "يتطلب الدفع.",
    ),
    "errorHandler_permanentRedirect": MessageLookupByLibrary.simpleMessage(
      "إعادة توجيه دائمة. لن تتغير الطريقة أو المحتوى.",
    ),
    "errorHandler_receiveTimeout": MessageLookupByLibrary.simpleMessage(
      "انتهت مهلة استقبال البيانات من الخادم.",
    ),
    "errorHandler_requestCancelled": MessageLookupByLibrary.simpleMessage(
      "تم إلغاء الطلب إلى الخادم.",
    ),
    "errorHandler_sendTimeout": MessageLookupByLibrary.simpleMessage(
      "انتهت مهلة إرسال البيانات إلى الخادم.",
    ),
    "errorHandler_serviceUnavailable": MessageLookupByLibrary.simpleMessage(
      "الخادم تحت الصيانة.",
    ),
    "errorHandler_somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ ما.",
    ),
    "errorHandler_success": MessageLookupByLibrary.simpleMessage("نجاح"),
    "errorHandler_timeout": MessageLookupByLibrary.simpleMessage(
      "انتهت مهلة الطلب. حاول مرة أخرى لاحقًا.",
    ),
    "errorHandler_tooManyRequests": MessageLookupByLibrary.simpleMessage(
      "طلبات كثيرة جدًا. يرجى المحاولة مرة أخرى لاحقًا.",
    ),
    "errorHandler_unauthorized": MessageLookupByLibrary.simpleMessage(
      "المستخدم غير مصرح له. حاول مرة أخرى لاحقًا.",
    ),
    "errorHandler_unavailableForLegalReasons":
        MessageLookupByLibrary.simpleMessage("تم رفض الوصول لأسباب قانونية."),
    "errorHandler_unknownError": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ غير معروف.",
    ),
    "errorHandler_unprocessableContent": MessageLookupByLibrary.simpleMessage(
      "بيانات غير قابلة للمعالجة. تحقق وحاول مرة أخرى.",
    ),
    "errorWidgets_errorCode": MessageLookupByLibrary.simpleMessage("رمز الخطأ"),
    "errorWidgets_errorContext": MessageLookupByLibrary.simpleMessage(
      "تفاصيل الخطأ",
    ),
    "errorWidgets_errorOccurred": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ!",
    ),
    "errorWidgets_errorSummary": MessageLookupByLibrary.simpleMessage(
      "ملخص الخطأ",
    ),
    "errorWidgets_exception": MessageLookupByLibrary.simpleMessage("استثناء"),
    "excellent": MessageLookupByLibrary.simpleMessage("ممتازة"),
    "exchangePoints": MessageLookupByLibrary.simpleMessage("استبدال النقاط"),
    "experience_feedback": MessageLookupByLibrary.simpleMessage(
      "كيف كانت تجربتكم معنا",
    ),
    "expiry_date": MessageLookupByLibrary.simpleMessage("تاريخ انتهاء البطاقة"),
    "fabricSoftener": MessageLookupByLibrary.simpleMessage("منعم ملابس"),
    "failed_to_select_location": MessageLookupByLibrary.simpleMessage(
      "فشل تحديد الموقع",
    ),
    "failed_to_set_price": MessageLookupByLibrary.simpleMessage(
      "فشل تحديد السعر",
    ),
    "failed_to_update_order": MessageLookupByLibrary.simpleMessage(
      "فشل تحديث الطلب",
    ),
    "faq": MessageLookupByLibrary.simpleMessage("الاسئلة الشائعة"),
    "fault_location": MessageLookupByLibrary.simpleMessage("مكان العطل"),
    "featured_ad": MessageLookupByLibrary.simpleMessage("اعلان مميز"),
    "featured_ad_date": MessageLookupByLibrary.simpleMessage("20-7-2025"),
    "featured_ad_description": MessageLookupByLibrary.simpleMessage(
      "هي غسالة احدث طراز لعام 2025",
    ),
    "featured_ad_price_after_discount": MessageLookupByLibrary.simpleMessage(
      "200 ر.س",
    ),
    "featured_ad_price_before_discount": MessageLookupByLibrary.simpleMessage(
      "400 ر.س",
    ),
    "featured_ad_title": MessageLookupByLibrary.simpleMessage("غسالة 1500W"),
    "featured_ads_remaining": MessageLookupByLibrary.simpleMessage(
      "الإعلانات المميزة المتبقية:1",
    ),
    "feedback": MessageLookupByLibrary.simpleMessage("تعليق"),
    "female": MessageLookupByLibrary.simpleMessage("انثى"),
    "finalizePayment": MessageLookupByLibrary.simpleMessage("إتمام الدفع"),
    "finished": MessageLookupByLibrary.simpleMessage("انتهى"),
    "firstName": MessageLookupByLibrary.simpleMessage("الاسم الأول"),
    "first_step": MessageLookupByLibrary.simpleMessage("خطوه 1"),
    "fixed_price_services": MessageLookupByLibrary.simpleMessage(
      "خدمات محددة السعر",
    ),
    "folded": MessageLookupByLibrary.simpleMessage("مطبقة"),
    "follow_auction": MessageLookupByLibrary.simpleMessage("متابعة المزاد"),
    "follow_the_auction": MessageLookupByLibrary.simpleMessage("متابعه المزاد"),
    "follow_up_on_the_order": MessageLookupByLibrary.simpleMessage(
      "متابعة الطلب",
    ),
    "for_service_product": MessageLookupByLibrary.simpleMessage(
      "(لمنتج الخدمه)",
    ),
    "forgetPass": MessageLookupByLibrary.simpleMessage("نسيت كلمة المرور"),
    "fourAMToSixAM": MessageLookupByLibrary.simpleMessage("4 صباحا - 06 صباحا"),
    "fourPMToSixPM": MessageLookupByLibrary.simpleMessage("4 مساء - 6 مساء"),
    "free_delivery": MessageLookupByLibrary.simpleMessage("توصيل مجاني"),
    "fullName": MessageLookupByLibrary.simpleMessage("الاسم الكامل"),
    "full_name": MessageLookupByLibrary.simpleMessage("الاسم بالكامل"),
    "furniture_equipment": MessageLookupByLibrary.simpleMessage("معدات اثاث"),
    "general_error": m2,
    "general_noImageAvailable": MessageLookupByLibrary.simpleMessage(
      "لا توجد صورة متاحة",
    ),
    "gift_details": MessageLookupByLibrary.simpleMessage("تفاصيل الهدية"),
    "gift_value": MessageLookupByLibrary.simpleMessage("قيمة الهدية"),
    "good": MessageLookupByLibrary.simpleMessage("جيدة"),
    "grandTotal": MessageLookupByLibrary.simpleMessage("المجموع الكلي"),
    "grid": MessageLookupByLibrary.simpleMessage("شبكة"),
    "hangItOnTheDoorWeTakeItPrepareIt": MessageLookupByLibrary.simpleMessage(
      "علقها على الباب، نأخذها ونعدها، ونغسلها ونرسلك الفاتورة",
    ),
    "hangItUpAndDontMeetTheRepresentativeYouDont":
        MessageLookupByLibrary.simpleMessage(
          "علقها ولا تقابل المندوب وما يحتاج تكون بالبيت",
        ),
    "hanged": MessageLookupByLibrary.simpleMessage("معلقة"),
    "held_balance": MessageLookupByLibrary.simpleMessage("الرصيد المحجوز"),
    "help_improve": MessageLookupByLibrary.simpleMessage("ساهم بتطوير خدماتنا"),
    "help_us_develop_our_services": MessageLookupByLibrary.simpleMessage(
      "ساعدنا بتطوير خدماتنا",
    ),
    "here_are_placed_the_advantages_of_the_pre_selected_product_towards_the_customer":
        MessageLookupByLibrary.simpleMessage(
          "يوضع هنا مزايا المنتج المحدد مسبقا من تجاة العميل",
        ),
    "high": MessageLookupByLibrary.simpleMessage("زياده"),
    "highest_bidder": MessageLookupByLibrary.simpleMessage("المزايد الاعلى"),
    "history": MessageLookupByLibrary.simpleMessage("السجل"),
    "home": MessageLookupByLibrary.simpleMessage("الرئيسية"),
    "hour": m3,
    "household_tools": MessageLookupByLibrary.simpleMessage("ادوات منزلية"),
    "howDoesItWork": MessageLookupByLibrary.simpleMessage("ما هي طريقة العمل؟"),
    "howWasYourExperienceWithUs": MessageLookupByLibrary.simpleMessage(
      "كيف كانت تجربتك معنا؟",
    ),
    "how_to_benefit_from_offers": MessageLookupByLibrary.simpleMessage(
      "كيف يمكن ان استفيد من العروض",
    ),
    "iAgreeToThe": MessageLookupByLibrary.simpleMessage("اوافق على"),
    "iAgreeToTheTermsConditions": MessageLookupByLibrary.simpleMessage(
      "أوافق على <a>الشروط والأحكام</a>",
    ),
    "i_agree_on": MessageLookupByLibrary.simpleMessage("اوافق على"),
    "ifTheOptionIsActivatedTheLaundryWillUseTheAromaticScentIfRequired":
        MessageLookupByLibrary.simpleMessage(
          "في حال تفعيل الخيار سيتم من قبل المغسلة استخدام رايحة الملابس في حال تطلب ذلك.",
        ),
    "ifThisOptionIsActivated": MessageLookupByLibrary.simpleMessage(
      "إذا تم تفعيل هذا الخيار، ستستخدم المغسلة منعم الملابس إذا لزم الأمر",
    ),
    "ifThisOptionIsEnabledTheLaundryWillUseFabricSoftenerIfRequired":
        MessageLookupByLibrary.simpleMessage(
          "في حال تفعيل الخيار سيتم من قبل المغسلة استخدام منعم الملابس في حال تطلب ذلك.",
        ),
    "invoiceNo": m4,
    "iron": MessageLookupByLibrary.simpleMessage("كوي"),
    "ironing": MessageLookupByLibrary.simpleMessage("كوي"),
    "it_is_2_5_km2_away_from_your_location":
        MessageLookupByLibrary.simpleMessage("تبعد عن موقعك 2.5 كم"),
    "language": MessageLookupByLibrary.simpleMessage("اللغة"),
    "lastName": MessageLookupByLibrary.simpleMessage("الاسم الأخير"),
    "laundryAndIroning": MessageLookupByLibrary.simpleMessage("غسيل وكوي"),
    "laundryClothesBlankets": MessageLookupByLibrary.simpleMessage(
      "غسيل ملابس/ بطانيات",
    ),
    "laundryExtras": MessageLookupByLibrary.simpleMessage("إضافات الغسيل"),
    "leave_your_message": MessageLookupByLibrary.simpleMessage("اترك رسالتك"),
    "limitedTimeOffer": MessageLookupByLibrary.simpleMessage(
      "عرض خاص لفتره محدوده",
    ),
    "list": MessageLookupByLibrary.simpleMessage("قائمة"),
    "little": MessageLookupByLibrary.simpleMessage("خفيف"),
    "loading": MessageLookupByLibrary.simpleMessage("جاري التحميل"),
    "located": MessageLookupByLibrary.simpleMessage("تبعد"),
    "location_and_facilities": MessageLookupByLibrary.simpleMessage(
      "الموقع والمرافق العامة",
    ),
    "location_and_public_facilities": MessageLookupByLibrary.simpleMessage(
      "الموقع والمرافق العامة",
    ),
    "location_confirmed": MessageLookupByLibrary.simpleMessage("تاكيد الموقع"),
    "location_deleted_successfully": MessageLookupByLibrary.simpleMessage(
      "تم حذف الموقع بنجاح",
    ),
    "location_ex": MessageLookupByLibrary.simpleMessage(
      " حي اليرموك الرياض، المملكة العربية السعودية",
    ),
    "location_example": MessageLookupByLibrary.simpleMessage(
      "5869 شارع ابي معالي النقاش حي العليا الرياض- المملكة العربية السعودية",
    ),
    "location_saved_successfully": MessageLookupByLibrary.simpleMessage(
      "تم حفظ الموقع بنجاح",
    ),
    "location_selected": MessageLookupByLibrary.simpleMessage(
      "تم اختيار الموقع",
    ),
    "login": MessageLookupByLibrary.simpleMessage("سجل الدخول"),
    "logout": MessageLookupByLibrary.simpleMessage("تسجيل الخروج"),
    "lowest_bid_for_the_advertiser": MessageLookupByLibrary.simpleMessage(
      "الحد الادنى للمعلن",
    ),
    "loyaltyPoints": MessageLookupByLibrary.simpleMessage("نقاط الولاء"),
    "main_orders": MessageLookupByLibrary.simpleMessage("الطلبات الرئيسية"),
    "make_featured_ad": MessageLookupByLibrary.simpleMessage(
      "اجعله اعلان مميز",
    ),
    "male": MessageLookupByLibrary.simpleMessage("ذكر"),
    "mark_all_read": MessageLookupByLibrary.simpleMessage("تعليم الكل كمقروء"),
    "medium": MessageLookupByLibrary.simpleMessage("متوسط"),
    "meeting_delivery": MessageLookupByLibrary.simpleMessage(
      "يتم اللقاء بين الطرفين لتسليم المنتج",
    ),
    "merchant_rating": MessageLookupByLibrary.simpleMessage("تقييم التاجر"),
    "meter": m5,
    "minimumOrderPrice": MessageLookupByLibrary.simpleMessage(
      "الحد الادنى للطلب",
    ),
    "mobile": MessageLookupByLibrary.simpleMessage("الجوال"),
    "monthly_services": MessageLookupByLibrary.simpleMessage("الخدمات الشهرية"),
    "monthly_stats": MessageLookupByLibrary.simpleMessage("احصائياتك الشهرية"),
    "more": MessageLookupByLibrary.simpleMessage("المزيد"),
    "most_prominent_comments": MessageLookupByLibrary.simpleMessage(
      "ابرز التعليقات",
    ),
    "name": MessageLookupByLibrary.simpleMessage("الاسم"),
    "nearbyWashers": MessageLookupByLibrary.simpleMessage("المغسلات الاقرب"),
    "newItem": MessageLookupByLibrary.simpleMessage("جديد"),
    "newPassword": MessageLookupByLibrary.simpleMessage("كلمة المرور الجديدة"),
    "newPasswordIsRequired": MessageLookupByLibrary.simpleMessage(
      "كلمة المرور الجديدة مطلوبة",
    ),
    "next": MessageLookupByLibrary.simpleMessage("التالي"),
    "noAccount": MessageLookupByLibrary.simpleMessage("ليس لدى حساب"),
    "noGiftsAvailable": MessageLookupByLibrary.simpleMessage(
      "لا توجد هدايا متاحة",
    ),
    "noInternetWidget_checkConnection": MessageLookupByLibrary.simpleMessage(
      "هناك مشكلة في الاتصال. يرجى المحاولة لاحقًا.",
    ),
    "noInternetWidget_noInternetConnection":
        MessageLookupByLibrary.simpleMessage("لا يوجد اتصال بالإنترنت"),
    "noLoyaltyPointsAvailable": MessageLookupByLibrary.simpleMessage(
      "لا توجد نقاط الولاء المتاحة",
    ),
    "noNotifications": MessageLookupByLibrary.simpleMessage("لا يوجد اشعارات"),
    "noOrdersYet": MessageLookupByLibrary.simpleMessage(
      "لا يوجد طلبات حتى الان",
    ),
    "no_notifications": MessageLookupByLibrary.simpleMessage(
      "لا توجد إشعارات بعد",
    ),
    "no_results_for": MessageLookupByLibrary.simpleMessage("لا توجد طلبات لـ"),
    "no_saved_locations": MessageLookupByLibrary.simpleMessage(
      "لا يوجد مواقع محفوظة",
    ),
    "notes": MessageLookupByLibrary.simpleMessage("ملاحظات (اختياري)"),
    "notifications": MessageLookupByLibrary.simpleMessage("الاشعارات"),
    "offerCode": MessageLookupByLibrary.simpleMessage("كود العرض"),
    "offer_description": MessageLookupByLibrary.simpleMessage(
      "استمتع بخصم 50% علىجميع الخدمات لمدة 24 ساعة فقط",
    ),
    "offer_title": MessageLookupByLibrary.simpleMessage("حصري لعملاء رغوة"),
    "offers": MessageLookupByLibrary.simpleMessage("عروض"),
    "ok": MessageLookupByLibrary.simpleMessage("موافق"),
    "onPressingContinueYouAgree": MessageLookupByLibrary.simpleMessage(
      "بالضغط على استمرار، انت توافق على",
    ),
    "on_the_way_to_service_location": MessageLookupByLibrary.simpleMessage(
      "في الطريق الى مكان الخدمة",
    ),
    "onboardingTitle1": MessageLookupByLibrary.simpleMessage(
      "تصفح منتجاتك المفضلة بسهولة وسرعة من هاتفك!",
    ),
    "onboardingTitle2": MessageLookupByLibrary.simpleMessage(
      "اطلب بضغطة زر وتتبع حالة توصيلك في الوقت الفعلي",
    ),
    "onboardingTitle3": MessageLookupByLibrary.simpleMessage(
      "استفد من العروض اليومية والخصومات الحصرية لك!",
    ),
    "onlineOrder": MessageLookupByLibrary.simpleMessage("طلب اونلاين"),
    "online_payment": MessageLookupByLibrary.simpleMessage("دفع إلكتروني"),
    "operation_done_successfully": MessageLookupByLibrary.simpleMessage(
      "تمت العمليه بنجاح",
    ),
    "or": MessageLookupByLibrary.simpleMessage("أو"),
    "orderNumber": MessageLookupByLibrary.simpleMessage("رقم الطلب"),
    "orderSchedule": MessageLookupByLibrary.simpleMessage("جدول الطلب"),
    "orderStatus": MessageLookupByLibrary.simpleMessage("حالة الطلب"),
    "orderSummary": MessageLookupByLibrary.simpleMessage("ملخص الطلب"),
    "orderValue": MessageLookupByLibrary.simpleMessage("قيمة الطلب"),
    "order_cancelled": MessageLookupByLibrary.simpleMessage("تم الغاء الطلب"),
    "order_confirmed": MessageLookupByLibrary.simpleMessage("تم تأكيد الطلب"),
    "order_details": MessageLookupByLibrary.simpleMessage("تفاصيل الطلب"),
    "order_is_cancelled": MessageLookupByLibrary.simpleMessage(
      "تم إلغاء هذا الطلب",
    ),
    "order_is_postponed": MessageLookupByLibrary.simpleMessage(
      "تم تأجيل هذا الطلب",
    ),
    "order_number": m6,
    "order_postponed_successfully": MessageLookupByLibrary.simpleMessage(
      "تم تأجيل الموعد بنجاح",
    ),
    "order_updated_successfully": MessageLookupByLibrary.simpleMessage(
      "تم تحديث الطلب بنجاح",
    ),
    "orders": MessageLookupByLibrary.simpleMessage("الطلبات"),
    "otpSent": m7,
    "otp_sent_to": MessageLookupByLibrary.simpleMessage("تم إرسال رمز OTP إلى"),
    "ourServices": MessageLookupByLibrary.simpleMessage("خدماتنا"),
    "overall_experience": MessageLookupByLibrary.simpleMessage(
      "التجربة العامة للتطبيق",
    ),
    "packages": MessageLookupByLibrary.simpleMessage("الباقات"),
    "paints": MessageLookupByLibrary.simpleMessage("دهانات"),
    "password": MessageLookupByLibrary.simpleMessage("كلمة المرور"),
    "passwordConfirmation": MessageLookupByLibrary.simpleMessage(
      "تأكيد كلمة المرور",
    ),
    "passwordsDoesntMatch": MessageLookupByLibrary.simpleMessage(
      "كلمات المرور غير متطابقة",
    ),
    "pay": MessageLookupByLibrary.simpleMessage("ادفع"),
    "payInvoice": MessageLookupByLibrary.simpleMessage("دفع الفاتورة"),
    "pay_less_earn_more": MessageLookupByLibrary.simpleMessage(
      "ادفع اقل و اكسب اكثر",
    ),
    "payedInvoice": MessageLookupByLibrary.simpleMessage("فاتورة مدفوعة"),
    "payment": MessageLookupByLibrary.simpleMessage("الدفع"),
    "paymentDetails": MessageLookupByLibrary.simpleMessage("تفاصيل الدفع"),
    "paymentMethods": MessageLookupByLibrary.simpleMessage("طرق الدفع"),
    "payment_details": MessageLookupByLibrary.simpleMessage("تفاصيل الدفع"),
    "payment_method": MessageLookupByLibrary.simpleMessage("طريقة الدفع"),
    "pending": MessageLookupByLibrary.simpleMessage("معلق"),
    "pending_orders": MessageLookupByLibrary.simpleMessage(
      "طلبات قيد الانتظار",
    ),
    "personal_details": MessageLookupByLibrary.simpleMessage(
      "التفاصيل الشخصية",
    ),
    "personal_info": MessageLookupByLibrary.simpleMessage("البيانات الشخصية"),
    "phoneNumber": MessageLookupByLibrary.simpleMessage("رقم الهاتف"),
    "pleaseAcceptTheTermsAndConditions": MessageLookupByLibrary.simpleMessage(
      "الرجاء قبول الشروط والأحكام",
    ),
    "pleaseConfirmYourPassword": MessageLookupByLibrary.simpleMessage(
      "الرجاء تأكيد كلمة المرور",
    ),
    "pleaseEnterAValidEmail": MessageLookupByLibrary.simpleMessage(
      "الرجاء إدخال بريد إلكتروني صالح",
    ),
    "pleaseEnterAValidEmailAddress": MessageLookupByLibrary.simpleMessage(
      "الرجاء إدخال عنوان بريد إلكتروني صالح",
    ),
    "pleaseEnterAValidPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "الرجاء إدخال رقم هاتف صالح",
    ),
    "pleaseEnterYourEmail": MessageLookupByLibrary.simpleMessage(
      "الرجاء إدخال البريد الإلكتروني",
    ),
    "pleaseEnterYourEmailAddress": MessageLookupByLibrary.simpleMessage(
      "الرجاء إدخال عنوان البريد الإلكتروني",
    ),
    "pleaseEnterYourFirstName": MessageLookupByLibrary.simpleMessage(
      "الرجاء إدخال الاسم الأول",
    ),
    "pleaseEnterYourLastName": MessageLookupByLibrary.simpleMessage(
      "الرجاء إدخال الاسم الأخير",
    ),
    "pleaseEnterYourMobileNumberToReceiveActivationCode":
        MessageLookupByLibrary.simpleMessage(
          "سجل رقم جوالك لإرسال رمز التفعيل",
        ),
    "pleaseEnterYourName": MessageLookupByLibrary.simpleMessage(
      "الرجاء ادخال الاسم",
    ),
    "pleaseEnterYourPassword": MessageLookupByLibrary.simpleMessage(
      "الرجاء إدخال كلمة المرور",
    ),
    "pleaseEnterYourPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "الرجاء إدخال رقم الهاتف",
    ),
    "pleaseSelectTheWashType": MessageLookupByLibrary.simpleMessage(
      "الرجاء اختيار نوع الغسل",
    ),
    "please_enter_a_price": MessageLookupByLibrary.simpleMessage(
      "الرجاء إدخال السعر",
    ),
    "please_enter_reason": MessageLookupByLibrary.simpleMessage(
      "الرجاء إدخال السبب",
    ),
    "please_enter_valid_amount": MessageLookupByLibrary.simpleMessage(
      "الرجاء إدخال مبلغ صحيح",
    ),
    "please_fill_all_fields": MessageLookupByLibrary.simpleMessage(
      "الرجاء تعبئة جميع الحقول",
    ),
    "please_select_a_location_first": MessageLookupByLibrary.simpleMessage(
      "الرجاء اختيار موقع أولا",
    ),
    "please_select_location_and_enter_address":
        MessageLookupByLibrary.simpleMessage(
          "الرجاء اختيار الموقع وادخال العنوان",
        ),
    "plumbing": MessageLookupByLibrary.simpleMessage("سباكة"),
    "points": MessageLookupByLibrary.simpleMessage("نقاط"),
    "postpone_order": MessageLookupByLibrary.simpleMessage("تأجيل الطلب"),
    "postponed_to": MessageLookupByLibrary.simpleMessage("تم التأجيل إلى"),
    "prepareYourOrder": MessageLookupByLibrary.simpleMessage(
      "جهز طلبك سيتم الاستلام  في الوقت المحدد مسبقا",
    ),
    "prepareYourOrderAndItWillBeReceivedAtThe":
        MessageLookupByLibrary.simpleMessage(
          "جهز طلبك سيتم الاستلام في الوقت المحدد مسبقًا.",
        ),
    "previousOrders": MessageLookupByLibrary.simpleMessage("الطلبات السابقة"),
    "previous_auctions": MessageLookupByLibrary.simpleMessage(
      "المزادات السابقة",
    ),
    "price": MessageLookupByLibrary.simpleMessage("السعر"),
    "priceMenu": MessageLookupByLibrary.simpleMessage("قائمة الأسعار"),
    "price_after_inspection": MessageLookupByLibrary.simpleMessage(
      "السعر الخدمة بعد المعاينة",
    ),
    "price_approved": MessageLookupByLibrary.simpleMessage(
      "تمت الموافقة على السعر من جهة العميل",
    ),
    "price_details": MessageLookupByLibrary.simpleMessage("تفاصيل السعر"),
    "price_per_service": MessageLookupByLibrary.simpleMessage("سعر الخدمة"),
    "price_quality_ratio": MessageLookupByLibrary.simpleMessage(
      "السعر مقابل الجودة",
    ),
    "price_set_successfully": MessageLookupByLibrary.simpleMessage(
      "تم تحديد السعر بنجاح",
    ),
    "price_vs_quality": MessageLookupByLibrary.simpleMessage(
      "السعر مقابل الجودة",
    ),
    "privacyPolicy": MessageLookupByLibrary.simpleMessage("سياسة الخصوصية"),
    "privacy_policy": MessageLookupByLibrary.simpleMessage("سياسة الخصوصية"),
    "privacy_policy_description": MessageLookupByLibrary.simpleMessage(
      "في \"تاسكورا بروفايدر\"، نحترم خصوصيتك ونسعى لحماية جميع بياناتك الشخصية. يتم جمع البيانات الضرورية فقط لتقديم وتحسين تجربة الاستخدام، مثل الاسم، رقم الهاتف، والموقع. لا تتم مشاركة معلوماتك مع أي طرف ثالث خارج نطاق تقديم الخدمة، ويتم تخزينها باستخدام أنظمة أمان متقدمة. باستخدامك للتطبيق، فإنك توافق على سياسة الخصوصية هذه، ونلتزم بإشعارك بأي تغييرات مستقبلية على السياسات.",
    ),
    "productDetails": m8,
    "product_address": MessageLookupByLibrary.simpleMessage("عنوان المنتج"),
    "product_description": MessageLookupByLibrary.simpleMessage("وصف المنتج"),
    "product_details": MessageLookupByLibrary.simpleMessage("تفاصيل المنتج"),
    "product_rating": MessageLookupByLibrary.simpleMessage("تقييم المنتج"),
    "product_specifications": MessageLookupByLibrary.simpleMessage(
      "مواصفات المنتج",
    ),
    "publish": MessageLookupByLibrary.simpleMessage("نشر"),
    "punctuality": MessageLookupByLibrary.simpleMessage("اللتزام بالموعد"),
    "purpose_buy": MessageLookupByLibrary.simpleMessage("شراء"),
    "purpose_charity": MessageLookupByLibrary.simpleMessage("هبة خيرية"),
    "purpose_exchange": MessageLookupByLibrary.simpleMessage("تبادل"),
    "purpose_lost_found": MessageLookupByLibrary.simpleMessage("فقدت ووجدت"),
    "purpose_rent": MessageLookupByLibrary.simpleMessage("ايجار"),
    "purpose_sale": MessageLookupByLibrary.simpleMessage("بيع"),
    "quantityCount": MessageLookupByLibrary.simpleMessage("عدد القطع"),
    "raghwa_gifts": MessageLookupByLibrary.simpleMessage("هدايا رغوة"),
    "rate_service": MessageLookupByLibrary.simpleMessage("تقييم الخدمة"),
    "reEnterNewPassword": MessageLookupByLibrary.simpleMessage(
      "أعد إدخال كلمة المرور الجديدة",
    ),
    "reason": MessageLookupByLibrary.simpleMessage("السبب"),
    "recleanSmartBag": MessageLookupByLibrary.simpleMessage(
      "شنطة ريكلين الذكية",
    ),
    "recleanSmartBagContent": MessageLookupByLibrary.simpleMessage(
      "أضف حقيبة ريكلين الذكية إلى طلبك، واستمتع بتسليم بدون تلامس، واحصل على خدمة غسيل ملابس مريحة للغاية بدون متاعب، وبدون تلامس مع شخص التسليم وبدون الحاجة إلى التواجد في شقتك في وقت الاستلام والتسليم.",
    ),
    "rectangular": MessageLookupByLibrary.simpleMessage("مستطيل"),
    "redeemPoints": MessageLookupByLibrary.simpleMessage("استخدام النقاط"),
    "refuse": MessageLookupByLibrary.simpleMessage("رفض"),
    "register_with_application": MessageLookupByLibrary.simpleMessage(
      "سجل بالتطبيق",
    ),
    "rejected": MessageLookupByLibrary.simpleMessage("تم رفض الطلب"),
    "rememberMe": MessageLookupByLibrary.simpleMessage("تذكرني"),
    "reportAProblem": MessageLookupByLibrary.simpleMessage("الإبلاغ عن مشكلة"),
    "representativeIsOnTheWay": MessageLookupByLibrary.simpleMessage(
      "المندوب في الطريق لاستلام الطلب ",
    ),
    "requestAndSpecifyTheTypeOfWashingForEachBag":
        MessageLookupByLibrary.simpleMessage("اطلب وحدد نوع الغسيل لكل شنطة"),
    "requestSchedule": MessageLookupByLibrary.simpleMessage("جدوله الطلب"),
    "request_number": MessageLookupByLibrary.simpleMessage("طلب رقم"),
    "requests": MessageLookupByLibrary.simpleMessage("الطلبات"),
    "resend": MessageLookupByLibrary.simpleMessage("اعد الارسال؟"),
    "resendAgain": MessageLookupByLibrary.simpleMessage("اعاده الارسال؟"),
    "resendOtp": MessageLookupByLibrary.simpleMessage("اعادة ارسال الكود"),
    "reserve_price": MessageLookupByLibrary.simpleMessage("الحد الأدنى"),
    "retailPrice": MessageLookupByLibrary.simpleMessage("سعر التجزئة"),
    "retry": MessageLookupByLibrary.simpleMessage("اعد المحاولة"),
    "returnToHome": MessageLookupByLibrary.simpleMessage(
      "العودة إلى الصفحة الرئيسية",
    ),
    "review": MessageLookupByLibrary.simpleMessage("تقييم"),
    "reviewOrder": MessageLookupByLibrary.simpleMessage("مراجعة الطلب"),
    "review_data": MessageLookupByLibrary.simpleMessage("مراجعة البيانات"),
    "reviews": MessageLookupByLibrary.simpleMessage("التقييمات"),
    "rial": MessageLookupByLibrary.simpleMessage("ريال"),
    "riyal": m9,
    "roaming_auctions": MessageLookupByLibrary.simpleMessage(
      "المزادات المجوله",
    ),
    "safety": MessageLookupByLibrary.simpleMessage("أمن وسلامة"),
    "satellite": MessageLookupByLibrary.simpleMessage("ستاليت"),
    "saved_locations": MessageLookupByLibrary.simpleMessage("المواقع المحفوظة"),
    "schedule": MessageLookupByLibrary.simpleMessage("جدوله"),
    "schedule_order": MessageLookupByLibrary.simpleMessage("جدولة الطلب"),
    "search": MessageLookupByLibrary.simpleMessage("بحث..."),
    "searchByOrderNumber": MessageLookupByLibrary.simpleMessage(
      "بحث برقم الطلب",
    ),
    "search_location": MessageLookupByLibrary.simpleMessage("بحث"),
    "searching_technician": MessageLookupByLibrary.simpleMessage(
      "جاري البحث عن فني",
    ),
    "second_step": MessageLookupByLibrary.simpleMessage("خطوه 2"),
    "secret_limit": MessageLookupByLibrary.simpleMessage("الحد السري"),
    "secure_payment": MessageLookupByLibrary.simpleMessage("الدفع الآمن"),
    "selectADeliveryTime": MessageLookupByLibrary.simpleMessage(
      "حدد وقت التسليم",
    ),
    "selectAPickupTime": MessageLookupByLibrary.simpleMessage(
      "حدد وقت الاستلام",
    ),
    "select_location": MessageLookupByLibrary.simpleMessage("تحديد الموقع"),
    "select_new_date_and_time": MessageLookupByLibrary.simpleMessage(
      "اختر التاريخ والوقت الجديد",
    ),
    "select_price_type": MessageLookupByLibrary.simpleMessage("اختر نوع السعر"),
    "select_service": MessageLookupByLibrary.simpleMessage("حدد الخدمة"),
    "selected_location": MessageLookupByLibrary.simpleMessage("الموقع المحدد"),
    "seller_rating": MessageLookupByLibrary.simpleMessage("تقييم التاجر"),
    "send": MessageLookupByLibrary.simpleMessage("إرسال"),
    "sendActivationCode": MessageLookupByLibrary.simpleMessage(
      "ارسال رمز التفعيل",
    ),
    "send_cancel": MessageLookupByLibrary.simpleMessage("الغاء ارسال"),
    "send_gift": MessageLookupByLibrary.simpleMessage("ارسال هدية"),
    "send_message": MessageLookupByLibrary.simpleMessage("اترك رسالتك"),
    "send_money": MessageLookupByLibrary.simpleMessage("ارسال نقود"),
    "sent": MessageLookupByLibrary.simpleMessage("تم الارسال"),
    "service": MessageLookupByLibrary.simpleMessage("خدمة"),
    "service1": MessageLookupByLibrary.simpleMessage("1 -الخدمه"),
    "service2": MessageLookupByLibrary.simpleMessage("2 -الخدمه"),
    "service3": MessageLookupByLibrary.simpleMessage("3 -الخدمه"),
    "serviceFee": MessageLookupByLibrary.simpleMessage("رسوم الخدمة"),
    "service_completed": MessageLookupByLibrary.simpleMessage(
      "تمت الخدمة بنجاح",
    ),
    "service_details": MessageLookupByLibrary.simpleMessage("تفاصيل الخدمة"),
    "service_fee": MessageLookupByLibrary.simpleMessage("رسوم الخدمة"),
    "service_is_done": MessageLookupByLibrary.simpleMessage(
      "تم الانتهاء من الخدمة",
    ),
    "service_price": MessageLookupByLibrary.simpleMessage("سعر الخدمة"),
    "service_pricing": MessageLookupByLibrary.simpleMessage("تسعير الخدمة"),
    "service_quality": MessageLookupByLibrary.simpleMessage("جودة الخدمة"),
    "service_review": MessageLookupByLibrary.simpleMessage("تقييم الخدمة"),
    "services": MessageLookupByLibrary.simpleMessage("الخدمات"),
    "services_need_inspection": MessageLookupByLibrary.simpleMessage(
      "خدمات تحتاج الى معاينة الفني",
    ),
    "services_subtitle": MessageLookupByLibrary.simpleMessage(
      "جمعنا لك كل الخدمات التي يمتاجها بيتك",
    ),
    "services_title": MessageLookupByLibrary.simpleMessage("خدمات فني"),
    "setANewPassword": MessageLookupByLibrary.simpleMessage(
      "تعيين كلمة مرور جديدة",
    ),
    "set_price": MessageLookupByLibrary.simpleMessage("تحديد السعر"),
    "settings": MessageLookupByLibrary.simpleMessage("الاعدادات"),
    "showYourInvoice": MessageLookupByLibrary.simpleMessage("اعرض فاتورتك"),
    "show_all": MessageLookupByLibrary.simpleMessage("عرض الكل"),
    "signIn": MessageLookupByLibrary.simpleMessage("تسجيل الدخول"),
    "sixAMToEightAM": MessageLookupByLibrary.simpleMessage(
      "6 صباحا - 08 صباحا",
    ),
    "sixPMToEightPM": MessageLookupByLibrary.simpleMessage("6 مساء - 8 مساء"),
    "skip": MessageLookupByLibrary.simpleMessage("تخطي"),
    "speaks_automatically": MessageLookupByLibrary.simpleMessage(
      "يتحدث تلقائيًا",
    ),
    "squared": MessageLookupByLibrary.simpleMessage("مربع"),
    "starchLevel": MessageLookupByLibrary.simpleMessage("مستوى النشا"),
    "start_date": MessageLookupByLibrary.simpleMessage("بدايه التاريخ"),
    "start_heading": MessageLookupByLibrary.simpleMessage("في الطريق"),
    "start_price": MessageLookupByLibrary.simpleMessage("سعر البدء"),
    "start_time": MessageLookupByLibrary.simpleMessage("بدايه الوقت"),
    "status": MessageLookupByLibrary.simpleMessage("الحالة"),
    "status_new": MessageLookupByLibrary.simpleMessage("جديد"),
    "stc_pay": MessageLookupByLibrary.simpleMessage("دفع stc"),
    "step2": MessageLookupByLibrary.simpleMessage("الخطوة 2"),
    "step3": MessageLookupByLibrary.simpleMessage("الخطوة 3"),
    "store": MessageLookupByLibrary.simpleMessage("متجر"),
    "store_item_date": MessageLookupByLibrary.simpleMessage("20-7-2025"),
    "store_item_description": MessageLookupByLibrary.simpleMessage(
      "هي غسالة احدث طراز لعام 2025",
    ),
    "store_item_price_after_discount": MessageLookupByLibrary.simpleMessage(
      "200 ر.س",
    ),
    "store_item_price_before_discount": MessageLookupByLibrary.simpleMessage(
      "400 ر.س",
    ),
    "store_item_title": MessageLookupByLibrary.simpleMessage("غسالة 1500W"),
    "subject": MessageLookupByLibrary.simpleMessage("الموضوع"),
    "submit": MessageLookupByLibrary.simpleMessage("إرسال"),
    "subscribe": MessageLookupByLibrary.simpleMessage("اشتراك"),
    "subtotal": MessageLookupByLibrary.simpleMessage("المجموع الفرعي"),
    "success": MessageLookupByLibrary.simpleMessage("نجاح"),
    "surName": MessageLookupByLibrary.simpleMessage("اسم العائلة"),
    "tabsAcCentral": MessageLookupByLibrary.simpleMessage("تكييف مركزي"),
    "tabsAcOther": MessageLookupByLibrary.simpleMessage("أخرى"),
    "tabsAcSplit": MessageLookupByLibrary.simpleMessage("سبليت"),
    "tabsAcWindow": MessageLookupByLibrary.simpleMessage("شباك"),
    "tabsCarsWashingMain": MessageLookupByLibrary.simpleMessage("اهم الخدمات"),
    "tabsCarsWashingOther": MessageLookupByLibrary.simpleMessage("أخرى"),
    "tabsElectricityInstallation": MessageLookupByLibrary.simpleMessage(
      "تركيب وتأسيس",
    ),
    "tabsElectricityMain": MessageLookupByLibrary.simpleMessage("أهم الخدمات"),
    "tabsElectricityOther": MessageLookupByLibrary.simpleMessage("أخرى"),
    "tabsPlumbingInstallation": MessageLookupByLibrary.simpleMessage("تركيب"),
    "tabsPlumbingOther": MessageLookupByLibrary.simpleMessage("أخرى"),
    "tabsPlumpingChangeImpactEstablishment":
        MessageLookupByLibrary.simpleMessage("تغيير وتاثير وتأسيس"),
    "tabsSatelliteInstallation": MessageLookupByLibrary.simpleMessage("تركيب"),
    "tabsSatelliteOther": MessageLookupByLibrary.simpleMessage("أخرى"),
    "tabsSatelliteProgramming": MessageLookupByLibrary.simpleMessage("برمجة"),
    "tabs_home": MessageLookupByLibrary.simpleMessage("الرئيسية"),
    "tabs_offers": MessageLookupByLibrary.simpleMessage("العروض"),
    "tabs_orders": MessageLookupByLibrary.simpleMessage("الطلبات"),
    "tabs_settings": MessageLookupByLibrary.simpleMessage("الإعدادات"),
    "tabs_store": MessageLookupByLibrary.simpleMessage("المتجر"),
    "taskora_gifts": MessageLookupByLibrary.simpleMessage("هدايا تاسكورا"),
    "taskora_offers": MessageLookupByLibrary.simpleMessage("عروض تاسكورا"),
    "taxId": m10,
    "technical_support": MessageLookupByLibrary.simpleMessage("الدعم الفني"),
    "technical_support_address": MessageLookupByLibrary.simpleMessage(
      "الرياض - الملاء - 12845 - طريق صالح الدين",
    ),
    "technical_support_contact": MessageLookupByLibrary.simpleMessage(
      "+966 55 768 6624",
    ),
    "technician_is_on_the_way": MessageLookupByLibrary.simpleMessage(
      "الفني في الطريق اليك",
    ),
    "technician_on_way": MessageLookupByLibrary.simpleMessage(
      "الفني في الطريق اليك",
    ),
    "technician_services": MessageLookupByLibrary.simpleMessage("خدمات فني"),
    "tenAMToTwelvePM": MessageLookupByLibrary.simpleMessage(
      "10 مساء - 12 مساء",
    ),
    "tenPMToTwelveAM": MessageLookupByLibrary.simpleMessage(
      "10 مساء - 12 صباحا",
    ),
    "termsAndConditions": MessageLookupByLibrary.simpleMessage(
      "شروط وسياسة الاستخدام",
    ),
    "terms_and_conditions": MessageLookupByLibrary.simpleMessage(
      "الشروط والاحكام",
    ),
    "terms_of_use": MessageLookupByLibrary.simpleMessage("شروط الاستخدام"),
    "thankYouForYourTime": MessageLookupByLibrary.simpleMessage(
      "شكرًا لك على وقتك",
    ),
    "thank_you": MessageLookupByLibrary.simpleMessage("شكرا لوقتكم"),
    "thank_you_for_using_our_service": MessageLookupByLibrary.simpleMessage(
      "شكرا لاستخدام خدمتنا",
    ),
    "thank_you_for_your_time": MessageLookupByLibrary.simpleMessage(
      "شكرا لوقتكم",
    ),
    "thanks_for_time": MessageLookupByLibrary.simpleMessage("شكرا لوقتكم"),
    "theOrderWasDeliveredByTheCaptain": MessageLookupByLibrary.simpleMessage(
      "تم تسليم الطلب من قبل القبطان",
    ),
    "theRepresentativeIsOnHisWayToReceiveYourOrder":
        MessageLookupByLibrary.simpleMessage("المندوب في الطريق لاستلام طلبك"),
    "theTwoPartiesMeetToDeliverTheProduct":
        MessageLookupByLibrary.simpleMessage("يلتقي الطرفان لتسليم المنتج"),
    "the_technician_is_checking_now": MessageLookupByLibrary.simpleMessage(
      "الفني يقوم بالفحص الان",
    ),
    "third_step": MessageLookupByLibrary.simpleMessage("خطوه 3"),
    "this_address_already_exists": MessageLookupByLibrary.simpleMessage(
      "هذا العنوان موجود بالفعل",
    ),
    "tiling": MessageLookupByLibrary.simpleMessage("تبليط"),
    "timeAgo_day": m11,
    "timeAgo_hour": m12,
    "timeAgo_minute": m13,
    "timeAgo_second": m14,
    "to": MessageLookupByLibrary.simpleMessage("إلى"),
    "toMyOrder": MessageLookupByLibrary.simpleMessage("للطلب الخاص بي"),
    "total": MessageLookupByLibrary.simpleMessage("مجموع"),
    "totalAfterDiscount": MessageLookupByLibrary.simpleMessage(
      "المجموع بعد الخصم",
    ),
    "totalBeforeDiscount": MessageLookupByLibrary.simpleMessage(
      "المجموع قبل الخصم",
    ),
    "totalCost": MessageLookupByLibrary.simpleMessage("التكلفة الإجمالية"),
    "totalVat": MessageLookupByLibrary.simpleMessage("الإجمالي (ض.ق.م)"),
    "total_cost": MessageLookupByLibrary.simpleMessage("اجمال تكلفة الخدمة"),
    "total_money": MessageLookupByLibrary.simpleMessage("اجمالي النقود"),
    "total_price": MessageLookupByLibrary.simpleMessage("المبلغ الكلي"),
    "total_service_cost": MessageLookupByLibrary.simpleMessage(
      "اجمال تكلفة الخدمة",
    ),
    "total_service_cost_with_vat": MessageLookupByLibrary.simpleMessage(
      "الإجمالي (شامل ضريبة القيمة المضافة)",
    ),
    "total_vat": MessageLookupByLibrary.simpleMessage(
      "الإجمالي شامل ضريبة القيمة المضافة",
    ),
    "total_with_vat": MessageLookupByLibrary.simpleMessage(
      "الإجمالي (شامل ضريبة القيمة المضافة)",
    ),
    "trackOrder": MessageLookupByLibrary.simpleMessage("تتبع الطلب"),
    "track_order": MessageLookupByLibrary.simpleMessage("متابعة الطلب"),
    "twelveAMToTwoAM": MessageLookupByLibrary.simpleMessage(
      "12 صباحا - 02 صباحا",
    ),
    "twelvePMToTwoPM": MessageLookupByLibrary.simpleMessage("12 مساء - 2 مساء"),
    "twoAMToFourAM": MessageLookupByLibrary.simpleMessage("2 صباحا - 04 صباحا"),
    "twoPMToFourPM": MessageLookupByLibrary.simpleMessage("2 مساء - 4 مساء"),
    "typeOfIroning": MessageLookupByLibrary.simpleMessage(
      "نوع الكوي الغترة/الشماغ",
    ),
    "unavailable": MessageLookupByLibrary.simpleMessage("منتهى"),
    "unknown": MessageLookupByLibrary.simpleMessage("غير محدد"),
    "up_for_auction": MessageLookupByLibrary.simpleMessage("قيد المزاد"),
    "update": MessageLookupByLibrary.simpleMessage("تحديث"),
    "update_available": MessageLookupByLibrary.simpleMessage("تحديث متاح"),
    "update_availableBody": MessageLookupByLibrary.simpleMessage(
      "يتوفر إصدار جديد. قم بالتحديث الآن للحصول على الميزات الجديدة.",
    ),
    "update_required": MessageLookupByLibrary.simpleMessage("التحديث مطلوب"),
    "update_requiredBody": MessageLookupByLibrary.simpleMessage(
      "يتطلب إصدار جديد من التطبيق للمتابعة. يرجى التحديث.",
    ),
    "updates": MessageLookupByLibrary.simpleMessage("التحديثات"),
    "useCode": MessageLookupByLibrary.simpleMessage("استخدام الكود"),
    "used": MessageLookupByLibrary.simpleMessage("مستعمل"),
    "vat": m15,
    "vat15": MessageLookupByLibrary.simpleMessage("القيمة المضافة (15%)"),
    "verifyAccount": MessageLookupByLibrary.simpleMessage("تحقق من الحساب"),
    "veryGood": MessageLookupByLibrary.simpleMessage("جيدة جدًا"),
    "very_good": MessageLookupByLibrary.simpleMessage("جيد جدا"),
    "viewYourReceipt": MessageLookupByLibrary.simpleMessage("عرض الإيصال"),
    "view_all": MessageLookupByLibrary.simpleMessage("عرض الكل"),
    "view_on_map": MessageLookupByLibrary.simpleMessage("عرض على الخريطة"),
    "waiting_for_order_confirmation": MessageLookupByLibrary.simpleMessage(
      "في انتظار تأكيد الطلب",
    ),
    "waiting_for_price": MessageLookupByLibrary.simpleMessage(
      "في انتظار تحديد السعر من الفني",
    ),
    "waiting_for_service_pricing": MessageLookupByLibrary.simpleMessage(
      "في انتظار تسعير الخدمة",
    ),
    "waiting_for_technician": MessageLookupByLibrary.simpleMessage(
      "فى انتظار الفني",
    ),
    "waiting_pricing": MessageLookupByLibrary.simpleMessage(
      "في انتظار التسعير",
    ),
    "waiting_technician_price": MessageLookupByLibrary.simpleMessage(
      "في انتظار تحديد السعر من الفني",
    ),
    "wallet": MessageLookupByLibrary.simpleMessage("المحفظة"),
    "warning": MessageLookupByLibrary.simpleMessage("تحذير"),
    "washAndIron": MessageLookupByLibrary.simpleMessage("اغسل واكوي"),
    "weDeliverItAndHangItOnYourDoorWithout":
        MessageLookupByLibrary.simpleMessage(
          "نوصلها ونعلقها على بابك من دون تواجدك في البيت",
        ),
    "weHaveBagsEachOneLabeledWithIroningIroningAnd":
        MessageLookupByLibrary.simpleMessage(
          "معنا اكياس كل كيس مكتوب عليه كوي+ كوي وغسيل+ غسيل جاف",
        ),
    "weekly": MessageLookupByLibrary.simpleMessage("اسبوعي"),
    "wholesalePrice": MessageLookupByLibrary.simpleMessage("سعر الجملة"),
    "whyTheSmartRecleanLaundryBag": MessageLookupByLibrary.simpleMessage(
      "لماذا شنطة مغسلة ريكلين الذكية؟",
    ),
    "win": MessageLookupByLibrary.simpleMessage("اكسب"),
    "winner": MessageLookupByLibrary.simpleMessage("الفائز"),
    "withMarzam": MessageLookupByLibrary.simpleMessage("مع مرزم"),
    "without": MessageLookupByLibrary.simpleMessage("بدون"),
    "writeYourProblem": MessageLookupByLibrary.simpleMessage("اكتب مشكلتك"),
    "youCanCancelTheOrder": MessageLookupByLibrary.simpleMessage(
      "يمكنك إلغاء الطلب قبل مغادرة الكابتن واستلام حقيبة الملابس",
    ),
    "youCanCancelTheOrderAtAnyTime": MessageLookupByLibrary.simpleMessage(
      "تقدر تلغي الطلب قبل خروج الكابتن واستلام شنطة الملابس",
    ),
    "youCanPayNow": MessageLookupByLibrary.simpleMessage("يمكنك الدفع الان"),
    "youHavePoints": m16,
    "youHaveReceivedYourOrder": MessageLookupByLibrary.simpleMessage(
      "تم استلام طلبك",
    ),
    "you_have_current_order_with": MessageLookupByLibrary.simpleMessage(
      " لديك طلب جاري مع",
    ),
    "yourLaundryHasBeenStarted": MessageLookupByLibrary.simpleMessage(
      "تم بدأ الغسيل يرجى دفع الفاتورة الان لتجهيز طلبك للتوصيل",
    ),
    "yourLocation": MessageLookupByLibrary.simpleMessage("موقعك"),
    "yourOrderIsOnItsWay": MessageLookupByLibrary.simpleMessage(
      "طلبك في الطريق الى المغسلة وسيتم ارسال الفاتورة قريبا",
    ),
    "yourOrderIsReadyForDelivery": MessageLookupByLibrary.simpleMessage(
      "طلبك جاهز للتسليم",
    ),
    "yourOrderWillBeDeliveredAtTheSpecifiedTime":
        MessageLookupByLibrary.simpleMessage(
          "جهز طلبك سيتم الاستلام  في الوقت المحدد مسبقا",
        ),
    "yourPasswordMustBeAtLeast8Characters":
        MessageLookupByLibrary.simpleMessage(
          "يجب أن تتكون كلمة المرور من 8 أحرف على الأقل",
        ),
  };
}
