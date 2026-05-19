import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;
  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(
        context, AppLocalizations) ??
        AppLocalizations(const Locale('en'));
  }

  static const Map<String, Map<String, String>> _translations = {
    'en': {
      'home': 'Home',
      'saved': 'Saved',
      'cart': 'Cart',
      'profile': 'Profile',
      'good_morning': 'Good Morning ☕',
      'good_afternoon': 'Good Afternoon ☕',
      'good_evening': 'Good Evening ☕',
      'search': 'Search your coffee...',
      'add_to_cart': 'ADD TO CART',
      'create_order': 'CREATE ORDER',
      'my_cart': 'My Cart',
      'saved_items': 'Saved Items',
      'order_placed': 'Order Placed!',
      'track_order': 'TRACK YOUR ORDER',
      'back_home': 'Back to Home',
      'log_out': 'Log Out',
      'sign_in': 'SIGN IN',
      'sign_up': 'CREATE ACCOUNT',
      'notifications': 'Notifications',
      'language': 'Language',
      'appearance': 'Appearance',
      'help_center': 'Help Center',
      'rate_app': 'Rate the App',
      'about': 'About',
      'full_name': 'Full Name',
      'phone': 'Phone',
      'address': 'Address',
      'email': 'Email',
      'save': 'Save',
      'cancel': 'Cancel',
      'not_set': 'Not set',
      'settings': 'SETTINGS',
      'account': 'ACCOUNT',
      'support': 'SUPPORT',
    },
    'uz': {
      'home': 'Bosh sahifa',
      'saved': 'Saqlangan',
      'cart': 'Savat',
      'profile': 'Profil',
      'good_morning': 'Xayrli tong ☕',
      'good_afternoon': 'Xayrli kun ☕',
      'good_evening': 'Xayrli kech ☕',
      'search': 'Qahvangizni qidiring...',
      'add_to_cart': 'SAVATGA QO\'SHISH',
      'create_order': 'BUYURTMA BERISH',
      'my_cart': 'Mening savatim',
      'saved_items': 'Saqlangan mahsulotlar',
      'order_placed': 'Buyurtma berildi!',
      'track_order': 'BUYURTMANI KUZATISH',
      'back_home': 'Bosh sahifaga qaytish',
      'log_out': 'Chiqish',
      'sign_in': 'KIRISH',
      'sign_up': 'RO\'YXATDAN O\'TISH',
      'notifications': 'Bildirishnomalar',
      'language': 'Til',
      'appearance': 'Ko\'rinish',
      'help_center': 'Yordam markazi',
      'rate_app': 'Ilovani baholash',
      'about': 'Ilova haqida',
      'full_name': 'To\'liq ism',
      'phone': 'Telefon',
      'address': 'Manzil',
      'email': 'Email',
      'save': 'Saqlash',
      'cancel': 'Bekor qilish',
      'not_set': 'Kiritilmagan',
      'settings': 'SOZLAMALAR',
      'account': 'HISOB',
      'support': 'YORDAM',
    },
    'ru': {
      'home': 'Главная',
      'saved': 'Сохранённые',
      'cart': 'Корзина',
      'profile': 'Профиль',
      'good_morning': 'Доброе утро ☕',
      'good_afternoon': 'Добрый день ☕',
      'good_evening': 'Добрый вечер ☕',
      'search': 'Найти кофе...',
      'add_to_cart': 'В КОРЗИНУ',
      'create_order': 'ОФОРМИТЬ ЗАКАЗ',
      'my_cart': 'Моя корзина',
      'saved_items': 'Сохранённые товары',
      'order_placed': 'Заказ оформлен!',
      'track_order': 'ОТСЛЕДИТЬ ЗАКАЗ',
      'back_home': 'На главную',
      'log_out': 'Выйти',
      'sign_in': 'ВОЙТИ',
      'sign_up': 'ЗАРЕГИСТРИРОВАТЬСЯ',
      'notifications': 'Уведомления',
      'language': 'Язык',
      'appearance': 'Внешний вид',
      'help_center': 'Центр помощи',
      'rate_app': 'Оценить приложение',
      'about': 'О приложении',
      'full_name': 'Полное имя',
      'phone': 'Телефон',
      'address': 'Адрес',
      'email': 'Электронная почта',
      'save': 'Сохранить',
      'cancel': 'Отмена',
      'not_set': 'Не указано',
      'settings': 'НАСТРОЙКИ',
      'account': 'АККАУНТ',
      'support': 'ПОДДЕРЖКА',
    },
  };

  String translate(String key) {
    return _translations[locale.languageCode]?[key] ??
        _translations['en']?[key] ?? key;
  }

  // Shortcut
  String get home => translate('home');
  String get saved => translate('saved');
  String get cart => translate('cart');
  String get profile => translate('profile');
  String get search => translate('search');
  String get addToCart => translate('add_to_cart');
  String get createOrder => translate('create_order');
  String get myCart => translate('my_cart');
  String get savedItems => translate('saved_items');
  String get logOut => translate('log_out');
  String get signIn => translate('sign_in');
  String get notifications => translate('notifications');
  String get language => translate('language');
  String get appearance => translate('appearance');
  String get helpCenter => translate('help_center');
  String get rateApp => translate('rate_app');
  String get about => translate('about');
  String get fullName => translate('full_name');
  String get phone => translate('phone');
  String get address => translate('address');
  String get email => translate('email');
  String get save => translate('save');
  String get cancel => translate('cancel');
  String get notSet => translate('not_set');
  String get settings => translate('settings');
  String get account => translate('account');
  String get support => translate('support');

  String greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return translate('good_morning');
    if (hour < 17) return translate('good_afternoon');
    return translate('good_evening');
  }
}

class AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      ['en', 'uz', 'ru'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}