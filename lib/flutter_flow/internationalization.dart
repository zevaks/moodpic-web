import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['en', 'ru', 'cs'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? enText = '',
    String? ruText = '',
    String? csText = '',
  }) =>
      [enText, ruText, csText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // Comming-Soon
  {
    'ndjxd41n': {
      'en': 'Уже скоро',
      'cs': '',
      'ru': '',
    },
    '6dijgqhd': {
      'en': 'Готовим к запуску новое крутое мобильное приложение!',
      'cs': '',
      'ru': '',
    },
    'd88gt9ks': {
      'en': '© 2025 Moodpic App. All rights reserved.',
      'cs': '',
      'ru': '',
    },
  },
  // Reset
  {
    'mjl4il8v': {
      'en': 'Возможности',
      'cs': '',
      'ru': '',
    },
    'hcv1a46d': {
      'en': 'Мудборд демо',
      'cs': '',
      'ru': '',
    },
    'mvtd7t9v': {
      'en': 'Контакты',
      'cs': '',
      'ru': '',
    },
    'zc1tj143': {
      'en': 'Скачать',
      'cs': '',
      'ru': '',
    },
    '0lk4g9pd': {
      'en': 'Сброс пароля',
      'cs': '',
      'ru': '',
    },
    'xekr8yhw': {
      'en':
          'Чтобы завершить сброс пароля, пожалуйста, введите и подтвердите ваш новый пароль, затем нажмите Отправить.',
      'cs': '',
      'ru': '',
    },
    'sm4n11i4': {
      'en': 'Новый пароль',
      'cs': '',
      'ru': '',
    },
    'fb24ab13': {
      'en': 'Подтвердите пароль',
      'cs': '',
      'ru': '',
    },
    'ivn1pkbj': {
      'en': 'Отправить',
      'cs': '',
      'ru': '',
    },
    '3jjhk80e': {
      'en': 'Новый пароль обязателен',
      'cs': '',
      'ru': '',
    },
    'y9utirh5': {
      'en': 'Максимум 30 символов',
      'cs': '',
      'ru': '',
    },
    'vu3auzne': {
      'en': 'Please choose an option from the dropdown',
      'cs': '',
      'ru': '',
    },
    '90tb8tq2': {
      'en': 'Подтвердите пароль обязателен',
      'cs': '',
      'ru': '',
    },
    '0isw0ngp': {
      'en': 'Максимум 30 символов',
      'cs': '',
      'ru': '',
    },
    'qnz6atem': {
      'en': 'Please choose an option from the dropdown',
      'cs': '',
      'ru': '',
    },
    '2u2id0a3': {
      'en': '©',
      'cs': '',
      'ru': '',
    },
    'bingmogy': {
      'en': '2025 ',
      'cs': '',
      'ru': '',
    },
    'xq74f7q4': {
      'en': 'Все права защищены ',
      'cs': '',
      'ru': '',
    },
    'pro1rzyd': {
      'en': 'Moodpic',
      'cs': '',
      'ru': '',
    },
    '6jl5a538': {
      'en': '®',
      'cs': '',
      'ru': '',
    },
    'lf8elocx': {
      'en': 'Политика конфиденциальности',
      'cs': '',
      'ru': '',
    },
    'q5p3iu1d': {
      'en': 'Условия использования',
      'cs': '',
      'ru': '',
    },
    '59uxrpwi': {
      'en': 'Home',
      'cs': '',
      'ru': '',
    },
  },
  // Success
  {
    '8vct948a': {
      'en': 'Возможности',
      'cs': '',
      'ru': '',
    },
    'cpc8vams': {
      'en': 'Мудборд демо',
      'cs': '',
      'ru': '',
    },
    'hkaxslsg': {
      'en': 'Контакты',
      'cs': '',
      'ru': '',
    },
    'ksay4oxs': {
      'en': 'Скачать',
      'cs': '',
      'ru': '',
    },
    'o4tt6cj4': {
      'en': 'Успешно!',
      'cs': '',
      'ru': '',
    },
    '6gq7z690': {
      'en': 'Ваш пароль успешно обновлен.',
      'cs': '',
      'ru': '',
    },
    'u0zxvrx3': {
      'en':
          'Теперь вы можете вернуться в приложение и использовать свой новый пароль.',
      'cs': '',
      'ru': '',
    },
    'h4yirou4': {
      'en': '©',
      'cs': '',
      'ru': '',
    },
    'r2wem5if': {
      'en': '2025 ',
      'cs': '',
      'ru': '',
    },
    'jqm4npvp': {
      'en': 'Все права защищены ',
      'cs': '',
      'ru': '',
    },
    'erha4wwz': {
      'en': 'Moodpic',
      'cs': '',
      'ru': '',
    },
    'gxuf280i': {
      'en': '®',
      'cs': '',
      'ru': '',
    },
    'jl3msyks': {
      'en': 'Политика конфиденциальности',
      'cs': '',
      'ru': '',
    },
    '7vpssxye': {
      'en': 'Условия использования',
      'cs': '',
      'ru': '',
    },
    'sgwjyu2j': {
      'en': 'Home',
      'cs': '',
      'ru': '',
    },
  },
  // Moodpic
  {
    'bxr66n6q': {
      'en': 'Menu',
      'cs': 'Menu',
      'ru': 'Меню',
    },
    'tb10990o': {
      'en': 'Quick Moodpic Navigation',
      'cs': 'Rychlá navigace Moodpic',
      'ru': 'Быстрая навигация Moodpic',
    },
    'b4spo5bt': {
      'en': 'Features',
      'cs': 'Funkce',
      'ru': 'Функции',
    },
    'o076amav': {
      'en': 'See what Moodpic can do for your shoots',
      'cs': 'Zjistěte, co Moodpic dokáže pro vaše focení',
      'ru': 'Узнайте, на что способен Moodpic в ваших съёмках',
    },
    '2mrd6ufw': {
      'en': 'Demo Moodboard',
      'cs': 'Ukázkový moodboard',
      'ru': 'Демо-мудборд',
    },
    '2ar2nmjs': {
      'en': 'Browse a sample board and workflow',
      'cs': 'Prohlédněte si ukázkový moodboard a postup',
      'ru': 'Посмотрите пример мудборда и рабочего процесса',
    },
    '04c9p7hc': {
      'en': 'Contacts',
      'cs': 'Kontakt',
      'ru': 'Контакты',
    },
    'czxyv9cx': {
      'en': 'Get in touch with the Moodpic team',
      'cs': 'Spojte se s týmem Moodpic',
      'ru': 'Свяжитесь с командой Moodpic',
    },
    '3zys4iil': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    'd6d2tqiu': {
      'en': 'Features',
      'cs': 'Funkce',
      'ru': 'Функционал',
    },
    '8zzkvnm2': {
      'en': 'Demo Moodboard',
      'cs': 'Ukázkový moodboard',
      'ru': 'Демо-мудборд',
    },
    '2vfde45m': {
      'en': 'Contacts',
      'cs': 'Kontakty',
      'ru': 'Контакты',
    },
    '25fnwzcx': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    'bxixraae': {
      'en': 'Visual planner for Photo & Video Pros',
      'cs': 'Vizuální plánovač pro foto a video profíky',
      'ru': 'Визуальный планер для фото и видео профи',
    },
    'bhvxhomn': {
      'en': 'Construct your ',
      'cs': 'Sestavte svou ',
      'ru': 'Конструируйте свое ',
    },
    'cx8082do': {
      'en': 'vision. ',
      'cs': 'vizi.',
      'ru': 'видение. ',
    },
    '6s6bvw3w': {
      'en': 'Don’t just send a list.',
      'cs': 'Nejen seznam fotek.',
      'ru': 'А не просто список фото.',
    },
    'u76astnp': {
      'en': 'Construct your ',
      'cs': 'Sestavte svou ',
      'ru': 'Конструируйте свое ',
    },
    '1m9a2b3a': {
      'en': 'vision. ',
      'cs': 'vizi.',
      'ru': 'видение. ',
    },
    '7z5oglns': {
      'en': 'Don’t just send a list.',
      'cs': 'Nejen seznam fotek.',
      'ru': 'А не просто список фото.',
    },
    'f57b6dbo': {
      'en':
          'Move beyond flat attachments. Our planner helps you organize a visual journey that secures client trust. No more \"expectation vs. reality\" disasters - just a story well-planned.',
      'cs':
          'Překonejte hranice plochých příloh. Náš plánovač vám pomůže uspořádat vizuální cestu, která vzbuzuje důvěru. Už žádné katastrofy „očekávání vs. realita“ – jen skvěle naplánovaný příběh.',
      'ru':
          'Выходите за рамки плоских вложений. Наш планер помогает собрать визуальное путешествие, которое внушает доверие. Никакого «ожидания против реальности» - только четко спланированная история.',
    },
    'vbimpiyu': {
      'en': 'Download on the',
      'cs': 'Stáhnout na',
      'ru': 'Скачать на',
    },
    'qdhb5rwh': {
      'en': 'App Store',
      'cs': 'App Store',
      'ru': 'App Store',
    },
    '06l9xuc8': {
      'en': 'GET IT ON',
      'cs': 'Nyní na',
      'ru': 'Доступно в',
    },
    '87744k9y': {
      'en': 'Google Play',
      'cs': 'Google Play',
      'ru': 'Google Play',
    },
    '47zgosbe': {
      'en': 'See in action',
      'cs': 'Jak to funguje',
      'ru': 'Живой пример',
    },
    'juwkdefi': {
      'en': '50+ photo & video pros trust us',
      'cs': '50+ foto & video profíků',
      'ru': '50+ фото и видео профи с нами',
    },
    'n8ecuamp': {
      'en': 'Everything you need to plan the perfect shoot',
      'cs': 'Vše pro plánování vašeho dokonalého focení',
      'ru': 'Всё необходимое для планирования идеальной съёмки',
    },
    'e7b7xvc2': {
      'en':
          'From initial inspiration to final approval, Moodpic streamlines your creative workflow.',
      'cs':
          'Od první inspirace až po finální schválení – Moodpic zjednodušuje váš tvůrčí proces.',
      'ru':
          'От первого вдохновения до финального согласования — Moodpic оптимизирует ваш творческий процесс.',
    },
    'm5sol7av': {
      'en': 'Powerfull Moodboards',
      'cs': 'Výkonné Moodboardy',
      'ru': 'Мощные мудборды',
    },
    '0mhyzbpn': {
      'en':
          'Create detailed moodboards with up to 10 sections. Add photos, checklists, links, and comments to visualize your project\'s story.',
      'cs':
          'Vytvářejte moodboardy s až 10 sekcemi. Přidávejte fotky, checklisty, odkazy a komentáře pro vizualizaci vašeho tvůrčího příběhu.',
      'ru':
          'Создавайте мудборды с 10 разделами. Добавляйте фото, списки, ссылки и комментарии для полной визуализации вашей творческой истории.',
    },
    'durd9mro': {
      'en': 'Client Collaboration',
      'cs': 'Spolupráce s klienty',
      'ru': 'Работа с клиентами',
    },
    'y9l4pem4': {
      'en':
          'Share moodboards with clients for approval. Attach your policies and conditions to ensure smooth cooperation and clear expectations.',
      'cs':
          'Sdílejte moodboardy s klienty pro schválení. Přiložte své podmínky spolupráce pro zajištění hladkého průběhu celého tvůrčího procesu.',
      'ru':
          'Делитесь мудбордами с клиентами для согласования. Прикрепляйте свои условия работы для обеспечения четкого и гладкого сотрудничества.',
    },
    'ugk1ae99': {
      'en': 'Session Scheduling',
      'cs': 'Plánování focení',
      'ru': 'Расписание съемок',
    },
    'df3mep7f': {
      'en':
          'Assign dates to your moodboards. Toggle between a traditional calendar and a monthly session list to stay organized and on track.',
      'cs':
          'Přidávejte k moodboardům termíny. Přepínejte mezi kalendářem a seznamem focení, abyste měli v plánech vždy dokonalý přehled.',
      'ru':
          'Назначайте даты мудбордам. Переключайтесь между календарем и списком съемок на месяц, чтобы всегда оставаться в курсе ваших планов.',
    },
    'u29djrep': {
      'en': 'Multi-language Support',
      'cs': 'Vícejazyčnost',
      'ru': 'Мультиязычность',
    },
    'lz79l3mn': {
      'en':
          'Fully localized for English, Russian, Czech, and Ukrainian speakers to support your diverse international clientele with ease.',
      'cs':
          'Plná lokalizace do angličtiny, ruštiny, češtiny a ukrajinštiny pro bezproblémovou komunikaci s vaší mezinárodní klientelou.',
      'ru':
          'Интерфейс локализован на английский, русский, чешский и украинский языки для удобной работы с вашими зарубежными клиентами.',
    },
    'loxoz6u7': {
      'en': 'Personal Gallery',
      'cs': 'Vlastní galerie',
      'ru': 'Личная галерея',
    },
    'h7y8hk6p': {
      'en':
          'Build personal photo collections. Tag photos for easy retrieval and search by name or specific content tags effectively.',
      'cs':
          'Vytvářejte sbírky fotografií. Označujte fotky štítky pro snadné vyhledávání podle názvu nebo obsahu vašich kolekcí.',
      'ru':
          'Создавайте коллекции фото. Добавляйте теги для быстрого поиска по названию или содержимому ваших творческих подборок.',
    },
    'khmdha17': {
      'en': 'Clone & Reuse',
      'cs': 'Klonování',
      'ru': 'Дублирование',
    },
    'wpgm7i6l': {
      'en':
          'Clone existing moodboards for quick preparation of future sessions. Save time and never have to start from scratch again.',
      'cs':
          'Klonujte stávající moodboardy pro rychlou přípravu focení. Šetřete svůj čas a už nikdy nezačínejte práci úplně od nuly.',
      'ru':
          'Клонируйте готовые мудборды для быстрой подготовки к вашим будущим съёмкам. Экономьте время и навсегда забудьте о начале работы с чистого листа.',
    },
    'ie9orfb0': {
      'en': 'Visual Organization',
      'cs': 'Vizuální uspořádání',
      'ru': 'Визуальный порядок',
    },
    'aj8sdefp': {
      'en': 'Flexible moodboards for Personal & Brand projects',
      'cs': 'Moodboardy pro Osobní i Brandové projekty',
      'ru': 'Мудборды для Личных и Бренд-проектов',
    },
    '9aqyfbs5': {
      'en':
          'Move beyond flat attachments. Our planner helps you organize a visual journey that secures client trust. No more \"expectation vs. reality\" disasters - just a story well-planned. ',
      'cs':
          'Překonejte hranice plochých příloh. Náš plánovač vám pomůže uspořádat vizuální cestu, která vzbuzuje důvěru. Už žádné katastrofy „očekávání vs. realita“ - jen skvěle naplánovaný příběh.',
      'ru':
          'Выходите за рамки плоских вложений. Наш планер помогает собрать визуальное путешествие, которое внушает доверие. Никакого «ожидания против реальности» -  только четко спланированная история.',
    },
    'lpd80sg4': {
      'en': 'Photos, Links, Text, Comments',
      'cs': 'Fotky, Odkazy, Text, Komentáře',
      'ru': 'Фото, Ссылки, Текст, Комментарии',
    },
    'vol2pe26': {
      'en': 'Categorize as Personal or Brand type',
      'cs': 'Označte jako osobní nebo brandový projekt',
      'ru': 'Указывайте тип проекта: Личный или Бренд',
    },
    '0tr1jb61': {
      'en': 'Search galleries by name and tags',
      'cs': 'Hledání podle názvu a štítků',
      'ru': 'Поиск по названию и тегам',
    },
    'kk36et1r': {
      'en': 'Visual Organization',
      'cs': 'Vizuální uspořádání',
      'ru': 'Визуальный порядок',
    },
    'qxc3k5jv': {
      'en': 'Flexible moodboards for Personal & Brand projects',
      'cs': 'Moodboardy pro Osobní i Brandové projekty',
      'ru': 'Мудборды для Личных и Бренд-проектов',
    },
    '6getrov2': {
      'en':
          'Move beyond flat attachments. Our planner helps you organize a visual journey that secures client trust. No more \"expectation vs. reality\" disasters - just a story well-planned. ',
      'cs':
          'Překonejte hranice plochých příloh. Náš plánovač vám pomůže uspořádat vizuální cestu, která vzbuzuje důvěru. Už žádné katastrofy „očekávání vs. realita“ - jen skvěle naplánovaný příběh.',
      'ru':
          'Выходите за рамки плоских вложений. Наш планер помогает собрать визуальное путешествие, которое внушает доверие. Никакого «ожидания против реальности» -  только четко спланированная история.',
    },
    'o7wi8wbo': {
      'en': 'Photos, Links, Text, Comments',
      'cs': 'Fotky, Odkazy, Text, Komentáře',
      'ru': 'Фото, Ссылки, Текст, Комментарии',
    },
    '4qe35w92': {
      'en': 'Categorize as Personal or Brand type',
      'cs': 'Označte jako osobní nebo brandový projekt',
      'ru': 'Указывайте тип проекта: Личный или Бренд',
    },
    'tb4soa2l': {
      'en': 'Search galleries by name and tags',
      'cs': 'Hledání podle názvu a štítků',
      'ru': 'Поиск по названию и тегам',
    },
    'regz6e6a': {
      'en': 'Planning',
      'cs': 'Plánování',
      'ru': 'Планирование',
    },
    'mwl60d6g': {
      'en': 'Never miss a session',
      'cs': 'Mějte termíny pod kontrolou',
      'ru': 'Ни одна съёмка не будет забыта',
    },
    'dpisim5j': {
      'en':
          'Keep track of all your upcoming sessions. Assign dates to moodboards and view your schedule in a traditional calendar or a monthly list view.',
      'cs':
          'Mějte přehled o všech nadcházejících produkcích. Přiřazujte k moodboardům data a prohlížejte si svůj rozvrh v klasickém kalendáři nebo v měsíčním seznamu.',
      'ru':
          'Следите за всеми предстоящими съёмками. Назначайте даты мудбордам и просматривайте своё расписание в обычном календаре или в виде списка на месяц.',
    },
    'ixvsowyq': {
      'en': 'Versatile dual calendar view',
      'cs': 'Dva flexibilní pohledy na kalendář',
      'ru': 'Два удобных вида календаря',
    },
    '8b8s3guw': {
      'en': 'One-tap moodboard access',
      'cs': 'Moodboard na jeden klik',
      'ru': 'Быстрый переход к мудборду',
    },
    '06fz8l2d': {
      'en': 'Attach custom Policy & Conditions',
      'cs': 'Vlastní obchodní podmínky',
      'ru': 'Ваши правила и условия под рукой',
    },
    'a2zv9xit': {
      'en': 'Planning',
      'cs': 'Plánování',
      'ru': 'Планирование',
    },
    'u7o1dehf': {
      'en': 'Flexible moodboards for Personal & Brand projects',
      'cs': 'Moodboardy pro Osobní i Brandové projekty',
      'ru': 'Мудборды для Личных и Бренд-проектов',
    },
    'bqbek10o': {
      'en':
          'Keep track of all your upcoming sessions. Assign dates to moodboards and view your schedule in a traditional calendar or a monthly list view.',
      'cs':
          'Mějte přehled o všech nadcházejících produkcích. Přiřazujte k moodboardům data a prohlížejte si svůj rozvrh v klasickém kalendáři nebo v měsíčním seznamu.',
      'ru':
          'Следите за всеми предстоящими съёмками. Назначайте даты мудбордам и просматривайте своё расписание в обычном календаре или в виде списка на месяц.',
    },
    'jx7ft5lq': {
      'en': 'Versatile dual calendar view',
      'cs': 'Dva flexibilní pohledy na kalendář',
      'ru': 'Два удобных вида календаря',
    },
    '80pmssac': {
      'en': 'One-tap moodboard access',
      'cs': 'Moodboard na jeden klik',
      'ru': 'Быстрый переход к мудборду',
    },
    'xyf5m2ge': {
      'en': 'Attach custom Policy & Conditions',
      'cs': 'Vlastní obchodní podmínky',
      'ru': 'Ваши правила и условия под рукой',
    },
    's72263y3': {
      'en': 'Seamless Sharing',
      'cs': 'Přímé sdílení',
      'ru': 'Прямой доступ',
    },
    'binrc96e': {
      'en': 'Frictionless client collaboration',
      'cs': 'Spolupráce s klienty bez bariér',
      'ru': 'Никаких лишних действий для клиента',
    },
    'clj2r7q2': {
      'en':
          'Send your moodboards as instant web links to your clients. They can view your vision directly in their browser - no app downloads or accounts required. This frictionless process ensures a professional experience that keeps your projects moving forward.',
      'cs':
          'Posílejte své moodboardy klientům jako okamžité webové odkazy. Vaše vize si prohlédnou přímo v prohlížeči — bez nutnosti stahovat aplikaci nebo si zakládat účet. Tento plynulý proces působí profesionálně a zajistí, že se vaše projekty budou hýbat kupředu.',
      'ru':
          'Отправляйте мудборды клиентам в виде мгновенных веб-ссылок. Они могут просматривать ваши идеи прямо в браузере - без регистрации и скачивания приложений. Такой простой подход подчеркивает ваш профессионализм и ускоряет согласование проекта.',
    },
    '6ysjup2h': {
      'en': 'Instant web-link generation',
      'cs': 'Okamžité generování webových odkazů',
      'ru': 'Мгновенное создание веб-ссылок',
    },
    't97rqgrt': {
      'en': 'Custom background styling',
      'cs': 'Vlastní stylování pozadí',
      'ru': 'Персонализация фона',
    },
    'h5bnbtqb': {
      'en': 'Universal browser compatibility',
      'cs': 'Univerzální kompatibilita prohlížečů',
      'ru': 'Универсальный доступ',
    },
    'bgjfrm39': {
      'en': 'Seamless Sharing',
      'cs': 'Přímé sdílení',
      'ru': 'Прямой доступ',
    },
    'l5aa173y': {
      'en': 'Frictionless client collaboration',
      'cs': 'Spolupráce s klienty bez bariér',
      'ru': 'Никаких лишних действий для клиента',
    },
    'o6d9p5by': {
      'en':
          'Send your moodboards as instant web links to your clients. They can view your vision directly in their browser - no app downloads or accounts required. This frictionless process ensures a professional experience that keeps your projects moving forward.',
      'cs':
          'Posílejte své moodboardy klientům jako okamžité webové odkazy. Vaše vize si prohlédnou přímo v prohlížeči — bez nutnosti stahovat aplikaci nebo si zakládat účet. Tento plynulý proces působí profesionálně a zajistí, že se vaše projekty budou hýbat kupředu.',
      'ru':
          'Отправляйте мудборды клиентам в виде мгновенных веб-ссылок. Они могут просматривать ваши идеи прямо в браузере - без регистрации и скачивания приложений. Такой простой подход подчеркивает ваш профессионализм и ускоряет согласование проекта.',
    },
    'w6felrpn': {
      'en': 'Instant web-link generation',
      'cs': 'Okamžité generování webových odkazů',
      'ru': 'Мгновенное создание веб-ссылок',
    },
    '20mds13v': {
      'en': 'Custom background styling',
      'cs': 'Vlastní stylování pozadí',
      'ru': 'Персонализация фона',
    },
    '4lev31l0': {
      'en': 'Universal browser compatibility',
      'cs': 'Univerzální kompatibilita prohlížečů',
      'ru': 'Универсальный доступ',
    },
    '7cde33ll': {
      'en': 'Bring your work process to a new level',
      'cs': 'Pozvedněte své pracovní postupy',
      'ru': 'Выведите свой рабочий процесс на новый уровень',
    },
    'if37bmrq': {
      'en':
          'Whether you’re shooting weddings, branding sessions, or portraits, Moodpic adapts to your workflow. Organize your inspiration and get client buy-in faster.',
      'cs':
          'Ať už fotíte svatby, brandy nebo portréty, Moodpic se přizpůsobí vašemu stylu práce. Uspořádejte si inspiraci a získejte souhlas klienta mnohem rychleji.',
      'ru':
          'Снимаете ли вы свадьбы, бренды или портреты — Moodpic адаптируется под ваш стиль работы. Упорядочите свои идеи и быстрее получайте одобрение клиентов.',
    },
    '8c0q79g7': {
      'en': 'Download on the',
      'cs': 'Stáhnout na',
      'ru': 'Скачать на',
    },
    '46temsfo': {
      'en': 'App Store',
      'cs': 'App Store',
      'ru': 'App Store',
    },
    'frp4h9x3': {
      'en': 'GET IT ON',
      'cs': 'Nyní na',
      'ru': 'Доступно в',
    },
    '46smrj9p': {
      'en': 'Google Play',
      'cs': 'Google Play',
      'ru': 'Google Play',
    },
    'te8mcj51': {
      'en': 'PHOTOGRAPHY',
      'cs': 'FOTOGRAFIE',
      'ru': 'ФОТОГРАФИЯ',
    },
    'jl6fw8xn': {
      'en': 'VIDEOGRAPHY',
      'cs': 'VIDEOGRAFIE',
      'ru': 'ВИДЕОСЪЕМКА',
    },
    '29mlrcas': {
      'en': 'PLANNING',
      'cs': 'PLÁNOVÁNÍ',
      'ru': 'ПЛАНИРОВАНИЕ',
    },
    'a3f7v73b': {
      'en': 'Bring your work process to a new level',
      'cs': 'Pozvedněte své pracovní postupy',
      'ru': 'Выведите свой рабочий процесс на новый уровень',
    },
    't52ct9od': {
      'en':
          'Whether you’re shooting weddings, branding sessions, or portraits, Moodpic adapts to your workflow. Organize your inspiration and get client buy-in faster.',
      'cs':
          'Ať už fotíte svatby, brandy nebo portréty, Moodpic se přizpůsobí vašemu stylu práce. Uspořádejte si inspiraci a získejte souhlas klienta mnohem rychleji.',
      'ru':
          'Снимаете ли вы свадьбы, бренды или портреты — Moodpic адаптируется под ваш стиль работы. Упорядочите свои идеи и быстрее получайте одобрение клиентов.',
    },
    'm4du8evj': {
      'en': 'Download on the',
      'cs': 'Stáhnout na',
      'ru': 'Скачать на',
    },
    'fjbowjfi': {
      'en': 'App Store',
      'cs': 'App Store',
      'ru': 'App Store',
    },
    '7yklssv2': {
      'en': 'GET IT ON',
      'cs': 'Nyní na',
      'ru': 'Доступно в',
    },
    'yw257x6t': {
      'en': 'Google Play',
      'cs': 'Google Play',
      'ru': 'Google Play',
    },
    'nz96se82': {
      'en': 'PHOTOGRAPHY',
      'cs': 'FOTOGRAFIE',
      'ru': 'ФОТОГРАФИЯ',
    },
    'puuq3088': {
      'en': 'VIDEOGRAPHY',
      'cs': 'VIDEOGRAFIE',
      'ru': 'ВИДЕОСЪЕМКА',
    },
    '1y1qr3tu': {
      'en': 'PLANNING',
      'cs': 'PLÁNOVÁNÍ',
      'ru': 'ПЛАНИРОВАНИЕ',
    },
    'ujcim2nx': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    '81ezizee': {
      'en': 'Privacy Policy',
      'cs': 'Zásady ochrany osobních údajů',
      'ru': 'Политика конфиденциальности',
    },
    'ikz6cl6j': {
      'en': 'Terms and Conditions',
      'cs': 'Obchodní podmínky',
      'ru': 'Условия использования',
    },
    '9fvsfixx': {
      'en': 'All rights reserved.',
      'cs': 'Všechna práva vyhrazena.',
      'ru': 'Все права защищены.',
    },
    '7ut9crls': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    'zam36md5': {
      'en': 'Privacy Policy',
      'cs': 'Zásady ochrany osobních údajů',
      'ru': 'Политика конфиденциальности',
    },
    '0jvg94yk': {
      'en': 'Terms and Conditions',
      'cs': 'Obchodní podmínky',
      'ru': 'Условия использования',
    },
    'nft8qxcl': {
      'en': 'All rights reserved.',
      'cs': 'Všechna práva vyhrazena.',
      'ru': 'Все права защищены.',
    },
    'dk5ra4q3': {
      'en': 'Home',
      'cs': '',
      'ru': '',
    },
  },
  // Moodboard
  {
    '98e8drvc': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    'i75x3foh': {
      'en': 'Privacy Policy',
      'cs': 'Zásady ochrany osobních údajů',
      'ru': 'Политика конфиденциальности',
    },
    '1z25e64u': {
      'en': 'Terms and Conditions',
      'cs': 'Obchodní podmínky',
      'ru': 'Условия использования',
    },
    'mbyr3mlj': {
      'en': 'All rights reserved.',
      'cs': 'Všechna práva vyhrazena.',
      'ru': 'Все права защищены.',
    },
    '25nssn16': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    'reg358n5': {
      'en': 'Privacy Policy',
      'cs': 'Zásady ochrany osobních údajů',
      'ru': 'Политика конфиденциальности',
    },
    'xde836n5': {
      'en': 'Terms and Conditions',
      'cs': 'Obchodní podmínky',
      'ru': 'Условия использования',
    },
    'j2q79o3o': {
      'en': 'All rights reserved.',
      'cs': 'Všechna práva vyhrazena.',
      'ru': 'Все права защищены.',
    },
    'fesej65d': {
      'en': 'Home',
      'cs': '',
      'ru': '',
    },
  },
  // Privacy
  {
    'kduxw4gh': {
      'en': 'Menu',
      'cs': 'Menu',
      'ru': 'Меню',
    },
    '0gchoku2': {
      'en': 'Quick Moodpic Navigation',
      'cs': 'Rychlá navigace Moodpic',
      'ru': 'Быстрая навигация Moodpic',
    },
    '46nethdi': {
      'en': 'Home',
      'cs': 'Domů',
      'ru': 'Главная',
    },
    'upxryoxb': {
      'en': 'Your creative workflow starts here',
      'cs': 'Začněte svůj tvůrčí proces zde',
      'ru': 'Начало вашего творческого процесса',
    },
    'ueufe9zy': {
      'en': 'Demo Moodboard',
      'cs': 'Ukázkový moodboard',
      'ru': 'Демо-мудборд',
    },
    'rumnf6na': {
      'en': 'Browse a sample board and workflow',
      'cs': 'Prohlédněte si ukázkový moodboard a postup',
      'ru': 'Посмотрите пример мудборда и рабочего процесса',
    },
    'g7umtcee': {
      'en': 'Contacts',
      'cs': 'Kontakt',
      'ru': 'Контакты',
    },
    '58oz7gmj': {
      'en': 'Get in touch with the Moodpic team',
      'cs': 'Spojte se s týmem Moodpic',
      'ru': 'Свяжитесь с командой Moodpic',
    },
    'l8iowfpz': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    'cydngmtr': {
      'en': 'Home',
      'cs': 'Domů',
      'ru': 'Главная',
    },
    'nk5fmc46': {
      'en': 'Demo Moodboard',
      'cs': 'Ukázkový moodboard',
      'ru': 'Демо-мудборд',
    },
    '3b0zztk8': {
      'en': 'Contacts',
      'cs': 'Kontakty',
      'ru': 'Контакты',
    },
    'qv5cylr9': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    '3gl7efca': {
      'en': 'Privacy Policy',
      'cs': 'Zásady ochrany osobních údajů',
      'ru': 'Политика конфиденциальности',
    },
    'luctjldi': {
      'en': 'Effective Date: 20.7.2025',
      'cs': 'Datum účinnosti: 20. 7. 2025',
      'ru': 'Дата вступления в силу: 20.7.2025',
    },
    '8ker5bsj': {
      'en':
          'Thank you for using Moodpic.app (“we”, “us”, “our”). This Privacy Policy explains how we collect, use, disclose and protect your information when you use our mobile application (the “Application”) and our website (the “Site”). Please read this Privacy Policy carefully. If you do not agree to the terms of this Privacy Policy, please do not use the Application or the Site.',
      'cs':
          'Děkujeme, že používáte Moodpic.app („my“, „nás“, „naše“). Tyto Zásady ochrany osobních údajů vysvětlují, jak shromažďujeme, používáme, zveřejňujeme a chráníme vaše údaje, když používáte naši mobilní aplikaci („Aplikace“) a naše webové stránky („Web“). Přečtěte si prosím tyto Zásady ochrany osobních údajů pečlivě. Pokud s podmínkami těchto Zásad ochrany osobních údajů nesouhlasíte, nepoužívejte prosím Aplikaci ani Web.',
      'ru':
          'Благодарим вас за использование Moodpic.app («мы», «нас», «наш»). Настоящая Политика конфиденциальности объясняет, как мы собираем, используем, раскрываем и защищаем вашу информацию, когда вы используете наше мобильное приложение (далее «Приложение») и наш веб-сайт (далее «Сайт»). Пожалуйста, внимательно ознакомьтесь с данной Политикой конфиденциальности. Если вы не согласны с условиями данной Политики конфиденциальности, пожалуйста, не используйте Приложение или Сайт.',
    },
    '3x1bn8f6': {
      'en':
          'We are located in the Czech Republic and this policy is developed in accordance with the General Data Protection Regulation (GDPR) of the European Union. As our services are available worldwide and support multiple languages, we also take into account other relevant data protection regulations where applicable.',
      'cs':
          'Sídlíme v České republice a tyto zásady jsou vypracovány v souladu s obecným nařízením o ochraně osobních údajů (GDPR) Evropské unie. Vzhledem k tomu, že naše služby jsou dostupné celosvětově a podporují více jazyků, zohledňujeme také další příslušné předpisy o ochraně údajů, kde je to relevantní.',
      'ru':
          'Мы находимся в Чешской Республике, и данная политика разработана в соответствии с Общим регламентом по защите данных (GDPR) Европейского Союза. Поскольку наши услуги доступны по всему миру и поддерживают несколько языков, мы также учитываем другие соответствующие правила защиты данных, где это применимо.',
    },
    '2r87e4lg': {
      'en': '1. Data Controller',
      'cs': '1. Správce údajů',
      'ru': '1. Контролёр данных',
    },
    '4vcs5av4': {
      'en':
          'The controller of your personal data is Evgeniya Kobzeva, a freelance photographer based in the Czech Republic.',
      'cs':
          'Správcem vašich osobních údajů je Evgeniya Kobzeva, nezávislá fotografka se sídlem v České republice.',
      'ru':
          'Контролёром ваших персональных данных является Евгения Кобзева, независимый фотограф, базирующийся в Чешской Республике.',
    },
    'z2xq2hbx': {
      'en': 'Contact email: info@moodpic.app',
      'cs': 'Kontaktní e-mail: info@moodpic.app',
      'ru': 'Контактный email: info@moodpic.app',
    },
    'r545hdka': {
      'en': '2. Information we collect',
      'cs': '2. Informace, které shromažďujeme',
      'ru': '2. Информация, которую мы собираем',
    },
    '1xgnzp1c': {
      'en':
          'We may collect information about you in a variety of ways. Information we may collect includes:',
      'cs':
          'Můžeme o vás shromažďovat informace různými způsoby. Informace, které můžeme shromažďovat, zahrnují:',
      'ru':
          'Мы можем собирать информацию о вас различными способами. Информация, которую мы можем собирать, включает:',
    },
    'kflbeu5e': {
      'en': '2.1) Personal data you provide to us',
      'cs': '2.1) Osobní údaje, které nám poskytnete',
      'ru': '2.1) Персональные данные, которые вы нам предоставляете',
    },
    'g2uhmoaf': {
      'en':
          '1. Account information — When you register for an account, we may collect your username, email address, and password (in encrypted form). This data is necessary to create and manage your user account.',
      'cs':
          '1. Informace o účtu — Při registraci účtu můžeme shromažďovat vaše uživatelské jméno, e-mailovou adresu a heslo (v zašifrované podobě). Tyto údaje jsou nezbytné pro vytvoření a správu vašeho uživatelského účtu.',
      'ru':
          '1. Информация об аккаунте — Когда вы регистрируете аккаунт, мы можем собирать ваше имя пользователя, адрес электронной почты и пароль (в зашифрованном виде). Эти данные необходимы для создания и управления вашим пользовательским аккаунтом.',
    },
    'lpwqb4xp': {
      'en':
          '2. User content — We collect photos, photo shoot information, captions, and other content that you post on the service (“User Content”). This content is collected for the purpose of providing and displaying the MoodPic functionality.',
      'cs':
          '2. Uživatelský obsah — Shromažďujeme fotografie, informace o focení, popisky a další obsah, který ve službě zveřejníte („Uživatelský obsah“). Tento obsah je shromažďován za účelem poskytování a zobrazování funkcionality MoodPic.',
      'ru':
          '2. Пользовательский контент — Мы собираем фотографии, информацию о фотосессиях, подписи и другой контент, который вы публикуете в сервисе («Пользовательский контент»). Этот контент собирается с целью предоставления и отображения функционала MoodPic.',
    },
    's4mrhso7': {
      'en':
          '3. Communications — If you contact us directly (e.g. via support email), we may receive additional information about you, such as your name, email address, the contents of the message and/or attachments you may send us, and any other information you choose to provide. We use this information to respond to your inquiries and provide customer support.',
      'cs':
          '3. Komunikace — Pokud nás kontaktujete přímo (např. prostřednictvím e-mailu podpory), můžeme o vás obdržet další informace, jako je vaše jméno, e-mailová adresa, obsah zprávy a/nebo příloh, které nám můžete zaslat, a jakékoli další informace, které se rozhodnete poskytnout. Tyto informace používáme k reakci na vaše dotazy a poskytování zákaznické podpory.',
      'ru':
          '3. Коммуникации — Если вы связываетесь с нами напрямую (например, по электронной почте службы поддержки), мы можем получить дополнительную информацию о вас, такую как ваше имя, адрес электронной почты, содержание сообщения и/или вложений, которые вы можете нам отправить, а также любую другую информацию, которую вы решите предоставить. Эту информацию мы используем для ответа на ваши запросы и предоставления клиентской поддержки.',
    },
    'qoz5yi9g': {
      'en':
          '4. Payment information — If you make purchases in the Application (e.g. subscriptions or in-app purchases), payments are processed by a third party, namely the Apple App Store, Google Play Store, Stripe. We do not collect or store your full payment details (such as credit card numbers) ourselves. We may receive limited transaction information from Stripe, such as the purchase date, amount, and confirmation of successful payment, for the purposes of managing your subscriptions and for accounting purposes.',
      'cs':
          '4. Platební údaje — Pokud v Aplikaci provádíte nákupy (např. předplatné nebo nákupy v aplikaci), platby jsou zpracovávány třetí stranou, konkrétně Apple App Store, Google Play Store, Stripe. My sami neshromažďujeme ani neukládáme vaše úplné platební údaje (jako jsou čísla kreditních karet). Od společnosti Stripe můžeme obdržet omezené informace o transakci, jako je datum nákupu, částka a potvrzení o úspěšné platbě, pro účely správy vašich předplatných a pro účetní účely.',
      'ru':
          '4. Платёжные данные — Если вы совершаете покупки в Приложении (например, подписки или внутриигровые покупки), платежи обрабатываются сторонней компанией, а именно Apple App Store, Google Play Store, Stripe. Мы сами не собираем и не храним ваши полные платёжные данные (например, номера кредитных карт). От Stripe мы можем получать ограниченную информацию о транзакции, такую как дата покупки, сумма и подтверждение успешной оплаты, для целей управления вашими подписками и ведения бухгалтерского учёта.',
    },
    '5bhfxpc1': {
      'en': '2.2) Automatically collected data',
      'cs': '2.2) Automaticky shromažďované údaje',
      'ru': '2.2) Автоматически собираемые данные',
    },
    '5j7sssjx': {
      'en':
          '1. Usage data — We automatically collect information about your activity on our services, such as the features you use and the actions you take (e.g. time spent in the app, number of posts created, screens visited, interactions with AI features). This data is collected to understand how our services are used and to continually improve them.',
      'cs':
          '1. Údaje o používání — Automaticky shromažďujeme informace o vaší aktivitě v našich službách, jako jsou funkce, které používáte, a akce, které provádíte (např. čas strávený v aplikaci, počet vytvořených příspěvků, navštívené obrazovky, interakce s funkcemi AI). Tato data jsou shromažďována za účelem pochopení toho, jak jsou naše služby využívány, a pro jejich neustálé zlepšování.',
      'ru':
          '1. Данные об использовании — Мы автоматически собираем информацию о вашей активности в наших сервисах, такую как используемые функции и совершаемые вами действия (например, время, проведенное в приложении, количество созданных записей, посещенные экраны, взаимодействие с функциями ИИ). Эти данные собираются для понимания того, как используются наши услуги, и для их постоянного улучшения.',
    },
    '6ragbpor': {
      'en':
          '2. Device and log information (Log Data) — We collect information from your device log files, including device type (e.g. manufacturer and model), operating system, unique device identifiers, IP address, language settings. For the Web, we collect browser type and pages visited. This data helps us ensure compatibility, troubleshoot technical issues and improve performance.',
      'cs':
          '2. Informace o zařízení a protokolová data (Log Data) — Shromažďujeme informace ze souborů protokolu vašeho zařízení, včetně typu zařízení (např. výrobce a model), operačního systému, jedinečných identifikátorů zařízení, IP adresy, nastavení jazyka. Pro Web shromažďujeme typ prohlížeče a navštívené stránky. Tato data nám pomáhají zajistit kompatibilitu, řešit technické problémy a zlepšovat výkon.',
      'ru':
          '2. Информация об устройстве и логах (Log Data) — Мы собираем информацию из файлов журнала вашего устройства, включая тип устройства (например, производитель и модель), операционную систему, уникальные идентификаторы устройства, IP-адрес, настройки языка. Для Веба мы собираем тип браузера и посещенные страницы. Эти данные помогают нам обеспечить совместимость, решать технические проблемы и улучшать производительность.',
    },
    'rstyphg2': {
      'en':
          '3. Cookies and similar technologies (Web only) — We use cookies and similar tracking technologies on our Web to monitor the activity on our pages and store certain information. These technologies help us analyze trends, administer the website, track users\' movements and gather demographic information. You can set your browser to refuse all cookies or to notify you when a cookie is being sent. Please note that if you do not accept cookies, some parts of our Web may not function properly.',
      'cs':
          '3. Soubory cookie a podobné technologie (pouze Web) — Na našem Webu používáme soubory cookie a podobné sledovací technologie ke sledování aktivity na našich stránkách a ukládání určitých informací. Tyto technologie nám pomáhají analyzovat trendy, spravovat webové stránky, sledovat pohyb uživatelů a shromažďovat demografické informace. Svůj prohlížeč můžete nastavit tak, aby odmítal všechny soubory cookie nebo vás upozornil, když je soubor cookie odesílán. Vezměte prosím na vědomí, že pokud soubory cookie nepřijmete, některé části našeho Webu nemusí správně fungovat.',
      'ru':
          '3. Файлы cookie и аналогичные технологии (только для Веба) — На нашем Вебе мы используем файлы cookie и аналогичные технологии отслеживания для мониторинга активности на наших страницах и хранения определенной информации. Эти технологии помогают нам анализировать тенденции, управлять веб-сайтом, отслеживать перемещения пользователей и собирать демографическую информацию. Вы можете настроить свой браузер на отказ от всех файлов cookie или на уведомление о том, когда файл cookie отправляется. Обратите внимание, что если вы не принимаете файлы cookie, некоторые части нашего Веба могут работать некорректно.',
    },
    'ff0fp06w': {
      'en': '2.3) Third-Party Data',
      'cs': '2.3) Údaje od třetích stran',
      'ru': '2.3) Данные от третьих сторон',
    },
    'ourazpfe': {
      'en':
          '1. Data from App Stores — App stores such as the Apple App Store and Google Play Store may collect data related to your installation, usage, and in-app purchases (e.g. purchase history, subscription status, error messages). These platforms process the data in accordance with their own privacy policies.',
      'cs':
          '1. Údaje z obchodů s aplikacemi — Obchody s aplikacemi, jako je Apple App Store a Google Play Store, mohou shromažďovat údaje týkající se vaší instalace, používání a nákupů v aplikaci (např. historie nákupů, stav předplatného, chybové zprávy). Tyto platformy zpracovávají údaje v souladu se svými vlastními zásadami ochrany osobních údajů.',
      'ru':
          '1. Данные из магазинов приложений — Магазины приложений, такие как Apple App Store и Google Play Store, могут собирать данные, связанные с вашей установкой, использованием и покупками в приложении (например, история покупок, статус подписки, сообщения об ошибках). Эти платформы обрабатывают данные в соответствии со своими собственными политиками конфиденциальности.',
    },
    '3qdjlbgl': {
      'en': '3. How we use your information',
      'cs': '3. Jak používáme vaše informace',
      'ru': '3. Как мы используем вашу информацию',
    },
    'qfn675dx': {
      'en':
          'We use the information we collect for various purposes, including:',
      'cs': 'Shromážděné informace používáme pro různé účely, včetně:',
      'ru': 'Мы используем собранную информацию для различных целей, включая:',
    },
    'tglk64e6': {
      'en':
          '1. Providing, operating, and maintaining our services — This includes making the App and Web features available, managing your account, and displaying your User Content.',
      'cs':
          '1. Poskytování, provozování a údržba našich služeb — To zahrnuje zpřístupnění funkcí Aplikace a Webu, správu vašeho účtu a zobrazování vašeho Uživatelského obsahu.',
      'ru':
          '1. Предоставление, эксплуатация и поддержание наших услуг — Это включает обеспечение доступа к функциям Приложения и Веба, управление вашей учётной записью и отображение вашего Пользовательского контента.',
    },
    'wvi33aac': {
      'en':
          '2. Improving, personalizing, and expanding our services — We analyze usage data to understand how users interact with our app and to optimize the design, features, and user experience based on this.',
      'cs':
          '2. Zlepšování, personalizace a rozšiřování našich služeb — Analyzujeme údaje o používání, abychom pochopili, jak uživatelé interagují s naší aplikací, a na základě toho optimalizovali design, funkce a uživatelskou zkušenost.',
      'ru':
          '2. Улучшение, персонализация и расширение наших услуг — Мы анализируем данные об использовании, чтобы понять, как пользователи взаимодействуют с нашим приложением, и на основе этого оптимизировать дизайн, функции и пользовательский опыт.',
    },
    'u69ppzlg': {
      'en':
          '3. Understanding and analyzing how you use our services — This helps us identify popular features, weaknesses, and potential areas for innovation.',
      'cs':
          '3. Pochopení a analýza toho, jak používáte naše služby — To nám pomáhá identifikovat oblíbené funkce, slabá místa a potenciální oblasti pro inovace.',
      'ru':
          '3. Понимание и анализ того, как вы используете наши услуги — Это помогает нам выявлять популярные функции, слабые места и потенциальные области для инноваций.',
    },
    'kpowh2w8': {
      'en':
          '4. Communicating with you — Directly or through our partners (for technical support), including providing customer service, sending updates, and other information related to the service (e.g. notifications of new features, changes to terms).',
      'cs':
          '4. Komunikace s vámi — Přímo nebo prostřednictvím našich partnerů (pro technickou podporu), včetně poskytování zákaznického servisu, zasílání aktualizací a dalších informací týkajících se služby (napž. oznámení o nových funkcích, změnách podmínek).',
      'ru':
          '4. Коммуникация с вами — Напрямую или через наших партнёров (для технической поддержки), включая предоставление клиентского обслуживания, отправку обновлений и другой информации, касающейся сервиса (например, уведомления о новых функциях, изменениях условий).',
    },
    '648blwkx': {
      'en':
          '5. Processing your transactions — To manage your purchases and subscriptions through the Apple App Store, Google Play Store, Stripe.',
      'cs':
          '5. Zpracování vašich transakcí — Pro správu vašich nákupů a předplatných prostřednictvím Apple App Store, Google Play Store, Stripe.',
      'ru':
          '5. Обработка ваших транзакций — Для управления вашими покупками и подписками через Apple App Store, Google Play Store, Stripe.',
    },
    'w7o29w1w': {
      'en':
          '6. For legal compliance purposes - Including enforcing our Terms of Service or other legal rights, and complying with applicable laws and regulations.',
      'cs':
          '6. Pro účely dodržování právních předpisů - Včetně vymáhání našich Podmínek služby nebo jiných zákonných práv a dodržování platných zákonů a nařízení.',
      'ru':
          '6. В целях соблюдения законодательства - Включая принуждение к соблюдению наших Условий обслуживания или других юридических прав, а также соблюдение применимых законов и нормативных актов.',
    },
    'r5srsa6s': {
      'en':
          '7. Use of AI technology — We use artificial intelligence to analyze the text of your sentiment recordings to provide personalized statistics or recommendations, or to improve app features (e.g., smart text suggestions). Your data will not be used to train third-party AI models without your explicit consent, unless it is strictly necessary to provide a specific feature and is expressly stated in our Terms of Service.',
      'cs':
          '7. Použití technologie AI — Používáme umělou inteligenci k analýze textu vašich záznamů nálady pro poskytování personalizovaných statistik nebo doporučení, nebo ke zlepšení funkcí aplikace (např. chytré návrhy textu). Vaše data nebudou použita k trénování modelů AI třetích stran bez vašeho výslovného souhlasu, pokud to není nezbytně nutné pro poskytnutí konkrétní funkce a výslovně uvedeno v našich Podmínkách služby.',
      'ru':
          '7. Использование технологии ИИ — Мы используем искусственный интеллект для анализа текста ваших записей настроения для предоставления персонализированной статистики или рекомендаций, или для улучшения функций приложения (например, интеллектуальные текстовые предложения). Ваши данные не будут использоваться для обучения сторонних моделей ИИ без вашего явного согласия, если это не является абсолютно необходимым для предоставления конкретной функции и прямо указано в наших Условиях обслуживания.',
    },
    '6kmzxciz': {
      'en': '4. Sharing your information',
      'cs': '4. Sdílení vašich informací',
      'ru': '4. Передача вашей информации',
    },
    'dm7h4gp2': {
      'en':
          'We do not sell your personal data. We may share the information we collect about you in certain situations:',
      'cs':
          'Vaše osobní údaje neprodáváme. Informace, které o vás shromažďujeme, můžeme sdílet v určitých situacích:',
      'ru':
          'Мы не продаём ваши персональные данные. Мы можем передавать собранную о вас информацию в определённых ситуациях:',
    },
    'cl1jtp35': {
      'en':
          '1. Service providers — We may share your information with third-party vendors and service providers who perform services for us or on our behalf. These include, for example:',
      'cs':
          '1. Poskytovatelé služeb — Vaše informace můžeme sdílet s dodavateli a poskytovateli služeb třetích stran, kteří pro nás nebo naším jménem vykonávají služby. Patří mezi ně například:',
      'ru':
          '1. Поставщикам услуг — Мы можем передавать вашу информацию сторонним поставщикам и поставщикам услуг, которые выполняют услуги для нас или от нашего имени. К ним относятся, например:',
    },
    'bd2lncs8': {
      'en':
          '- Cloud hosting services — For example, Google Cloud Platform or similar, where Application and Web data is stored.',
      'cs':
          '- Služby cloudového hostingu — Například Google Cloud Platform nebo podobné, kde jsou uložena data Aplikace a Webu.',
      'ru':
          '- Услуги облачного хостинга — Например, Google Cloud Platform или аналогичные, где хранятся данные Приложения и Веба.',
    },
    '51vg1fvo': {
      'en':
          '- Analytics services — For example, Google Analytics/Firebase Analytics to track Application and Web usage, Crashlytics/Sentry for error reporting and stability improvements.',
      'cs':
          '- Analytické služby — Například Google Analytics/Firebase Analytics pro sledování používání Aplikace a Webu, Crashlytics/Sentry pro hlášení chyb a zlepšování stability.',
      'ru':
          '- Аналитические службы — Например, Google Analytics/Firebase Analytics для отслеживания использования Приложения и Веба, Crashlytics / Sentry для отчётов об ошибках и повышения стабильности.',
    },
    'nfvd955x': {
      'en':
          '- Payment gateway — Apple App Store, Google Play Store, Stripe to process payments.',
      'cs':
          '- Platební brána — Apple App Store, Google Play Store, Stripe pro zpracování plateb.',
      'ru':
          '- Платёжный шлюз — Apple App Store, Google Play Store, Stripe для обработки платежей.',
    },
    'qxhhauwd': {
      'en':
          '- AI service providers — If we use external AI APIs (e.g. for natural language processing), the data necessary for the service may be transferred to these providers. These providers are contractually obligated to protect your data and use it exclusively to provide services to us.',
      'cs':
          '- Poskytovatelé služeb AI — Pokud používáme externí API AI (např. pro zpracování přirozeného jazyka), data nezbytná pro službu mohou být těmto poskytovatelům předána. Tito poskytovatelé jsou smluvně zavázáni chránit vaše data a používat je výhradně k poskytování služeb pro nás.',
      'ru':
          '- Поставщики услуг ИИ — Если мы используем внешние API ИИ (например, для обработки естественного языка), данные, необходимые для работы сервиса, могут быть переданы этим поставщикам. Эти поставщики по договору обязаны защищать ваши данные и использовать их исключительно для предоставления услуг нам.',
    },
    'ywzqwrq2': {
      'en':
          '2. To comply with law or to protect rights - We may disclose your information if required to do so by law or in the good faith belief that such action is necessary to comply with a legal obligation, protect our rights or property, or act in urgent circumstances to protect the personal safety of users of the Application or the public.',
      'cs':
          '2. V souladu se zákonem nebo pro ochranu práv -  Vaše informace můžeme zpřístupnit, pokud to vyžaduje zákon, nebo v dobré víře, že takové kroky jsou nezbytné pro splnění zákonné povinnosti, ochranu našich práv nebo majetku, nebo v naléhavých případech pro ochranu osobní bezpečnosti uživatelů Aplikace nebo veřejnosti.',
      'ru':
          '2. В соответствии с законом или для защиты прав - Мы можем раскрывать вашу информацию, если это требуется по закону, или в добросовестном убеждении, что такие действия необходимы для выполнения юридического обязательства, защиты наших прав или собственности, или в экстренных обстоятельствах для защиты личной безопасности пользователей Приложения или общественности.',
    },
    '3s1i1q2v': {
      'en':
          '3. With your consent — We may disclose your personal information for any other purpose with your express consent.',
      'cs':
          '3. S vaším souhlasem — Vaše osobní údaje můžeme zpřístupnit pro jakýkoli jiný účel s vaším výslovným souhlasem.',
      'ru':
          '3. С вашего согласия — Мы можем раскрывать вашу персональную информацию для любых других целей с вашего явного согласия.',
    },
    '5w0ax5ab': {
      'en': '5. Data storage and international transfers',
      'cs': '5. Uchovávání údajů a mezinárodní přenosy',
      'ru': '5. Хранение данных и международные передачи',
    },
    'o7uu0j34': {
      'en':
          'Your information, including personal data, may be transferred to — and stored on — computers located outside of your state, province, country or other governmental jurisdiction where the data protection laws may differ than those from your jurisdiction.',
      'cs':
          'Vaše informace, včetně osobních údajů, mohou být přenášeny na — a uchovávány na — počítačích umístěných mimo váš stát, provincii, zemi nebo jinou vládní jurisdikci, kde se zákony o ochraně údajů mohou lišit od zákonů vaší jurisdikce.',
      'ru':
          'Ваша информация, включая персональные данные, может быть передана и храниться на компьютерах, расположенных за пределами вашего штата, провинции, страны или другой правительственной юрисдикции, где законы о защите данных могут отличаться от законов вашей юрисдикции.',
    },
    's7pi6l6n': {
      'en':
          'As a data controller based in the Czech Republic (European Union), we will take all steps reasonably necessary to ensure that your data is treated securely and in accordance with this Privacy Policy and the GDPR.',
      'cs':
          'Jako správce údajů se sídlem v České republice (Evropská unie) podnikneme veškeré kroky přiměřeně nezbytné k zajištění toho, aby s vašimi údaji bylo zacházeno bezpečně a v souladu s těmito Zásadami ochrany osobních údajů a GDPR.',
      'ru':
          'Будучи контролёром данных, базирующимся в Чешской Республике (Европейский Союз), мы предпримем все разумно необходимые шаги для обеспечения безопасной обработки ваших данных в соответствии с настоящей Политикой конфиденциальности и GDPR.',
    },
    '8itnhr6z': {
      'en':
          'For data transfers outside the European Union (e.g. to the United States, where many of our service providers such as Google, Apple, Stripe are based), we ensure that such transfers are made on the basis of adequate safeguards, such as Standard Contractual Clauses (SCC) approved by the European Commission or other mechanisms in force approved by the GDPR. In this way, we ensure that your data is protected even in countries outside the EU at a level consistent with the GDPR.',
      'cs':
          'Pro přenosy dat mimo Evropskou unii (např. do USA, kde sídlí mnoho našich poskytovatelů služeb, jako jsou Google, Apple, Stripe), zajišťujeme, že takové přenosy jsou prováděny na základě odpovídajících záruk, jako jsou Standardní smluvní doložky (Standard Contractual Clauses - SCC) schválené Evropskou komisí nebo jiné platné mechanismy schválené GDPR. Tímto způsobem zajišťujeme, že vaše data jsou chráněna i v zemích mimo EU na úrovni odpovídající GDPR.',
      'ru':
          'Для передачи данных за пределы Европейского Союза (например, в США, где базируются многие наши поставщики услуг, такие как Google, Apple, Stripe), мы гарантируем, что такая передача осуществляется на основе адекватных гарантий, таких как Стандартные договорные положения (Standard Contractual Clauses - SCC), одобренные Европейской комиссией, или других действующих механизмов, одобренных GDPR. Таким образом, мы обеспечиваем защиту ваших данных даже в странах за пределами ЕС на уровне, соответствующем GDPR.',
    },
    'd6pv5gdc': {
      'en': '6. Your data protection rights (GDPR)',
      'cs': '6. Vaše práva na ochranu údajů (GDPR)',
      'ru': '6. Ваши права на защиту данных (GDPR)',
    },
    'lsadelt6': {
      'en':
          'If you are a resident of the European Economic Area (EEA) or the United Kingdom, you have the following rights under the GDPR and applicable national laws:',
      'cs':
          'Pokud jste rezidentem Evropského hospodářského prostoru (EHP) nebo Spojeného království, máte podle GDPR a příslušných vnitrostátních zákonů následující práva:',
      'ru':
          'Если вы являетесь резидентом Европейской экономической зоны (ЕЭЗ) или Великобритании, вы имеете следующие права в соответствии с GDPR и соответствующими национальными законами:',
    },
    'thupvb1e': {
      'en':
          '1. Right of access — You have the right to obtain confirmation as to whether personal data concerning you is being processed and, if so, to access that data and other information.',
      'cs':
          '1. Právo na přístup — Máte právo získat potvrzení, zda jsou osobní údaje, které se vás týkají, zpracovávány, a pokud ano, získat k těmto údajům a dalším informacím přístup.',
      'ru':
          '1. Право на доступ — Вы имеете право получить подтверждение, обрабатываются ли ваши персональные данные, и если да, получить доступ к этим данным и другой информации.',
    },
    '81gotprb': {
      'en':
          '2. Right to rectification — You have the right to have inaccurate personal data concerning you rectified without undue delay.',
      'cs':
          '2. Právo na opravu — Máte právo na to, abychom bez zbytečného odkladu opravili nepřesné osobní údaje, které se vás týkají.',
      'ru':
          '2. Право на исправление — Вы имеете право на то, чтобы мы без неоправданной задержки исправили неточные персональные данные, касающиеся вас.',
    },
    'zb1qe3rt': {
      'en':
          '3. Right to erasure («right to be forgotten») - You have the right to have personal data concerning you erased without undue delay where certain conditions are met (e.g. the data is no longer necessary for the purposes for which it was collected).',
      'cs':
          '3. Právo na výmaz («právo být zapomenut») - Máte právo na to, abychom bez zbytečného odkladu vymazali osobní údaje, které se vás týkají, pokud jsou splněny určité podmínky (např. údaje již nejsou potřebné pro účely, pro které byly shromážděny).',
      'ru':
          '3. Право на удаление («право быть забытым») - Вы имеете право на то, чтобы мы без неоправданной задержки удалили касающиеся вас персональные данные, если соблюдены определённые условия (например, данные больше не нужны для целей, для которых они были собраны).',
    },
    'bbm7b3hb': {
      'en':
          '4. Right to restriction of processing - You have the right to have the processing of your data restricted where certain conditions are met (e.g. you contest the accuracy of the data).',
      'cs':
          '4. Právo na omezení zpracování - Máte právo na to, abychom omezili zpracování vašich údajů, pokud jsou splněny určité podmínky (např. zpochybňujete přesnost údajů).',
      'ru':
          '4. Право на ограничение обработки - Вы имеете право на то, чтобы мы ограничили обработку ваших данных, если соблюдены определённые условия (например, вы оспариваете точность данных).',
    },
    'njn29cu5': {
      'en':
          '5. Right to object - You have the right to object to the processing of your personal data where the processing is based on legitimate interests or for direct marketing purposes.',
      'cs':
          '5. Právo vznést námitku - Máte právo vznést námitku proti zpracování vašich osobních údajů, pokud je zpracování založeno na oprávněných zájmech nebo pro účely přímého marketingu.',
      'ru':
          '5. Право на возражение - Вы имеете право возражать против обработки ваших персональных данных, если обработка основана на законных интересах или для целей прямого маркетинга.',
    },
    'kwwb17ri': {
      'en':
          '6. Right to data portability - You have the right to receive personal data concerning you in a structured, commonly used and machine-readable format and to transmit it to another controller, if the processing is based on consent or a contract and is carried out by automated means.',
      'cs':
          '6. Právo na přenositelnost údajů - Máte právo získat osobní údaje, které se vás týkají, ve strukturovaném, běžně používaném a strojově čitelném formátu a předat je jinému správci, pokud je zpracování založeno na souhlasu nebo smlouvě a provádí se automatizovaně.',
      'ru':
          '6. Право на переносимость данных - Вы имеете право получить персональные данные, касающиеся вас, в структурированном, общепринятом и машиночитаемом формате и передать их другому контролёру, если обработка основана на согласии или договоре и осуществляется автоматизированными средствами.',
    },
    'fmtbc2af': {
      'en':
          '7. Right to withdraw consent - You have the right to withdraw your consent to the processing of personal data at any time, if the processing is based on your consent. Withdrawal of consent does not affect the lawfulness of processing based on consent before its withdrawal.',
      'cs':
          '7. Právo odvolat souhlas - Máte právo kdykoli odvolat svůj souhlas se zpracováním osobních údajů, pokud je zpracování založeno na vašem souhlasu. Odvolání souhlasu nemá vliv na zákonnost zpracování založeného na souhlasu před jeho odvoláním.',
      'ru':
          '7. Право на отзыв согласия - Вы имеете право в любое время отозвать своё согласие на обработку персональных данных, если обработка основана на вашем согласии. Отзыв согласия не влияет на законность обработки, основанной на согласии до его отзыва.',
    },
    'pyzyeqg2': {
      'en':
          'How to exercise your rights: You can exercise these rights by contacting us at info@moodpic.app. We will process your request in accordance with the GDPR and other applicable laws. We may ask you to prove your identity before we can fulfill your request.',
      'cs':
          'Jak uplatnit svá práva: Tato práva můžete uplatnit tak, že nás kontaktujete na adrese info@moodpic.app. Vaši žádost zpracujeme v souladu s GDPR a dalšími platnými zákony. Před splněním vaší žádosti vás můžeme požádat o ověření vaší totožnosti.',
      'ru':
          'Как реализовать свои права: Эти права вы можете реализовать, связавшись с нами по адресу info@moodpic.app. Мы обработаем ваш запрос в соответствии с GDPR и другими применимыми законами. Мы можем попросить вас о подтверждении вашей личности, прежде чем сможем выполнить ваш запрос.',
    },
    'xc2esqg1': {
      'en':
          'If you have concerns about our processing of your personal data, you have the right to lodge a complaint with the supervisory authority in your country of residence in the EEA/UK. For the Czech Republic, this is the Office for Personal Data Protection (ÚOOÚ).',
      'cs':
          'Pokud máte obavy ohledně našeho zpracování vašich osobních údajů, máte právo podat stížnost u dozorového úřadu v zemi vašeho bydliště v EHP/UK. Pro Českou republiku je to Úřad pro ochranu osobních údajů (ÚOOÚ).',
      'ru':
          'Если у вас есть опасения относительно нашей обработки ваших персональных данных, вы имеете право подать жалобу в надзорный орган в стране вашего проживания в ЕЭЗ/Великобритании. Для Чешской Республики это Управление по защите персональных данных (ÚOOÚ).',
    },
    'amlo3w15': {
      'en': '7. Data security',
      'cs': '7. Bezpečnost údajů',
      'ru': '7. Безопасность данных',
    },
    'moh9w1yn': {
      'en':
          'We have implemented administrative, technical and physical security measures to help protect your personal information. These include:',
      'cs':
          'Zavedli jsme administrativní, technická a fyzická bezpečnostní opatření, která pomáhají chránit vaše osobní informace. Patří mezi ně:',
      'ru':
          'Мы внедрили административные, технические и физические меры безопасности, которые помогают защитить вашу персональную информацию. К ним относятся:',
    },
    '9fqxqmrs': {
      'en':
          'Encryption — We use encryption of data both at rest and in transit (e.g. SSL/TLS for communications).',
      'cs':
          '1. Šifrování — Používáme šifrování dat jak v klidovém stavu, tak při přenosu (např. SSL/TLS pro komunikaci).',
      'ru':
          '1. Шифрование — Мы используем шифрование данных как в состоянии покоя, так и при передаче (например, SSL/TLS для связи).',
    },
    'p6yy99m6': {
      'en':
          '2. Pseudonymization/Anonymization — Where possible and appropriate, we use pseudonymized or anonymized data for analytical purposes.',
      'cs':
          '2. Pseudonymizace/Anonymizace — Kde je to možné a vhodné, používáme pro analytické účely pseudonymizovaná nebo anonymizovaná data.',
      'ru':
          '2. Псевдонимизация/Анонимизация — Где это возможно и уместно, мы используем псевдонимизированные или анонимизированные данные для аналитических целей.',
    },
    '3bsjejiq': {
      'en':
          '3. Access Control — We limit access to your personal data to only those employees or contractors who need to know it to perform their jobs.',
      'cs':
          '3. Řízení přístupu — Omezujeme přístup k vašim osobním údajům pouze na ty zaměstnance nebo dodavatele, kteří je potřebují znát pro výkon své práce.',
      'ru':
          '3. Контроль доступа — Мы ограничиваем доступ к вашим персональным данным только тем сотрудникам или подрядчикам, которым необходимо знать их для выполнения своих обязанностей.',
    },
    '2aopnuh6': {
      'en':
          '4. Secure Servers — Our services are hosted on secure cloud platforms that meet high security standards.',
      'cs':
          '4. Zabezpečené servery — Naše služby jsou hostovány na zabezpečených cloudových platformách, které splňují vysoké bezpečnostní standardy.',
      'ru':
          '4. Безопасные серверы — Наши услуги размещены на защищенных облачных платформах, которые соответствуют высоким стандартам безопасности.',
    },
    '04zawjf8': {
      'en': '5. Routine Backups - We regularly back up data to prevent loss.',
      'cs':
          '5. Pravidelné zálohování - Pravidelně zálohujeme data, abychom zabránili jejich ztrátě.',
      'ru':
          '5. Регулярное резервное копирование - Мы регулярно создаем резервные копии данных, чтобы предотвратить их потерю.',
    },
    '3sxd6v9p': {
      'en':
          'While we have taken reasonable steps to protect the personal information you provide to us, please be aware that no security measures are perfect or impenetrable.',
      'cs':
          'Přestože jsme podnikli přiměřené kroky k ochraně osobních údajů, které nám poskytujete, mějte prosím na paměti, že žádná bezpečnostní opatření nejsou dokonalá ani neproniknutelná.',
      'ru':
          'Хотя мы предприняли разумные меры для защиты предоставленной вами персональной информации, имейте в виду, что никакие меры безопасности не являются совершенными или неприступными.',
    },
    'mbdska3e': {
      'en': '8. Children\'s privacy',
      'cs': '8. Ochrana soukromí dětí',
      'ru': '8. Конфиденциальность детей',
    },
    'ao5fpafu': {
      'en':
          'Our Service is not directed to individuals under the age of 16 (“Children”). We do not knowingly collect personal identification information from children under the age of 16. If you are a parent or guardian and you are aware that your child has provided us with personal information, please contact us. If we discover that we have collected personal information from children without verification of parental consent, we will take steps to remove that information from our servers.',
      'cs':
          'Naše služba není určena osobám mladším 16 let („Děti“). Vědomě neshromažďujeme osobní identifikační údaje od dětí mladších 16 let. Pokud jste rodič nebo opatrovník a víte, že nám vaše dítě poskytlo osobní údaje, kontaktujte nás prosím. Pokud zjistíme, že jsme shromáždili osobní údaje od dětí bez ověření souhlasu rodičů, podnikneme kroky k odstranění těchto informací z našich serverů.',
      'ru':
          'Наш сервис не предназначен для лиц младше 16 лет («Дети»). Мы сознательно не собираем личную идентификационную информацию от детей младше 16 лет. Если вы являетесь родителем или опекуном и вам известно, что ваш ребёнок предоставил нам персональные данные, пожалуйста, свяжитесь с нами. Если мы обнаружим, что собрали персональные данные от детей без подтверждения согласия родителей, мы предпримем шаги для удаления этой информации с наших серверов.',
    },
    'yy5tyo5l': {
      'en': '9. Changes to this Privacy Policy',
      'cs': '9. Změny těchto Zásad ochrany osobních údajů',
      'ru': '9. Изменения в настоящей Политике конфиденциальности',
    },
    'pmoeqqpi': {
      'en':
          'We may update our Privacy Policy from time to time. We will notify you of any changes by posting the new Privacy Policy on this page and updating the “Effective Date” at the top. You are advised to review this Privacy Policy periodically for changes. Changes to this Privacy Policy are effective when they are posted on this page.',
      'cs':
          'Naše Zásady ochrany osobních údajů můžeme čas od času aktualizovat. O jakýchkoli změnách vás budeme informovat zveřejněním nových Zásad ochrany osobních údajů na této stránce a aktualizací „Data účinnosti“ v horní části. Doporučujeme vám pravidelně kontrolovat tyto Zásady ochrany osobních údajů, zda nedošlo ke změnám. Změny těchto Zásad ochrany osobních údajů vstupují v platnost okamžikem jejich zveřejnění na této stránce.',
      'ru':
          'Мы можем время от времени обновлять нашу Политику конфиденциальности. Мы будем уведомлять вас о любых изменениях, публикуя новую Политику конфиденциальности на этой странице и обновляя «Дату вступления в силу» вверху. Рекомендуется периодически просматривать эту Политику конфиденциальности на предмет изменений. Изменения в настоящей Политике конфиденциальности вступают в силу после их публикации на этой странице.',
    },
    'v59a2fh8': {
      'en': '10. Contact us',
      'cs': '10. Kontaktujte nás',
      'ru': '10. Свяжитесь с нами',
    },
    'fxt0twhm': {
      'en':
          'If you have any questions regarding this Privacy Policy, please contact us at: info@moodpic.app',
      'cs':
          'Máte-li jakékoli dotazy týkající se těchto Zásad ochrany osobních údajů, kontaktujte nás prosím na adrese: info@moodpic.app',
      'ru':
          'Если у вас есть какие-либо вопросы относительно настоящей Политики конфиденциальности, пожалуйста, свяжитесь с нами по адресу: info@moodpic.app',
    },
    '06w1eiiw': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    'sss93s9t': {
      'en': 'Privacy Policy',
      'cs': 'Zásady ochrany osobních údajů',
      'ru': 'Политика конфиденциальности',
    },
    'wcx70ifi': {
      'en': 'Terms and Conditions',
      'cs': 'Obchodní podmínky',
      'ru': 'Условия использования',
    },
    '8u0pvvdm': {
      'en': 'All rights reserved.',
      'cs': 'Všechna práva vyhrazena.',
      'ru': 'Все права защищены.',
    },
    'npuu6jws': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    'ndoevwye': {
      'en': 'Privacy Policy',
      'cs': 'Zásady ochrany osobních údajů',
      'ru': 'Политика конфиденциальности',
    },
    'oosmw8p2': {
      'en': 'Terms and Conditions',
      'cs': 'Obchodní podmínky',
      'ru': 'Условия использования',
    },
    'upxaizbg': {
      'en': 'All rights reserved.',
      'cs': 'Všechna práva vyhrazena.',
      'ru': 'Все права защищены.',
    },
    'qi7bo9vl': {
      'en': 'Home',
      'cs': '',
      'ru': '',
    },
  },
  // Terms
  {
    '24ipdesg': {
      'en': 'Menu',
      'cs': 'Menu',
      'ru': 'Меню',
    },
    '3fpawy9k': {
      'en': 'Quick Moodpic Navigation',
      'cs': 'Rychlá navigace Moodpic',
      'ru': 'Быстрая навигация Moodpic',
    },
    '63v6ddb4': {
      'en': 'Home',
      'cs': 'Domů',
      'ru': 'Главная',
    },
    '2wvlfji5': {
      'en': 'Your creative workflow starts here',
      'cs': 'Začněte svůj tvůrčí proces zde',
      'ru': 'Начало вашего творческого процесса',
    },
    'u75b7eud': {
      'en': 'Demo Moodboard',
      'cs': 'Ukázkový moodboard',
      'ru': 'Демо-мудборд',
    },
    '1uafteml': {
      'en': 'Browse a sample board and workflow',
      'cs': 'Prohlédněte si ukázkový moodboard a postup',
      'ru': 'Посмотрите пример мудборда и рабочего процесса',
    },
    '7nq4ifii': {
      'en': 'Contacts',
      'cs': 'Kontakt',
      'ru': 'Контакты',
    },
    'zp9t5w37': {
      'en': 'Get in touch with the Moodpic team',
      'cs': 'Spojte se s týmem Moodpic',
      'ru': 'Свяжитесь с командой Moodpic',
    },
    't9h2srx4': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    'pc6lu167': {
      'en': 'Home',
      'cs': 'Domů',
      'ru': 'Главная',
    },
    '0ypdbj89': {
      'en': 'Demo Moodboard',
      'cs': 'Ukázkový moodboard',
      'ru': 'Демо-мудборд',
    },
    'anbuoqsi': {
      'en': 'Contacts',
      'cs': 'Kontakty',
      'ru': 'Контакты',
    },
    'w9ciiwbo': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    '9m6t02uo': {
      'en': 'Terms of Service',
      'cs': 'Podmínky použití',
      'ru': 'Условия использования',
    },
    'h8w7rmhn': {
      'en': 'Effective Date: July 20, 2025',
      'cs': 'Datum účinnosti: 20. 7. 2025',
      'ru': 'Дата вступления в силу: 20.7.2025',
    },
    '8k5h4sy5': {
      'en':
          'Welcome to Moodpic.app. These Terms of Service (\"Terms\") govern your access to and use of our mobile application (\"App\") and our website (\"Site\"), provided by Ievgeniia Kobzeva (\"we\", \"us\", \"our\"). By using the App or Site, you acknowledge that you have read, understood, and agree to be bound by these Terms. If you do not agree with any part of these Terms, you must not use the App or Site.',
      'cs':
          'Vítejte v aplikaci Moodpic.app. Tyto Podmínky použití („Podmínky“) upravují váš přístup k naší mobilní aplikaci (dále jen „Aplikace“) a naší webové stránce (dále jen „Stránka“) a jejich používání, které poskytuje Ievgeniia Kobzeva („my“, „nás“, „naše“). Používáním Aplikace nebo Stránky potvrzujete, že jste si přečetli tyto Podmínky, rozumíte jim a souhlasíte s tím, že jimi budete vázáni. Pokud s jakoukoli částí těchto Podmínek nesouhlasíte, nesmíte Aplikaci ani Stránku používat.',
      'ru':
          'Добро пожаловать в Moodpic.app. Настоящие Условия использования («Условия») регулируют ваш доступ и использование нашего мобильного приложения (далее «Приложение») и нашего веб-сайта (далее «Сайт»), предоставляемых Ievgeniia Kobzeva («мы», «нас», «наш»). Используя Приложение или Сайт, вы подтверждаете, что прочитали, поняли и соглашаетесь соблюдать настоящие Условия. Если вы не согласны с какой-либо частью настоящих Условий, вы не должны использовать Приложение или Сайт.',
    },
    '1cz3yax9': {
      'en':
          'We are located in the Czech Republic. These Terms have been drafted in accordance with European standards for digital services.',
      'cs':
          'Sídlíme v České republice. Tyto Podmínky byly vypracovány v souladu s evropskými standardy pro digitální služby.',
      'ru':
          'Мы находимся в Чешской Республике. Эти Условия составлены с учетом европейских стандартов для цифровых услуг.',
    },
    'ds24xpei': {
      'en': '1. Agreement to Terms',
      'cs': '1. Souhlas s Podmínkami',
      'ru': '1. Согласие с Условиями',
    },
    '7807pqih': {
      'en': 'By accessing and using the App or Site, you acknowledge that:',
      'cs':
          'Přístupem k Aplikaci nebo Stránce a jejich používáním potvrzujete, že:',
      'ru':
          'Получая доступ к Приложению или Сайту и используя их, вы подтверждаете, что:',
    },
    'g0r7b08l': {
      'en':
          '1. You have read, understood, and agree to abide by these Terms, as well as our Privacy Policy.',
      'cs':
          '1. Jste si přečetli tyto Podmínky, rozumíte jim a souhlasíte s jejich dodržováním, stejně jako s našimi Zásadami ochrany osobních údajů.',
      'ru':
          '1. Прочитали, поняли и соглашаетесь соблюдать настоящие Условия, а также нашу Политику конфиденциальности.',
    },
    'y838yk9x': {
      'en':
          '2. If you do not agree to all of these Terms, you are expressly prohibited from using the App and Site, and you must immediately cease their use.',
      'cs':
          '2. Pokud nesouhlasíte se všemi těmito Podmínkami, je vám výslovně zakázáno Aplikaci a Stránku používat a musíte jejich používání okamžitě ukončit.',
      'ru':
          '2. Если вы не согласны со всеми настоящими Условиями, вам прямо запрещается использовать Приложение и Сайт, и вы должны немедленно прекратить их использование.',
    },
    '0qvagkph': {
      'en': '2. Changes to Terms',
      'cs': '2. Změny Podmínek',
      'ru': '2. Изменения Условий',
    },
    'itb2b2cy': {
      'en':
          'We reserve the right, at our sole discretion, to make changes or modifications to these Terms at any time and for any reason. We will notify you of any changes by updating the \"Effective Date\" of these Terms. You waive any right to receive specific notice of each such change. It is your responsibility to periodically review these Terms to stay informed of updates. Your continued use of the App or Site after the date of publication of the revised Terms will signify your acceptance of such changes.',
      'cs':
          'Vyhrazujeme si právo podle vlastního uvážení kdykoli a z jakéhokoli důvodu provádět změny nebo úpravy těchto Podmínek. O jakýchkoli změnách vás budeme informovat aktualizací data „Datum účinnosti“ těchto Podmínek. Vzdáváte se jakéhokoli práva na obdržení konkrétního oznámení o každé takové změně. Je vaší odpovědností tyto Podmínky pravidelně kontrolovat, abyste byli informováni o aktualizacích. Vaše další používání Aplikace nebo Stránky po datu zveřejnění revidovaných Podmínek bude znamenat váš souhlas s těmito změnami.',
      'ru':
          'Мы оставляем за собой право по нашему усмотрению вносить изменения или модификации в настоящие Условия в любое время и по любой причине. Мы уведомим вас о любых изменениях, обновив дату «Дата вступления в силу» настоящих Условий. Вы отказываетесь от любого права получать конкретное уведомление о каждом таком изменении. Вы обязаны периодически просматривать настоящие Условия, чтобы быть в курсе обновлений. Ваше дальнейшее использование Приложения или Сайта после даты публикации пересмотренных Условий будет означать ваше согласие с такими изменениями.',
    },
    '0mjtz6zj': {
      'en': '3. App and Site Users',
      'cs': '3. Uživatelé Aplikace a Stránky',
      'ru': '3. Пользователи Приложения и Сайта',
    },
    'zcnf648z': {
      'en':
          'The App and Site are intended for users who have reached the age of 16. If you are under 16 years of age, you may not use the App or Site. If you are a parent or guardian of a minor using the App or Site, you agree:',
      'cs':
          'Aplikace a Stránka jsou určeny uživatelům, kteří dosáhli věku 16 let. Pokud je vám méně než 16 let, nesmíte Aplikaci ani Stránku používat. Pokud jste rodičem nebo opatrovníkem nezletilé osoby používající Aplikaci nebo Stránku, souhlasíte s tím, že:',
      'ru':
          'Приложение и Сайт предназначены для пользователей, достигших возраста 16 лет. Если вам меньше 16 лет, вы не можете использовать Приложение или Сайт. Если вы являетесь родителем или опекуном несовершеннолетнего, использующего Приложение или Сайт, вы соглашаетесь:',
    },
    'ish9emyz': {
      'en': '1. To be fully responsible for the online conduct of such minor.',
      'cs':
          '1. Ponesete plnou odpovědnost za online chování takové nezletilé osoby.',
      'ru':
          '1. Нести полную ответственность за онлайн-поведение такого несовершеннолетнего.',
    },
    'ohhjjgh5': {
      'en': '2. To monitor access to and use of the App or Site.',
      'cs':
          '2. Budete dohlížet na přístup k Aplikaci nebo Stránce a jejich používání.',
      'ru':
          '2. Контролировать доступ к Приложению или Сайту и его использование.',
    },
    '3hwv09mu': {
      'en': '3. To be responsible for the consequences of any misuse.',
      'cs': '3. Budete odpovídat za následky jakéhokoli zneužití.',
      'ru': '3. Отвечать за последствия любого неправомерного использования.',
    },
    'my3y8mxo': {
      'en': '4. Intellectual Property',
      'cs': '4. Duševní vlastnictví',
      'ru': '4. Интеллектуальная собственность',
    },
    'pwfiqos0': {
      'en':
          'Unless otherwise indicated, the App and Site, including all source code, databases, functionality, software, website designs, audio, video, text, photographs, and graphics (the \"Content\"), as well as trademarks, service marks, and logos contained therein (the \"Marks\"), are our property and are controlled by us or licensed to us. They are protected by copyright and trademark laws, as well as various other intellectual property rights.',
      'cs':
          'Není-li uvedeno jinak, Aplikace a Stránka, včetně veškerého zdrojového kódu, databází, funkcí, softwaru, designu webových stránek, audia, videa, textu, fotografií a grafiky (dále jen „Obsah“), jakož i ochranných známek, servisních známek a log v nich obsažených (dále jen „Známky“), jsou naším vlastnictvím a jsou námi kontrolovány nebo nám licencovány. Jsou chráněny zákony o autorských právech a ochranných známkách, jakož i různými dalšími právy duševního vlastnictví.',
      'ru':
          'Если не указано иное, Приложение и Сайт, включая весь исходный код, базы данных, функциональность, программное обеспечение, дизайн веб-сайтов, аудио, видео, текст, фотографии и графику (далее «Контент»), а также товарные знаки, знаки обслуживания и логотипы, содержащиеся в них (далее «Знаки»), являются нашей собственностью и контролируются нами или лицензированы нами. Они защищены законами об авторском праве и товарных знаках, а также различными другими правами интеллектуальной собственности.',
    },
    'cq1max01': {
      'en':
          'A personal, non-transferable, non-exclusive, revocable license is granted to access and use the App/Site solely for your personal, non-commercial purposes. All rights not expressly granted to you in relation to the App/Site, Content, and Marks are reserved.',
      'cs':
          'Uděluje se osobní, nepřenosná, nevýhradní, odvolatelná licence k přístupu k Aplikaci/Stránce a jejímu používání výhradně pro vaše osobní, nekomerční účely. Veškerá práva, která vám nebyla výslovně udělena v souvislosti s Aplikací/Stránkou, Obsahem a Známkami, jsou vyhrazena.',
      'ru':
          'Предоставляется личная, непередаваемая, неисключительная, отзывная лицензия на доступ и использование Приложения/Сайта исключительно для ваших личных, некоммерческих целей. Все права, явно не предоставленные вам в отношении Приложения/Сайта, Контента и Знаков, защищены.',
    },
    'mtkllib0': {
      'en': '5. User Representations',
      'cs': '5. Prohlášení uživatele',
      'ru': '5. Представления пользователя',
    },
    'fypwbsw7': {
      'en': 'By using the App or Site, you represent and warrant that:',
      'cs': 'Používáním Aplikace nebo Stránky prohlašujete a zaručujete, že:',
      'ru': 'Используя Приложение или Сайт, вы заявляете и гарантируете, что:',
    },
    'ugyhchtp': {
      'en':
          '1. All registration information you provide will be true, accurate, current, and complete.',
      'cs':
          '1. Veškeré registrační informace, které poskytnete, budou pravdivé, přesné, aktuální a úplné.',
      'ru':
          '1. Вся предоставленная вами регистрационная информация будет правдивой, точной, актуальной и полной.',
    },
    'uk4toup1': {
      'en':
          '2. You will maintain the accuracy of such information and promptly update it as necessary.',
      'cs':
          '2. Budete udržovat přesnost těchto informací a v případě potřeby je včas aktualizovat.',
      'ru':
          '2. Вы будете поддерживать точность такой информации и своевременно обновлять её по мере необходимости.',
    },
    'xow2nv9v': {
      'en':
          '3. You have the legal capacity and agree to comply with these Terms.',
      'cs':
          '3. Máte právní způsobilost a souhlasíte s dodržováním těchto Podmínek.',
      'ru':
          '3. Вы обладаете правоспособностью и соглашаетесь соблюдать настоящие Условия.',
    },
    'do6bh4g6': {
      'en':
          '4. You will not access the App or Site through automated or non-human means, whether by a bot, script, or otherwise.',
      'cs':
          '4. Nebudete přistupovat k Aplikaci nebo Stránce pomocí automatizovaných nebo nelidských prostředků, ať už prostřednictvím bota, skriptu nebo jiným způsobem.',
      'ru':
          '4. Вы не будете получать доступ к Приложению или Сайту с помощью автоматизированных или нечеловеческих средств, будь то бот, скрипт или иным образом.',
    },
    'qixg61bb': {
      'en':
          '5. You will not use the App or Site for any illegal or unauthorized purpose.',
      'cs':
          '5. Nebudete používat Aplikaci nebo Stránku k žádnému nezákonnému nebo neoprávněnému účelu.',
      'ru':
          '5. Вы не будете использовать Приложение или Сайт для каких-либо незаконных или несанкционированных целей.',
    },
    'dbfdgs9y': {
      'en':
          '6. Your use of the App or Site will not violate any applicable laws or regulations.',
      'cs':
          '6. Vaše používání Aplikace nebo Stránky neporuší žádné platné zákony nebo předpisy.',
      'ru':
          '6. Ваше использование Приложения или Сайта не нарушит никаких применимых законов или нормативных актов.',
    },
    '9fjvmdan': {
      'en':
          'If you provide any information that is false, inaccurate, not current, or incomplete, we have the right to suspend or terminate your account and refuse any current or future use of the App and Site (or any part thereof).',
      'cs':
          'Pokud poskytnete jakékoli informace, které jsou nepravdivé, nepřesné, neaktuální nebo neúplné, máme právo pozastavit nebo ukončit váš účet a odmítnout jakékoli současné nebo budoucí používání Aplikace a Stránky (nebo jakékoli jejich části).',
      'ru':
          'Если вы предоставите какую-либо информацию, которая является ложной, неточной, неактуальной или неполной, мы имеем право приостановить или прекратить действие вашей учётной записи и отказать в любом текущем или будущем использовании Приложения и Сайта (или любой их части).',
    },
    '38ida8r1': {
      'en': '6. User Content',
      'cs': '6. Uživatelský obsah',
      'ru': '6. Пользовательский контент',
    },
    'xlev758r': {
      'en':
          'You understand that all User Content that you post, transmit, or otherwise make available on the App or Site is your sole responsibility. You agree that you will be solely responsible for any loss or damage related to the User Content you make available.',
      'cs':
          'Berete na vědomí, že za veškerý Uživatelský obsah, který zveřejníte, přenesete nebo jinak zpřístupníte v Aplikaci nebo na Stránce, nesete výhradní odpovědnost. Souhlasíte s tím, že budete výhradně odpovědní za jakoukoli ztrátu nebo škodu související s Uživatelským obsahem, který zpřístupníte.',
      'ru':
          'Вы понимаете, что весь Пользовательский контент, который вы публикуете, передаете или иным образом делаете доступным в Приложении или на Сайте, является вашей исключительной ответственностью. Вы соглашаетесь, что вы будете единолично ответственны за любые убытки или ущерб, связанные с Пользовательским контентом, который вы сделаете доступным.',
    },
    'al7nqmwe': {
      'en': 'You represent and warrant that:',
      'cs': 'Prohlašujete a zaručujete, že:',
      'ru': 'Вы подтверждаете и гарантируете, что:',
    },
    'wk66gw0d': {
      'en':
          '1. You either are the sole and exclusive owner of all User Content, or you have all rights, licenses, consents, and permissions necessary to use and authorize us to use such User Content in any manner permitted by these Terms.',
      'cs':
          '1. Buď jste jediným a výhradním vlastníkem veškerého Uživatelského obsahu, nebo máte všechna práva, licence, souhlasy a povolení nezbytná k používání a k tomu, abyste nám umožnili používat takový Uživatelský obsah jakýmkoli způsobem povoleným těmito Podmínkami.',
      'ru':
          '1. Вы либо являетесь единственным и исключительным владельцем всего Пользовательского контента, либо у вас есть все права, лицензии, согласия и разрешения, необходимые для использования и разрешения нам использования такого Пользовательского контента любым способом, разрешенным настоящими Условиями.',
    },
    'q7boxx2i': {
      'en':
          '2. Neither the User Content, nor your posting, uploading, publication, submission, or transmission of User Content, nor our use of User Content (or any part thereof) will:',
      'cs':
          '2. Ani Uživatelský obsah, ani vaše zveřejnění, nahrání, publikování, odeslání nebo přenos Uživatelského obsahu, ani naše používání Uživatelského obsahu (nebo jakékoli jeho části) nebude:',
      'ru':
          '2. Ни Пользовательский контент, ни ваше размещение, загрузка, публикация, отправка или передача Пользовательского контента, ни использование Пользовательского контента нами (или любой его части) не будут:',
    },
    'zsi60jqc': {
      'en':
          '- Cloud hosting services — For example, Google Cloud Platform or similar, where Application and Web data is stored.',
      'cs':
          '- Služby cloudového hostingu — Například Google Cloud Platform nebo podobné, kde jsou uložena data Aplikace a Webu.',
      'ru':
          '- Услуги облачного хостинга — Например, Google Cloud Platform или аналогичные, где хранятся данные Приложения и Веба.',
    },
    'rtdvxwzz': {
      'en':
          '- Infringe, misappropriate, or violate a patent, copyright, trademark, trade secret, moral rights, or other proprietary or intellectual property rights of third parties.',
      'cs':
          '- Porušovat, zneužívat nebo narušovat patent, autorské právo, ochrannou známku, obchodní tajemství, osobnostní práva nebo jiná vlastnická práva nebo práva duševního vlastnictví třetích stran.',
      'ru':
          '- Нарушать, незаконно присваивать или нарушать патент, авторское право, товарный знак, коммерческую тайну, моральные права или другие права собственности или интеллектуальной собственности третьих лиц.',
    },
    'rlndtite': {
      'en': '- Violate publicity or privacy rights.',
      'cs': '- Porušovat práva na publicitu nebo soukromí.',
      'ru':
          '- Нарушать права на публичное использование или конфиденциальность.',
    },
    'pbb91bhw': {
      'en': '- Result in a violation of any applicable law or regulation.',
      'cs': '- Vést k porušení jakéhokoli platného zákona nebo předpisu.',
      'ru':
          '- Приводить к нарушению любого применимого закона или нормативного акта.',
    },
    'n3i8q4qx': {
      'en':
          'You grant us a non-exclusive, royalty-free, transferable, sub-licensable, worldwide license to use, store, copy, modify, create derivative works, distribute, publish, transmit, broadcast, publicly perform, and publicly display User Content in all formats and on all distribution channels now known or later developed, for the purposes of operating, promoting, and improving the App and Site.',
      'cs':
          'Udělujete nám nevýhradní, bezplatnou, přenosnou, sublicencovatelnou, celosvětovou licenci k používání, uchovávání, kopírování, upravování, vytváření odvozených děl, distribuci, publikování, přenosu, vysílání, veřejnému provozování a veřejnému vystavování Uživatelského obsahu ve všech formátech a na všech distribučních kanálech, které jsou dnes známé nebo budou vyvinuty později, pro účely provozu, propagace a zlepšování Aplikace a Stránky.',
      'ru':
          'Вы предоставляете нам неисключительную, безвозмездную, передаваемую, сублицензируемую, всемирную лицензию на использование, хранение, копирование, изменение, создание производных работ, распространение, публикацию, передачу, трансляцию, публичное исполнение и публичную демонстрацию Пользовательского контента во всех форматах и на всех каналах распространения, известных сейчас или разработанных позже, для целей эксплуатации, продвижения и улучшения Приложения и Сайта.',
    },
    '0ndo4xg5': {
      'en': '7. Prohibited Activities',
      'cs': '7. Zakázané činnosti',
      'ru': '7. Запрещенная деятельность',
    },
    'x4xm6aev': {
      'en':
          'You may not access or use the App or Site for any purpose other than those for which we provide them. The App and Site may not be used in connection with any commercial projects, except those specifically approved or authorized by us.',
      'cs':
          'K Aplikaci nebo Stránce nesmíte přistupovat ani je používat k žádnému jinému účelu, než pro který je poskytujeme. Aplikace a Stránka nesmí být používány v souvislosti s žádnými komerčními projekty, kromě těch, které jsou námi výslovně schváleny.',
      'ru':
          'Вы не можете получать доступ к Приложению или Сайту или использовать их для каких-либо иных целей, кроме тех, для которых мы их предоставляем. Приложение и Сайт не могут использоваться в связи с какими-либо коммерческими проектами, кроме тех, которые специально одобрены или утверждены нами.',
    },
    'e441yq0s': {
      'en': 'As a user of the App or Site, you agree not to:',
      'cs':
          'Jako uživatel Aplikace nebo Stránky souhlasíte s tím, že nebudete:',
      'ru': 'В качестве пользователя Приложения или Сайта вы соглашаетесь не:',
    },
    '5368ck7p': {
      'en':
          '1. Systematically extract data or other content from the App or Site to create or compile, directly or indirectly, a collection, compilation, database, or directory without written permission from us.',
      'cs':
          '1. Systematicky získávat data oder jiný obsah z Aplikace nebo Stránky za účelem vytvoření nebo sestavení, ať už přímo nebo nepřímo, kolekce, kompilace, databáze nebo adresáře bez našeho písemného svolení.',
      'ru':
          '1. Систематически извлекать данные или другой контент из Приложения или Сайта для создания или компиляции, прямо или косвенно, коллекции, компиляции, базы данных или каталога без письменного разрешения от нас.',
    },
    '3w9mx683': {
      'en':
          '2. Make unauthorized use of the App or Site, including collecting usernames and/or email addresses of users by electronic or other means for the purpose of sending unsolicited email.',
      'cs':
          '2. Neoprávněně používat Aplikaci nebo Stránku, včetně shromažďování uživatelských jmen a/nebo e-mailových adres uživatelů elektronickými nebo jinými prostředky za účelem zasílání nevyžádaných e-mailů.',
      'ru':
          '2. Осуществлять несанкционированное использование Приложения или Сайта, включая сбор имен пользователей и/или адресов электронной почты пользователей с помощью электронных или других средств с целью рассылки нежелательной почты.',
    },
    'tuiglcjy': {
      'en':
          '3. Use the App or Site to advertise or offer to sell goods and services.',
      'cs':
          '3. Používat Aplikaci nebo Stránku k reklamě nebo nabízení prodeje zboží a služeb.',
      'ru':
          '3. Использовать Приложение или Сайт для рекламы или предложения продажи товаров и услуг.',
    },
    '7sy8m9bl': {
      'en':
          '4. Circumvent, disable, or otherwise interfere with security-related features of the App or Site, including features that prevent or restrict the use or copying of any Content or enforce limitations on the use of the App and/or Content.',
      'cs':
          '4. Obcházet, deaktivovat nebo jiným způsobem zasahovat do bezpečnostních funkcí Aplikace nebo Stránky, včetně funkcí, které zabraňují nebo omezují používání nebo kopírování jakéhokoli Obsahu nebo prosazují omezení používání Aplikace a/nebo Obsahu.',
      'ru':
          '4. Обходить, отключать или иным образом вмешиваться в функции, связанные с безопасностью Приложения или Сайта, включая функции, которые предотвращают или ограничивают использование или копирование любого Контента или обеспечивают соблюдение ограничений на использование Приложения и/или Контента.',
    },
    'wv396wu5': {
      'en':
          '5. Engage in unauthorized framing of or linking to the App or Site.',
      'cs':
          '5. Zapojovat se do neoprávněného rámování (framing) nebo odkazování na Aplikaci nebo Stránku.',
      'ru':
          '5. Участвовать в несанкционированном создании фреймов или ссылок на Приложение или Сайт.',
    },
    'jv1js5ig': {
      'en':
          '6. Interfere with, disrupt, or create an undue burden on the App or Site, or the networks or services connected to the App or Site.',
      'cs':
          '6. Zasahovat do Aplikace nebo Stránky, narušovat je nebo vytvářet nepřiměřenou zátěž pro Aplikaci nebo Stránku nebo sítě či služby připojené k Aplikaci nebo Stránce.',
      'ru':
          '6. Вмешиваться, нарушать или создавать чрезмерную нагрузку на Приложение или Сайт, или сети или службы, подключенные к Приложению или Сайту.',
    },
    'v3kkxwyl': {
      'en':
          '7. Copy or adapt the software of the App or Site, including, but not limited to, Flash, PHP, HTML, JavaScript, or other code.',
      'cs':
          '7. Kopírovat nebo upravovat software Aplikace nebo Stránky, včetně, mimo jiné, Flash, PHP, HTML, JavaScriptu nebo jiného kódu.',
      'ru':
          '7. Копировать или адаптировать программное обеспечение Приложения или Сайта, включая, помимо прочего, Flash, PHP, HTML, JavaScript или другой код.',
    },
    '3awvgy20': {
      'en':
          '8. Decode, decompile, disassemble, or reverse engineer any part of the software comprising the App or Site.',
      'cs':
          '8. Dekódovat, dekompilovat, rozebírat nebo provádět zpětné inženýrství jakékoli části softwaru tvořícího Aplikaci nebo Stránku.',
      'ru':
          '8. Декодировать, декомпилировать, дизассемблировать или вскрывать любую часть программного обеспечения, составляющего Приложение или Сайт.',
    },
    '7z35iwkf': {
      'en':
          '9. Use the App or Site in any attempt to compete with us or otherwise use the Content for any commercial purposes.',
      'cs':
          '9. Používat Aplikaci nebo Stránku k jakémukoli pokusu o konkurenci s námi nebo jinak využívat Obsah pro jakékoli komerční účely.',
      'ru':
          '9. Использовать Приложение или Сайт в любой попытке конкурировать с нами или иным образом использовать Контент для любых коммерческих целей.',
    },
    'rnoywbak': {
      'en': '8. Third-Party Websites and Content',
      'cs': '8. Webové stránky a obsah třetích stran',
      'ru': '8. Сторонние веб-сайты и контент',
    },
    '9owilbrx': {
      'en':
          'The App and Site may contain links to other websites (\"Third-Party Websites\"), as well as articles, photographs, text, graphics, images, designs, music, sound, video, information, software, and other content belonging to or originating from third parties (\"Third-Party Content\"). We do not investigate, monitor, or check Third-Party Websites or Third-Party Content for accuracy, completeness, or reliability, and we are not responsible for any Third-Party Websites accessed through the App or Site, or for any Third-Party Content posted on, available through, or installed from the App or Site. Your use of Third-Party Websites and Third-Party Content is at your own risk, and you should review the applicable terms and policies, including privacy policies, of any website to which you navigate from the App or Site.',
      'cs':
          'Aplikace a Stránka mohou obsahovat odkazy na jiné webové stránky („Webové stránky třetích stran“), jakož i články, fotografie, text, grafiku, obrázky, designy, hudbu, zvuk, video, informace, software a další obsah patřící třetím stranám nebo od nich pocházející („Obsah třetích stran“). Webové stránky třetích stran ani Obsah třetích stran nezkoumáme, nemonitorujeme ani nekontrolujeme z hlediska přesnosti, úplnosti nebo spolehlivosti a neneseme odpovědnost za žádné Webové stránky třetích stran přístupné prostřednictvím Aplikace nebo Stránky ani za žádný Obsah třetích stran zveřejněný v Aplikaci, na Stránce nebo přístupný přes ně. Webové stránky třetích stran a Obsah třetích stran používáte na vlastní nebezpečí a měli byste se seznámit s platnými podmínkami a zásadami, včetně zásad ochrany osobních údajů, jakékoli webové stránky, na kterou z Aplikace nebo Stránky přejdete.',
      'ru':
          'Приложение и Сайт могут содержать ссылки на другие веб-сайты («Сторонние веб-сайты»), а также статьи, фотографии, текст, графику, изображения, дизайн, музыку, звук, видео, информацию, программное обеспечение и другой контент, принадлежащий или исходящий от третьих лиц («Сторонний контент»). Мы не исследуем, не отслеживаем и не проверяем Сторонние веб-сайты и Сторонний контент на точность, полноту или надёжность, и мы не несём ответственности за какие-либо Сторонние веб-сайты, доступ к которым осуществляется через Приложение или Сайт, или за любой Сторонний контент, опубликованный в Приложении, на Сайте, или доступный через них. Вы используете Сторонние веб-сайты и Сторонний контент на свой страх и риск, и вам следует ознакомиться с применимыми условиями и политиками, включая политику конфиденциальности, любого веб-сайта, на который вы переходите из Приложения или Сайта.',
    },
    'v8oo52ja': {
      'en': '9. App and Site Management',
      'cs': '9. Správa Aplikace a Stránky',
      'ru': '9. Управление Приложением и Сайтом',
    },
    '7fdxb4qn': {
      'en': 'We reserve the right, but not the obligation:',
      'cs': 'Vyhrazujeme si právo, nikoli však povinnost:',
      'ru': 'Мы оставляем за собой право, но не обязанность:',
    },
    'o5xqqur2': {
      'en': '1. To monitor the App and Site for violations of these Terms.',
      'cs':
          '1. Monitorovat Aplikaci a Stránku z hlediska porušení těchto Podmínek.',
      'ru':
          '1. Отслеживать Приложение и Сайт на предмет нарушений настоящих Условий.',
    },
    '4k8znn2z': {
      'en':
          '2. To take appropriate legal action against anyone who, in our sole discretion, violates the law or these Terms, including, without limitation, reporting such user to law enforcement authorities.',
      'cs':
          '2. Podniknout příslušné právní kroky proti komukoli, kdo podle našeho výhradního uvážení poruší zákon nebo tyto Podmínky, včetně, mimo jiné, nahlášení takového uživatele orgánům činným v trestním řízení.',
      'ru':
          '2. Предпринимать соответствующие юридические действия против любого, кто по нашему единоличному усмотрению нарушает закон или настоящие Условия, включая, помимо прочего, сообщение о таком пользователе правоохранительным органам.',
    },
    '00naq3gz': {
      'en':
          '3. In our sole discretion and without limitation, to refuse, restrict access to, limit the availability of, or disable (to the extent technologically feasible) any of your contributions or any part thereof.',
      'cs':
          '3. Podle našeho výhradního uvážení a bez omezení odmítnout, omezit přístup, omezit dostupnost nebo deaktivovat (v míře, v jaké je to technologicky proveditelné) jakýkoli z vašich příspěvků nebo jakoukoli jejich část.',
      'ru':
          '3. По нашему единоличному усмотрению и без ограничений отказать, ограничить доступ, ограничить доступность или отключить (в той мере, в какой это технологически осуществимо) любой из ваших вкладов или любую их часть.',
    },
    '97s1vuw5': {
      'en':
          '4. In our sole discretion and without limitation, notice, or liability, to remove from the App and Site or otherwise disable all files and content that are excessive in size or in any way burdensome to our systems.',
      'cs':
          '4. Podle našeho výhradního uvážení a bez omezení, oznámení nebo odpovědnosti odstranit z Aplikace a Stránky nebo jinak deaktivovat všechny soubory a obsah, které mají nadměrnou velikost nebo jakýmkoli způsobem zatěžují naše systémy.',
      'ru':
          '4. По нашему единоличному усмотрению и без ограничений, уведомления или ответственности удалить из Приложение и Сайта или иным образом отключить все файлы и контент, которые имеют чрезмерный размер или каким-либо образом обременительны для наших систем.',
    },
    'r89fs9zl': {
      'en':
          '5. Otherwise to manage the App and Site in a manner designed to protect our rights and property and facilitate the proper functioning of the App and Site.',
      'cs':
          '5. Jinak spravovat Aplikaci a Stránku způsobem určeným k ochraně našich práv a majetku a k usnadnění řádného fungování Aplikace a Stránky.',
      'ru':
          '5. Иным образом управлять Приложением и Сайтом способом, предназначенным для защиты наших прав и собственности и облегчения надлежащего функционирования Приложения и Сайта.',
    },
    'fft5l8sc': {
      'en': '10. Privacy Policy',
      'cs': '10. Zásady ochrany osobních údajů',
      'ru': '10. Политика конфиденциальности',
    },
    '4rad3xlx': {
      'en':
          'We care about data privacy and security. Please review our Privacy Policy. By using the App or Site, you agree to be bound by our Privacy Policy, which is incorporated into these Terms by reference.',
      'cs':
          'Dbáme na ochranu osobních údajů a bezpečnost. Přečtěte si prosím naše Zásady ochrany osobních údajů. Používáním Aplikace nebo Stránky souhlasíte s tím, že budete vázáni našimi Zásadami ochrany osobních údajů, které jsou do těchto Podmínek zahrnuty formou odkazu.',
      'ru':
          'Мы заботимся о конфиденциальности данных и безопасности. Пожалуйста, ознакомьтесь с нашей Политикой конфиденциальности. Используя Приложение или Сайт, вы соглашаетесь соблюдать нашу Политику конфиденциальности, которая включена в настоящие Условия посредством ссылки.',
    },
    'ufgjfir9': {
      'en': '11. Term and Termination',
      'cs': '11. Doba trvání a ukončení',
      'ru': '11. Срок действия и прекращение действия',
    },
    'kekih2of': {
      'en':
          'These Terms remain in full force and effect while you use the App or Site. Without limiting any other provision of these Terms, we reserve the right, in our sole discretion and without notice or liability, to deny access to and use of the App and Site (including blocking certain IP addresses) to any person for any reason or no reason, including, without limitation, for breach of any representation, warranty, or covenant contained in these Terms or any applicable law or regulation. We may terminate your use or participation in the App and Site or delete any content or information you have posted at any time, without warning, at our sole discretion.',
      'cs':
          'Tyto Podmínky zůstávají v plné platnosti po celou dobu, kdy používáte Aplikace nebo Stránku. Bez omezení jakýchkoli jiných ustanovení těchto Podmínek si vyhrazujeme právo podle našeho výhradního uvážení a bez oznámení nebo odpovědnosti odepřít přístup k Aplikaci a Stránce a jejich používání (včetně blokování určitých IP adres) jakékoli osobě z jakéhokoli důvodu nebo bez důvodu, včetně, mimo jiné, porušení jakéhokoli prohlášení, záruky nebo závazku obsaženého v těchto Podmínkách nebo v jakémkoli platném zákoně nebo předpisu. Můžeme kdykoli, bez varování, podle našeho výhradního uvážení ukončit vaše používání Aplikace a Stránky nebo vaši účast v nich nebo smazat jakýkoli obsah nebo informace, které jste zveřejnili.',
      'ru':
          'Настоящие Условия остаются в полной силе до тех пор, пока вы используете Приложение или Сайт. Без ограничения каких-либо других положений настоящих Условий, мы оставляем за собой право по нашему единоличному усмотрению и без уведомления или ответственности отказать в доступе и использовании Приложения и Сайта (включая блокировку определенных IP-адресов) любому лицу по любой причине или без причины, включая, помимо прочего, нарушение любого положения или заверения, содержащегося в настоящих Условиях или в любом применимом законе или нормативном акте. Мы можем прекратить ваше использование или участие в Приложении и Сайте или удалить любой контент или информацию, которые вы опубликовали, в любое время, без предупреждения, по нашему единоличному усмотрению.',
    },
    'mq2bah3q': {
      'en':
          'If we terminate or suspend your account for any reason, you are prohibited from registering and creating a new account under your name, a fake or borrowed name, or the name of any third party, even if you may be acting on behalf of the third party. In addition to terminating or suspending your account, we reserve the right to take appropriate legal action, including, without limitation, pursuing civil, criminal, and injunctive redress.',
      'cs':
          'Pokud váš účet z jakéhokoli důvodu zrušíme nebo pozastavíme, máte zakázáno registrovat se a vytvářet nový účet pod svým jménem, fiktivním jménem nebo jménem jakékoli třetí strany, i když byste mohli jednat jménem třetí strany. Kromě zrušení nebo pozastavení vašeho účtu si vyhrazujeme právo podniknout příslušné právní kroky, včetně, mimo jiné, občanskoprávních, trestněprávních a soudních žalob.',
      'ru':
          'Если мы прекратим или приостановим действие вашей учётной записи по какой-либо причине, вам запрещается регистрировать и создавать новую учётную запись под вашим именем, вымышленным именем или именем любой третьей стороны, даже если вы можете действовать от имени третьей стороны. В дополнение к прекращению или приостановлению действия вашей учётной записи, мы оставляем за собой право предпринять соответствующие юридические действия, включая, помимо прочего, гражданские, уголовные и судебные иски.',
    },
    '0il245vn': {
      'en': '12. Disclaimer of Warranties',
      'cs': '12. Vyloučení záruk',
      'ru': '12. Отказ от гарантий',
    },
    'o42xx4gt': {
      'en':
          'The App and Site are provided to you on an \"as is\" and \"as available\" basis. To the fullest extent permitted by law, we disclaim all warranties, express or implied, in connection with the App and Site and your use thereof, including, without limitation, the implied warranties of merchantability, fitness for a particular purpose, and non-infringement. We make no warranties or representations about the accuracy or completeness of the content of the App or Site or the content of any websites linked to the App or Site, and we will assume no liability or responsibility for any:',
      'cs':
          'Aplikace a Stránka jsou vám poskytovány „tak jak jsou“ a „tak jak jsou dostupné“. V maximálním rozsahu povoleném zákonem se zříkáme všech záruk, výslovných i předpokládaných, v souvislosti s Aplikací a Stránkou a vaším používáním, včetně, mimo jiné, předpokládaných záruk prodejnosti, vhodnosti pro určitý účel a neporušování práv. Neposkytujeme žádné záruky ani prohlášení ohledně přesnosti nebo úplnosti obsahu Aplikace nebo Stránky nebo obsahu jakýchkoli webových stránek propojených s Aplikací nebo Stránkou a neponeseme odpovědnost za žádné:',
      'ru':
          'Приложение и Сайт предоставляются вам на условиях «как есть» и «как доступно». В максимальной степени, разрешенной законом, мы отказываемся от всех гарантий, явных или подразумеваемых, в связи с Приложением и Сайтом и вашим использованием, включая, помимо прочего, подразумеваемые гарантии коммерческой ценности, пригодности для определенной цели и отсутствия нарушений. Мы не даем никаких гарантий или заверений относительно точности или полноты контента Приложения или Сайта или контента любых веб-сайтов, связанных с Приложением или Сайтом, и мы не будем нести ответственность за любые:',
    },
    '9bscf6es': {
      'en': '1. Errors, mistakes, or inaccuracies of content and materials.',
      'cs': '1. Chyby nebo nepřesnosti obsahu a materiálů.',
      'ru': '1. Ошибки или неточности контента и материалов.',
    },
    '9qsebxqm': {
      'en':
          '2. Personal injury or property damage, of any nature whatsoever, resulting from your access to and use of the App and Site.',
      'cs':
          '2. Jakoukoli újmu na zdraví nebo škodu na majetku jakékoli povahy způsobenou vaším přístupem k Aplikaci a Stránce a jejich používáním.',
      'ru':
          '2. Любой вред личности или имуществу, любого характера, вызванный вашим доступом к Приложению и Сайту и использованием.',
    },
    'dih1yxek': {
      'en':
          '3. Any unauthorized access to or use of our secure servers and/or any and all personal information and/or financial information stored therein.',
      'cs':
          '3. Jakýkoli neoprávněný přístup k našim zabezpečeným serverům a/nebo k jakýmkoli osobním údajům a/nebo finančním informacím na nich uloženým.',
      'ru':
          '3. Любой несанкционированный доступ или использование наших защищенных серверов и/или любой и всей личной информации и/или финансовой информации, хранящейся на них.',
    },
    'stdd309t': {
      'en':
          '4. Any interruption or cessation of transmission to or from the App or Site.',
      'cs':
          '4. Jakékoli přerušení nebo ukončení přenosu do Aplikace nebo ze Stránky.',
      'ru':
          '4. Любое прерывание или прекращение передачи на Приложение или с Сайта.',
    },
    'd8qg5pox': {
      'en':
          '5. Any bugs, viruses, trojan horses, or the like which may be transmitted to or through the App or Site by any third party.',
      'cs':
          '5. Jakékoli chyby, viry, trojské koně a podobně, které mohou být přeneseny prostřednictvím Aplikace nebo Stránky jakoukoli třetí stranou.',
      'ru':
          '5. Любые ошибки, вирусы, троянские кони или подобные вещи, которые могут быть переданы через Приложение или Сайт любой третьей стороной.',
    },
    'ylqpvrb7': {
      'en':
          '6. Any errors or omissions in any content and materials or for any loss or damage of any kind incurred as a result of the use of any content posted, transmitted, or otherwise made available via the App or Site.',
      'cs':
          '6. Jakékoli chyby nebo opomenutí v jakémkoli obsahu a materiálech nebo za jakékoli ztráty či škody jakéhokoli druhu vzniklé v důsledku použití jakéhokoli obsahu zveřejněného, přeneseného nebo jinak zpřístupněného prostřednictvím Aplikace nebo Stránky.',
      'ru':
          '6. Любые ошибки или упущения в любом контенте и материалах или за любые убытки или ущерб любого рода, понесенные в результате использования любого контента, опубликованного, переданного или иным образом доступного через Приложение или Сайт.',
    },
    'lahsyv0b': {
      'en': '13. Limitation of Liability',
      'cs': '13. Omezení odpovědnosti',
      'ru': '13. Ограничение ответственности',
    },
    'abi4rsqp': {
      'en':
          'In no event will we or our directors, employees, or agents be liable to you or any third party for any direct, indirect, consequential, exemplary, incidental, special, or punitive damages, including lost profit, lost revenue, loss of data, or other damages arising from your use of the App and Site, even if we have been advised of the possibility of such damages. Notwithstanding anything to the contrary contained herein, our liability to you for any cause whatsoever and regardless of the form of the action, will at all times be limited to the amount of 30 USD/EUR or the amount paid, if any, by you to us for services during the six (6) month period prior to any cause of action arising, whichever is greater. Certain state laws do not allow limitations on implied warranties or the exclusion or limitation of certain damages. If these laws apply to you, some or all of the above disclaimers or limitations may not apply to you, and you may have additional rights.',
      'cs':
          'V žádném případě nebudeme my ani naši ředitelé, zaměstnanci nebo agenti odpovědni vám ani žádné třetí straně za jakékoli přímé, nepřímé, následné, exemplární, náhodné, zvláštní nebo sankčně nahrazované škody, včetně ušlého zisku, ztráty příjmů, ztráty dat nebo jiných škod vyplývajících z vašeho používání Aplikace a Stránky, a to i v případě, že jsme byli o možnosti takových škod informováni. Bez ohleden na cokoli v rozporu s tímto dokumentem bude naše odpovědnost vůči vám z jakéhokoli důvodu a bez ohledu na formu žaloby vždy omezena na částku 30 USD/EUR nebo na částku, kterou jste nám zaplatili za služby za posledních šest (6) měsíců před vznikem jakékoli škody, podle toho, která částka je vyšší. Zákony některých států neumožňují omezení předpokládaných záruk nebo vyloučení či omezení určitých škod. Pokud se na vás tyto zákony vztahují, nemusí se na vás některá nebo všechna výše uvedená vyloučení odpovědnosti nebo omezení vztahovat a můžete mít další práva.',
      'ru':
          'Ни при каких обстоятельствах мы или наши директоры, сотрудники или агенты не будем нести ответственность перед вами или любой третьей стороной за любой прямой, косвенный, косвенный, побочный, специальный или карательный ущерб, включая упущенную прибыль, потерю дохода, потерю данных или другие убытки, возникающие из вашего использования Приложения и Сайта, даже если мы были уведомлены о возможности такого ущерба. Несмотря на противоположные положения, содержащиеся в настоящем документе, наша ответственность перед вами по любой причине и независимо от формы иска всегда будет ограничена суммой 30 USD/EUR или суммой, которую вы заплатили нам за услуги за последние шесть (6) месяцев до любого причинения вреда, в зависимости от того, какая сумма больше. Некоторые законы штатов не допускают ограничений подразумеваемых гарантий или исключения или ограничения определенных убытков. Если эти законы применяются к вам, некоторые или все вышеуказанные отказы от ответственности или ограничения могут не применяться к вам, и вы можете иметь дополнительные права.',
    },
    'd1eqh6kv': {
      'en': '14. Indemnification',
      'cs': '14. Odškodnění',
      'ru': '14. Возмещение ущерба',
    },
    'ucpd90w1': {
      'en':
          'You agree to defend, indemnify, and hold us harmless, including our subsidiaries, affiliates, and all of our respective officers, agents, partners, and employees, from and against any loss, damage, liability, claim, or demand, including reasonable attorneys’ fees and expenses, made by any third party due to or arising out of:',
      'cs':
          'Souhlasíte s tím, že nás budete bránit, odškodníte nás a zbavíte nás, včetně našich dceřiných společností, přidružených společností a všech našich příslušných úředníků, agentů, partnerů a zaměstnanců, odpovědnosti za jakékoli ztráty, škody, závazky, nároky или požadavky, včetně přiměřených poplatků za právní zastoupení a nákladů, vznesené jakoukoli třetí stranou v souvislosti s:',
      'ru':
          'Вы соглашаетесь защищать, возмещать ущерб и ограждать нас, включая наших дочерних компаний, аффилированных лиц и всех наших соответствующих должностных лиц, агентов, партнеров и сотрудников, от любых потерь, ущерба, ответственности, претензий или требований, включая разумные гонорары адвокатов и расходы, предъявленные любой третьей стороной в связи с:',
    },
    'gkyqo6ls': {
      'en': '1. Your use of the App and Site.',
      'cs': '1. Vaším používáním Aplikace a Stránky.',
      'ru': '1. Использованием вами Приложения и Сайта.',
    },
    's8cb3bw3': {
      'en': '2. Breach of these Terms.',
      'cs': '2. Porušením těchto Podmínek.',
      'ru': '2. Нарушением настоящих Условий.',
    },
    'pyur25vt': {
      'en':
          '3. Any breach of your representations and warranties set forth in these Terms.',
      'cs':
          '3. Jakýmkoli porušením vašich prohlášení a záruk stanovených v těchto Podmínkách.',
      'ru':
          '3. Любым нарушением ваших заявлений и гарантий, изложенных в настоящих Условиях.',
    },
    '200r5qpg': {
      'en':
          '4. Your violation of the rights of a third party, including but not limited to intellectual property rights.',
      'cs':
          '4. Vaším porušením práv třetí strany, včetně, mimo jiné, práv duševního vlastnictví.',
      'ru':
          '4. Вашим нарушением прав третьей стороны, включая, помимо прочего, права интеллектуальной собственности.',
    },
    'fddj44qk': {
      'en':
          '5. Any overt harmful act toward any other user of the App or Site with whom you connected via the App or Site.',
      'cs':
          '5. Jakýmkoli zjevně škodlivým jednáním vůči jakémukoli jinému uživateli Aplikace nebo Stránky, se kterým jste se spojili prostřednictvím Aplikace nebo Stránky.',
      'ru':
          '5. Любым явно вредоносным действием в отношении любого другого пользователя Приложения или Сайта, с которым вы связались через Приложение или Сайт.',
    },
    'vhva8cjc': {
      'en':
          '6. Any errors or omissions in any content and materials or for any loss or damage of any kind incurred as a result of the use of any content posted, transmitted, or otherwise made available via the App or Site.',
      'cs':
          '6. Jakékoli chyby nebo opomenutí v jakémkoli obsahu a materiálech nebo za jakékoli ztráty či škody jakéhokoli druhu vzniklé v důsledku použití jakéhokoli obsahu zveřejněného, přeneseného nebo jinak zpřístupněného prostřednictvím Aplikace nebo Stránky.',
      'ru':
          '6. Любые ошибки или упущения в любом контенте и материалах или за любые убытки или ущерб любого рода, понесенные в результате использования любого контента, опубликованного, переданного или иным образом доступного через Приложение или Сайт.',
    },
    '6nw0rna8': {
      'en':
          'Notwithstanding the foregoing, we reserve the right, at your expense, to assume the exclusive defense and control of any matter for which you are required to indemnify us, and you agree to cooperate, at your expense, with our defense of such claims. We will use reasonable efforts to notify you of any such claim, action, or proceeding which is subject to this indemnification upon becoming aware of it.',
      'cs':
          'Bez ohledu na výše uvedené si vyhrazujeme právo na vaše náklady převzít výhradní obhajobu a kontrolu nad jakoukoli záležitostí, za kterou jste povinni nás odškodnit, a souhlasíte s tím, že budete spolupracovat s naší obhajobou takových nároků. Vyvineme přiměřené úsilí, abychom vás o jakémkoli takovém nároku, akci nebo řízení, na které se vztahuje toto odškodnění, informovali, jakmile se o něm dozvíme.',
      'ru':
          'Несмотря на вышеизложенное, мы оставляем за собой право за ваш счет взять на себя исключительную защиту и контроль над любым вопросом, по которому вы обязаны возместить нам ущерб, и вы соглашаетесь сотрудничать с нашей защитой таких претензий. Мы приложим разумные усилия, чтобы уведомить вас о любой такой претензии, действии или разбирательстве, на которое распространяется это возмещение, как только узнаем о нем.',
    },
    'vo2zwjoe': {
      'en': '15. Governing Law and Dispute Resolution',
      'cs': '115. Rozhodné právo a řešení sporů',
      'ru': '15. Регулирующее законодательство и разрешение споров',
    },
    'a6a78lcj': {
      'en':
          'These Terms shall be governed by and defined in accordance with the laws of the Czech Republic, without regard to its conflict of law principles. Any dispute arising out of or in connection with these Terms shall be referred to and finally resolved by the courts of the Czech Republic.',
      'cs':
          'Tyto Podmínky se řídí a vykládají v souladu s právními předpisy České republiky, bez ohledu na její kolizní normy. Jakýkoli spor vzniklý z těchto Podmínek nebo v souvislosti s nimi bude řešen soudy České republiky.',
      'ru':
          'Настоящие Условия регулируются и толкуются в соответствии с законодательством Чешской Республики, без учета её коллизионных норм. Любой спор, возникающий из или в связи с настоящими Условиями, будет рассматриваться в судах Чешской Республики.',
    },
    'shmvsowq': {
      'en': '16. Special Terms for Apple App Store Users',
      'cs': '16. Zvláštní podmínky pro uživatele Apple App Store',
      'ru': '16. Специальные условия для пользователей Apple App Store',
    },
    'ehi1omhp': {
      'en':
          'If you downloaded the App from the Apple App Store, the following additional terms apply:',
      'cs':
          'Pokud jste si Aplikaci stáhli z Apple App Store, platí následující doplňující podmínky:',
      'ru':
          'Если вы загрузили Приложение из Apple App Store, применяются следующие дополнительные условия:',
    },
    'lgp9vahp': {
      'en':
          '1. Acknowledgment — You acknowledge that these Terms are concluded between you and the app owner Ievgeniia Kobzeva (Moodpic.app), and not with Apple Inc. (“Apple”). Ievgeniia Kobzeva, not Apple, is solely responsible for the App and the content thereof.',
      'cs':
          '1. Potvrzení – Potvrzujete, že tyto Podmínky jsou uzavřeny mezi vámi a majitelem aplikace Ievgeniia Kobzeva (Moodpic.app), nikoli se společností Apple Inc. („Apple“). Za Aplikaci a její obsah nese výhradní odpovědnost Ievgeniia Kobzeva, nikoli společnost Apple.',
      'ru':
          '1. Подтверждение — Вы подтверждаете, что настоящие Условия заключены между вами и владельцем приложения Ievgeniia Kobzeva (Moodpic.app), а не с Apple Inc. («Apple»). Ievgeniia Kobzeva, а не Apple, несёт единоличную ответственность за Приложение и его содержимое.',
    },
    'ahk76a4f': {
      'en':
          '2. Scope of License — The license granted to you for the App is limited to a non-transferable license to use the App on any Apple-branded products that you own or control and as permitted by the Usage Rules set forth in the Apple Media Services Terms and Conditions. Such App may be accessed and used by other accounts associated with the purchaser via Family Sharing or volume purchasing.',
      'cs':
          '2. Rozsah licence – Licence udělená k používání Aplikace je omezena na nepřenosnou licenci k používání Aplikace na jakýchkoli zařízeních značky Apple, která vlastníte nebo ovládáte, a v souladu s Pravidly používání stanovenými v Podmínkách poskytování služeb Apple Media Services. Taková Aplikace může být přístupná a používaná jinými účty spojenými s kupujícím prostřednictvím Rodinného sdílení nebo podnikových nákupů.',
      'ru':
          '2. Объём лицензии — Лицензия, предоставленная вам для использования Приложения, ограничена непередаваемой лицензией на использование Приложения на любых устройствах с брендом Apple, которыми вы владеете или управляете, и в соответствии с Правилами использования, изложенными в Условиях предоставления услуг Apple Media Services. Такое Приложение может быть доступно и использоваться другими учётными записями, связанными с покупателем через Семейный доступ или корпоративные закупки.',
    },
    'f0hzzffv': {
      'en':
          '3. Maintenance and Support — We are solely responsible for providing any maintenance and support services with respect to the App, as specified in these Terms, or as required under applicable law. You acknowledge that Apple has no obligation whatsoever to furnish any maintenance and support services with respect to the App.',
      'cs':
          '3. Údržba a podpora – Neseme výhradní odpovědnost za poskytování veškerých služeb údržby a podpory ve vztahu k Aplikaci, jak je uvedeno v těchto Podmínkách nebo jak vyžadují platné právní předpisy. Potvrzujete, že společnost Apple nemá žádnou povinnost poskytovat jakékoli služby údržby a podpory ve vztahu k Aplikaci.',
      'ru':
          '3. Техническое обслуживание и поддержка — Мы несём единоличную ответственность за предоставление любых услуг по техническому обслуживанию и поддержке в отношении Приложения, как указано в настоящих Условиях или как требуется применимым законодательством. Вы подтверждаете, что Apple не имеет никаких обязательств по предоставлению каких-либо услуг по техническому обслуживанию и поддержке в отношении Приложения.',
    },
    'xnhyb1sg': {
      'en':
          '4. Warranty — We are solely responsible for any product warranties, whether express or implied by law, to the extent not effectively disclaimed. In the event of any failure of the App to conform to any applicable warranty, you may notify Apple, and Apple will refund the purchase price for the App to you. To the maximum extent permitted by applicable law, Apple will have no other warranty obligation whatsoever with respect to the App, and any other claims, losses, liabilities, damages, costs, or expenses attributable to any failure to conform to any warranty will be our sole responsibility.',
      'cs':
          '4. Záruky – Neseme výhradní odpovědnost za jakékoli záruky na produkt, ať už výslovné nebo předpokládané zákonem, v rozsahu, v jakém nebyly účinně odmítnuty. V případě, že Aplikace nevyhovuje jakékoli platné záruce, můžete informovat společnost Apple a Apple vám vrátí kupní cenu Aplikace. V maximálním rozsahu povoleném platnými právními předpisy nebude mít společnost Apple žádné jiné záruční závazky ve vztahu k Aplikaci a jakékoli jiné nároky, ztráty, závazky, škody, náklady nebo výdaje spojené s nedodržením jakékoli záruky budou naší výhradní odpovědností.',
      'ru':
          '4. Гарантии — Мы несём единоличную ответственность за любые гарантии на продукт, будь то явные или подразумеваемые законом, в той степени, в которой они не были эффективно отклонены. В случае, если Приложение не соответствует какой-либо применимой гарантии, вы можете уведомить Apple, и Apple вернёт вам покупную цену Приложения. В максимальной степени, разрешенной применимым законодательством, Apple не будет иметь никаких других гарантийных обязательств в отношении Приложения, и любые другие претензии, убытки, обязательства, ущерб, расходы или издержки, связанные с любым несоблюдением какой-либо гарантии, будут нашей единоличной ответственностью.',
    },
    '4y1k0jll': {
      'en':
          '5. Product Claims — You and we acknowledge that we, not Apple, are responsible for addressing any claims of you or any third party relating to the App or your possession and/or use of the App, including, but not limited to:',
      'cs':
          '5. Nároky z produktu – Vy i my potvrzujeme, že my, nikoli společnost Apple, neseme odpovědnost za řešení jakýchkoli vašich nároků nebo nároků jakékoli třetí strany týkajících se Aplikace nebo vašeho vlastnictví a/nebo používání Aplikace, včetně, mimo jiné:',
      'ru':
          '5. Претензии по продукту — Вы и мы подтверждаем, что мы, а не Apple, несём ответственность за рассмотрение любых претензий с вашей стороны или любой третьей стороны, касающихся Приложения или вашего владения и/или использования Приложения, включая, но не ограничиваясь:',
    },
    'wflh4l5y': {
      'en': '- Product liability claims.',
      'cs': '- Nároků z odpovědnosti za vady výrobku.',
      'ru': '- Претензиями об ответственности за качество продукции.',
    },
    'nk44odtc': {
      'en':
          '- Any claim that the App fails to conform to any applicable legal or regulatory requirement.',
      'cs':
          '- Jakýchkoli nároků, že Aplikace nevyhovuje jakýmkoli platným zákonným nebo regulačním požadavkům.',
      'ru':
          '- Любыми претензиями о том, что Приложение не соответствует каким-либо применимым юридическим или нормативным требованиям.',
    },
    'l3o1c4l4': {
      'en':
          '- Claims arising under consumer protection, privacy, or similar legislation, including in connection with the App’s use of the HealthKit and HomeKit frameworks.',
      'cs':
          '- Nároků vzniklých na základě právních předpisů o ochraně spotřebitele, ochraně soukromí nebo obdobných právních předpisů, včetně nároků souvisejících s používáním frameworků HealthKit a HomeKit Aplikací.',
      'ru':
          '- Претензиями, возникающими в соответствии с законодательством о защите прав потребителей, конфиденциальности или аналогичным законодательством, включая претензии, связанные с использованием Приложением фреймворков HealthKit и HomeKit.',
    },
    'si8c4r7t': {
      'en':
          '6. Intellectual Property Rights — You and we acknowledge that, in the event of any third-party claim that the App or your possession and use of the App infringes that third party’s intellectual property rights, we, not Apple, will be solely responsible for the investigation, defense, settlement, and discharge of any such intellectual property infringement claim.',
      'cs':
          '6. Práva duševního vlastnictví – Vy i my potvrzujeme, že v případě jakéhokoli nároku třetí strany, že Aplikace nebo vaše vlastnictví a používání Aplikace porušuje práva duševního vlastnictví této třetí strany, budeme my, nikoli společnost Apple, nést výhradní odpovědnost za vyšetřování, obhajobu, urovnání a splnění jakéhokoli takového nároku z porušení práv duševního vlastnictví.',
      'ru':
          '6. Права интеллектуальной собственности — Вы и мы подтверждаем, что в случае любой претензии третьей стороны о том, что Приложение или ваше владение и использование Приложения нарушает права интеллектуальной собственности этой третьей стороны, мы, а не Apple, будем нести единоличную ответственность за расследование, защиту, урегулирование и выполнение любой такой претензии о нарушении прав интеллектуальной собственности.',
    },
    '9ask6c3s': {
      'en': '7. Legal Compliance — You represent and warrant that:',
      'cs': '7. Dodržování právních předpisů – Prohlašujete a zaručujete, že:',
      'ru': '7. Юридическое соответствие — Вы заявляете и гарантируете, что:',
    },
    'ogj86vlt': {
      'en':
          '- You are not located in a country that is subject to a U.S. Government embargo, or that has been designated by the U.S. Government as a “terrorist supporting” country.',
      'cs':
          '- Se nenacházíte v zemi, na kterou se vztahuje embargo vlády USA nebo která byla vládou USA označena za zemi „podporující terorismus“.',
      'ru':
          '- Вы не находитесь в стране, на которую распространяется эмбарго правительства США или которая была обозначена правительством США как страна, «поддерживающая терроризм».',
    },
    'tjpm80zx': {
      'en':
          '- You are not listed on any U.S. Government list of prohibited or restricted parties.',
      'cs':
          '- Nejste uvedeni na žádném seznamu zakázaných nebo omezených stran vlády USA.',
      'ru':
          '- Вы не включены ни в какой список запрещённых или ограниченных сторон правительства США.',
    },
    'fhuf8xnf': {
      'en':
          '8. Developer Name and Address — Any questions, complaints, or claims with respect to the App should be directed to us at: info@moodpic.app',
      'cs':
          '8. Jméno a adresa vývojáře – Veškeré dotazy, stížnosti nebo nároky týkající se Aplikace zasílejte na adresu: info@moodpic.app',
      'ru':
          '8. Имя и адрес разработчика — По всем вопросам, жалобам или претензиям в отношении Приложения, пожалуйста, свяжитесь с нами по адресу: info@moodpic.app',
    },
    'z9z97tol': {
      'en':
          '9. Third Party Terms of Agreement — You must comply with applicable third-party terms of agreement when using the App, e.g., if you have a VoIP application, then you must not be in violation of their wireless data service agreement when using the App.',
      'cs':
          '9. Podmínky dohod třetích stran – Při používání Aplikace musíte dodržovat platné podmínky dohod třetích stran, například pokud máte aplikaci VoIP, nesmíte při používání Aplikace porušovat podmínky vaší dohody o bezdrátovém přenosu dat.',
      'ru':
          '9. Условия соглашения третьих сторон — Вы должны соблюдать применимые условия соглашений третьих сторон при использовании Приложения, например, если у вас есть приложение VoIP, вы не должны нарушать условия вашего соглажения о беспроводной передаче данных при использовании Приложения.',
    },
    'jnrdcq2o': {
      'en':
          '10. Third Party Beneficiary — You and we acknowledge and agree that Apple, and Apple’s subsidiaries, are third-party beneficiaries of these Terms, and that, upon your acceptance of the terms and conditions of these Terms, Apple will have the right (and will be deemed to have accepted the right) to enforce these Terms against you as a third-party beneficiary thereof.',
      'cs':
          '10. Oprávněná třetí strana – Vy i my bereme na vědomí a souhlasíme s tím, že společnost Apple a její dceřiné společnosti jsou oprávněnými třetími stranami těchto Podmínek a že po vašem přijetí těchto Podmínek bude mít společnost Apple právo (a bude se mít za to, že toto právo přijala) vymáhat tyto Podmínky vůči vám jako oprávněná třetí strana.',
      'ru':
          '10. Выгодоприобретатель третьей стороны — Вы и мы признаём и соглашаемся, что Apple и дочерние компании Apple являются сторонними выгодоприобретателями настоящих Условий, и что после вашего принятия условий настоящих Условий Apple будет иметь право (и будет считаться, что она приняла это право) обеспечивать соблюдение настоящих Условий в отношении вас в качестве стороннего выгодоприобретателя.',
    },
    '4u5de0bu': {
      'en': '17. Miscellaneous',
      'cs': '17. Různé',
      'ru': '17. Разное',
    },
    'spqy875i': {
      'en':
          'These Terms and any policies or operating rules posted by us on the App or on the Site constitute the entire agreement and understanding between you and us. Our failure to exercise or enforce any right or provision of these Terms shall not operate as a waiver of such right or provision. These Terms operate to the fullest extent permissible by law. We may assign any or all of our rights and obligations to others at any time. We shall not be responsible or liable for any loss, damage, delay, or failure to act caused by any cause beyond our reasonable control. If any provision or part of a provision of these Terms is determined to be unlawful, void, or unenforceable, that provision or part of the provision is deemed severable from these Terms and does not affect the validity and enforceability of any remaining provisions. There is no joint venture, partnership, employment, or agency relationship created between you and us as a result of these Terms or use of the App or Site. You agree that these Terms will not be construed against us by virtue of having drafted them. You hereby waive any and all defenses you may have based on the electronic form of these Terms and the lack of signing by the parties hereto to execute these Terms.',
      'cs':
          'Tyto Podmínky a jakékoli zásady nebo provozní pravidla zveřejněná námi v Aplikaci nebo na Stránce představují úplnou dohodu a ujednání mezi vámi a námi. To, že nevykonáme nebo nevynutíme přísné dodržování jakéhokoli práva nebo ustanovení těchto Podmínek, neznamená vzdání se takového práva nebo ustanovení. Tyto Podmínky platí v maximálním rozsahu povoleném zákonem. Můžeme kdykoli převést jakákoli nebo všechna naše práva a povinnosti na jakoukoli třetí stranu. Neneseme odpovědnost za žádné ztráty, škody, zpoždění nebo nečinnost způsobené jakoukoli příčinou mimo naši přiměřenou kontrolu. Pokud bude jakékoli ustanovení nebo část ustanovení těchto Podmínek shledáno nezákonným, neplatným nebo nevymahatelným, považuje se toto ustanovení nebo jeho část za oddělitelné od těchto Podmínek a nemá vliv na platnost a vymahatelnost jakýchkoli zbývajících ustanovení. V důsledku používání Aplikace nebo Stránky mezi vámi a námi nevzniká vztah společného podniku, partnerství, zaměstnanecký poměr nebo zastoupení. Souhlasíte s tím, že tyto Podmínky nebudou vykládány v náš neprospěch na základě jejich vypracování. Tímto se vzdáváte veškerých námitek, které by vám mohly vzniknout v souvislosti s elektronickou formou těchto Podmínek a absencí podpisu stran pro plnění těchto Podmínek.',
      'ru':
          'Настоящие Условия и любые политики или операционные правила, опубликованные нами в Приложении или на Сайте, составляют полное соглашение и взаимопонимание между вами и нами. Наша неспособность реализовать или принудить к строгому соблюдению любого права или положения настоящих Условий не означает отказ от такого права или положения. Настоящие Условия действуют в максимально допустимой степени, разрешенной законом. Мы можем передать любые или все наши права и обязанности любому третьему лицу в любое время. Мы не несем ответственности за любые убытки, ущерб, задержки или бездействие, вызванные какой-либо причиной, находящейся вне нашего разумного контроля. Если какое-либо положение или часть положения настоящих Условий будет признано незаконным, недействительным или неисполнимым, это положение или часть положения считается отделимым от настоящих Условий и не влияет на действительность и применимость любых остальных положений. В результате использования Приложения или Сайта между вами и нами не возникают отношения совместного предприятия, партнерства, трудоустройства или агентства. Вы соглашаетесь, что настоящие Условия не будут толковаться против нас на основании их составления. Вы настоящим отказываетесь от любых и всех возражений, которые могут возникнуть у вас в связи с электронной формой настоящих Условий и отсутствием подписи сторон для выполнения настоящих Условий.',
    },
    'v5j9vz1d': {
      'en': '18. Contact Us',
      'cs': '18. Kontaktujte nás',
      'ru': '18. Свяжитесь с нами',
    },
    'qf2pj8r8': {
      'en':
          'If you have questions or comments regarding these Terms, please contact us at: info@moodpic.app',
      'cs':
          'Pokud máte dotazy nebo připomínky k těmto Podmínkám, kontaktujte nás prosím na adrese: info@moodpic.app',
      'ru':
          'Если у вас есть вопросы или комментарии относительно настоящих Условий, пожалуйста, свяжитесь с нами по адресу: info@moodpic.app',
    },
    'ywq2brst': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    'uzeov1ye': {
      'en': 'Privacy Policy',
      'cs': 'Zásady ochrany osobních údajů',
      'ru': 'Политика конфиденциальности',
    },
    '25smi3bs': {
      'en': 'Terms and Conditions',
      'cs': 'Obchodní podmínky',
      'ru': 'Условия использования',
    },
    'npwu5rlv': {
      'en': 'All rights reserved.',
      'cs': 'Všechna práva vyhrazena.',
      'ru': 'Все права защищены.',
    },
    '05ayecbe': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    'iabbcemh': {
      'en': 'Privacy Policy',
      'cs': 'Zásady ochrany osobních údajů',
      'ru': 'Политика конфиденциальности',
    },
    'sicc3m55': {
      'en': 'Terms and Conditions',
      'cs': 'Obchodní podmínky',
      'ru': 'Условия использования',
    },
    'k4arskue': {
      'en': 'All rights reserved.',
      'cs': 'Všechna práva vyhrazena.',
      'ru': 'Все права защищены.',
    },
    'rodhv7g5': {
      'en': 'Home',
      'cs': '',
      'ru': '',
    },
  },
  // Contacts
  {
    '6mnbge4k': {
      'en': 'Menu',
      'cs': 'Menu',
      'ru': 'Меню',
    },
    'kkgp0pg0': {
      'en': 'Quick Moodpic Navigation',
      'cs': 'Rychlá navigace Moodpic',
      'ru': 'Быстрая навигация Moodpic',
    },
    'vny0vfv1': {
      'en': 'Home',
      'cs': 'Domů',
      'ru': 'Главная',
    },
    'rjf0w48q': {
      'en': 'Your creative workflow starts here',
      'cs': 'Začněte svůj tvůrčí proces zde',
      'ru': 'Начало вашего творческого процесса',
    },
    '4ix89kv4': {
      'en': 'Demo Moodboard',
      'cs': 'Ukázkový moodboard',
      'ru': 'Демо-мудборд',
    },
    'ipgubeqk': {
      'en': 'Browse a sample board and workflow',
      'cs': 'Prohlédněte si ukázkový moodboard a postup',
      'ru': 'Посмотрите пример мудборда и рабочего процесса',
    },
    'dtujf7te': {
      'en': 'Data',
      'cs': 'Data',
      'ru': 'Данные',
    },
    '6tm55nzr': {
      'en': 'Get in touch with the Moodpic team',
      'cs': 'Spojte se s týmem Moodpic',
      'ru': 'Свяжитесь с командой Moodpic',
    },
    'a4oxdze1': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    'ujzwfvkr': {
      'en': 'Home',
      'cs': 'Domů',
      'ru': 'Главная',
    },
    '2eywg3d6': {
      'en': 'Demo Moodboard',
      'cs': 'Ukázkový moodboard',
      'ru': 'Демо-мудборд',
    },
    '9qeuzwuc': {
      'en': 'Data',
      'cs': 'Data',
      'ru': 'Данные',
    },
    'zcnky4ep': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    'la5v37we': {
      'en': 'Contact Us',
      'cs': 'Kontaktujte nás',
      'ru': 'Контакты',
    },
    'dcknvu6s': {
      'en':
          'We’d love to hear from you! Whether you have a question about features, pricing, or anything else, our team is ready to answer all your questions.',
      'cs':
          'Rádi vás uslyšíme! Ať už máte dotaz ohledně funkcí, cen nebo čehokoli jiného, náš tým je připraven odpovědět na všechny vaše dotazy.',
      'ru':
          'Мы будем рады вашему сообщению! Если у вас есть вопросы о функциях, ценах или чем-либо еще, наша команда готова ответить на все ваши вопросы.',
    },
    '9bpipnxa': {
      'en': 'Get in Touch',
      'cs': 'Ozvěte se nám',
      'ru': 'Связаться с нами',
    },
    'o0mx3llz': {
      'en': 'E-mail',
      'cs': 'E-mail',
      'ru': 'Электронная почта',
    },
    'etyza1v3': {
      'en':
          'For general inquiries, support, or feedback, please reach out to us at:',
      'cs':
          'Pro obecné dotazy, podporu nebo zpětnou vazbu nás prosím kontaktujte na:',
      'ru':
          'По общим вопросам, поддержке или обратной связи, пожалуйста, пишите нам по адресу:',
    },
    'eova3c2e': {
      'en': 'info@moodpic.app',
      'cs': 'info@moodpic.app',
      'ru': 'info@moodpic.app',
    },
    'lkm3uehq': {
      'en': 'Instagram',
      'cs': 'Instagram',
      'ru': 'Instagram',
    },
    '5qfambbx': {
      'en':
          'Follow us and send a message for the latest updates and inspiration:',
      'cs':
          'Sledujte nás a pošlete nám přímou zprávu pro nejnovější aktualizace a inspiraci:',
      'ru':
          'Подписывайтесь на нас и пишите в директ для получения последних обновлений и вдохновения:',
    },
    'n4yo7ha5': {
      'en': '@evakobz',
      'cs': '@evakobz',
      'ru': '@evakobz',
    },
    'yvvkg0wo': {
      'en': 'Pinterest',
      'cs': 'Pinterest',
      'ru': 'Pinterest',
    },
    'krrq3j6k': {
      'en':
          'Explore our moodboard ideas and find  inspiration for your next shoot:',
      'cs':
          'Objevujte naše nápady a hledejte vizuální inspiraci pro své příští fotografování:',
      'ru':
          'Изучайте наши идеи для мудбордов и ищите  вдохновение для ваших фотосессий:',
    },
    'qkssguvo': {
      'en': 'pinterest.com/moodpic_app',
      'cs': 'pinterest.com/moodpic_app',
      'ru': 'pinterest.com/moodpic_app',
    },
    'wmdaizud': {
      'en': 'About Moodpic',
      'cs': 'O Moodpic',
      'ru': 'О Moodpic',
    },
    'oyxctoaj': {
      'en':
          'Moodpic is a professional tool for photographers and videographers to manage moodboards and galleries. We are committed to providing the best experience for our creative community by simplifying session planning and client collaboration.',
      'cs':
          'Moodpic je profesionální nástroj pro fotografy a videografy pro správu moodboardů a galerií. Naším cílem je poskytovat tvůrčí komunitě ty nejlepší zkušenosti díky zjednodušení plánování focení a spolupráce s klienty.',
      'ru':
          'Moodpic — это профессиональный инструмент для фотографов и видеографов для управления мудбордами и галереями. Мы стремимся обеспечить лучший опыт для нашего творческого сообщества, упрощая планирование съемок и взаимодействие с клиентами.',
    },
    'lofz760k': {
      'en': 'Evgenia Kobzeva',
      'cs': 'Evgenia Kobzeva',
      'ru': 'Евгения Кобзева',
    },
    'hymqdor7': {
      'en': 'Czech Republic',
      'cs': 'Česká republika',
      'ru': 'Чешская Республика',
    },
    'hfhom1a2': {
      'en': 'Key Features',
      'cs': 'Klíčové vlastnosti',
      'ru': 'Ключевые функции',
    },
    'm89kwfmv': {
      'en': 'Professional Moodboards',
      'cs': 'Profesionální moodboardy',
      'ru': 'Профессиональные мудборды',
    },
    'svs6c76f': {
      'en': 'Design visual concepts for photography and videography sessions.',
      'cs': 'Navrhujte vizuální koncepty pro fotografické a video projekty.',
      'ru': 'Создавайте визуальные концепции для фото- и видеосъемок.',
    },
    '09punlvh': {
      'en': 'Customizable Content',
      'cs': 'Přizpůsobitelný obsah',
      'ru': 'Настраиваемый контент',
    },
    'o9saah50': {
      'en': 'Add photos, text, checklists, links, and comments to your boards.',
      'cs':
          'Přidávejte na své nástěnky fotky, text, checklisty, odkazy a komentáře.',
      'ru':
          'Добавляйте фотографии, текст, чеклисты, ссылки и комментарии к вашим доскам.',
    },
    'rx5bhd81': {
      'en': 'Client Collaboration',
      'cs': 'Spolupráce s klienty',
      'ru': 'Работа с клиентами',
    },
    'uojl9ty5': {
      'en': 'Share moodboards with clients for approval and feedback.',
      'cs': 'Sdílejte moodboardy s klienty pro schválení a zpětnou vazbu.',
      'ru':
          'Делитесь мудбордами с клиентами для согласования и получения обратной связи.',
    },
    'qzm8uc3k': {
      'en': 'Session Scheduling',
      'cs': 'Plánování termínů',
      'ru': 'Планирование съемок',
    },
    'fwaf9kbg': {
      'en': 'Assign dates and manage your workflow with dual calendar views.',
      'cs':
          'Přiřazujte data a spravujte svůj pracovní postup pomocí dvou zobrazení kalendáře.',
      'ru':
          'Назначайте даты и управляйте рабочим процессом с помощью двух видов календаря.',
    },
    'xt7pcx45': {
      'en': 'Ready-to-use Galleries',
      'cs': 'Galerie připravené k použití',
      'ru': 'Готовые галереи',
    },
    'q62c3ak6': {
      'en': 'Create personal galleries with tagging and search functionality.',
      'cs': 'Vytvářejte si vlastní galerie s funkcí štítkování a vyhledávání.',
      'ru': 'Создавайте персональные галереи с функцией тегов и поиска.',
    },
    'prpackru': {
      'en': 'Multilingual Support',
      'cs': 'Vícejazyčná podpora',
      'ru': 'Многоязычная поддержка',
    },
    'hn4gp4os': {
      'en': 'Available in English, Russian, Ukrainian, and Czech.',
      'cs': 'K dispozici v angličtině, ruštině, ukrajinštině a češtině.',
      'ru': 'Доступно на английском, русском, украинском и чешском языках.',
    },
    'tluziyxo': {
      'en': 'About Moodpic',
      'cs': 'O Moodpic',
      'ru': 'О Moodpic',
    },
    'b3r5r06v': {
      'en':
          'Moodpic is a professional tool for photographers and videographers to manage moodboards and galleries. We are committed to providing the best experience for our creative community by simplifying session planning and client collaboration.',
      'cs':
          'Moodpic je profesionální nástroj pro fotografy a videografy pro správu moodboardů a galerií. Naším cílem je poskytovat tvůrčí komunitě ty nejlepší zkušenosti díky zjednodušení plánování focení a spolupráce s klienty.',
      'ru':
          'Moodpic — это профессиональный инструмент для фотографов и видеографов для управления мудбордами и галереями. Мы стремимся обеспечить лучший опыт для нашего творческого сообщества, упрощая планирование съемок и взаимодействие с клиентами.',
    },
    'gwakdezk': {
      'en': 'Evgenia Kobzeva',
      'cs': 'Evgenia Kobzeva',
      'ru': 'Евгения Кобзева',
    },
    'g7stq8mi': {
      'en': 'Czech Republic',
      'cs': 'Česká republika',
      'ru': 'Чешская Республика',
    },
    'il11baqi': {
      'en': 'Key Features',
      'cs': 'Klíčové vlastnosti',
      'ru': 'Ключевые функции',
    },
    '750wxojt': {
      'en': 'Professional Moodboards',
      'cs': 'Profesionální moodboardy',
      'ru': 'Профессиональные мудборды',
    },
    'p6qrmakg': {
      'en': 'Design visual concepts for photography and videography sessions.',
      'cs': 'Navrhujte vizuální koncepty pro fotografické a video projekty.',
      'ru': 'Создавайте визуальные концепции для фото- и видеосъемок.',
    },
    '3o0lpbpc': {
      'en': 'Customizable Content',
      'cs': 'Přizpůsobitelný obsah',
      'ru': 'Настраиваемый контент',
    },
    'rl70qqpj': {
      'en': 'Add photos, text, checklists, links, and comments to your boards.',
      'cs':
          'Přidávejte na své nástěnky fotky, text, checklisty, odkazy a komentáře.',
      'ru':
          'Добавляйте фотографии, текст, чеклисты, ссылки и комментарии к вашим доскам.',
    },
    'o36nl0wb': {
      'en': 'Client Collaboration',
      'cs': 'Spolupráce s klienty',
      'ru': 'Работа с клиентами',
    },
    'vzec4b2t': {
      'en': 'Share moodboards with clients for approval and feedback.',
      'cs': 'Sdílejte moodboardy s klienty pro schválení a zpětnou vazbu.',
      'ru':
          'Делитесь мудбордами с клиентами для согласования и получения обратной связи.',
    },
    '1ygdeald': {
      'en': 'Session Scheduling',
      'cs': 'Plánování termínů',
      'ru': 'Планирование съемок',
    },
    'kojxw7jb': {
      'en': 'Assign dates and manage your workflow with dual calendar views.',
      'cs':
          'Přiřazujte data a spravujte svůj pracovní postup pomocí dvou zobrazení kalendáře.',
      'ru':
          'Назначайте даты и управляйте рабочим процессом с помощью двух видов календаря.',
    },
    '12if7e5a': {
      'en': 'Ready-to-use Galleries',
      'cs': 'Galerie připravené k použití',
      'ru': 'Готовые галереи',
    },
    's18pfdom': {
      'en': 'Create personal galleries with tagging and search functionality.',
      'cs': 'Vytvářejte si vlastní galerie s funkcí štítkování a vyhledávání.',
      'ru': 'Создавайте персональные галереи с функцией тегов и поиска.',
    },
    'shv987hq': {
      'en': 'Multilingual Support',
      'cs': 'Vícejazyčná podpora',
      'ru': 'Многоязычная поддержка',
    },
    '6ydv7kvy': {
      'en': 'Available in English, Russian, Ukrainian, and Czech.',
      'cs': 'K dispozici v angličtině, ruštině, ukrajinštině a češtině.',
      'ru': 'Доступно на английском, русском, украинском и чешском языках.',
    },
    '3lrhgooz': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    '42aqlt8n': {
      'en': 'Privacy Policy',
      'cs': 'Zásady ochrany osobních údajů',
      'ru': 'Политика конфиденциальности',
    },
    'zpaoiz2e': {
      'en': 'Terms and Conditions',
      'cs': 'Obchodní podmínky',
      'ru': 'Условия использования',
    },
    'e75pkn6f': {
      'en': 'All rights reserved.',
      'cs': 'Všechna práva vyhrazena.',
      'ru': 'Все права защищены.',
    },
    '1rwv9msx': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    '44dvp1kl': {
      'en': 'Privacy Policy',
      'cs': 'Zásady ochrany osobních údajů',
      'ru': 'Политика конфиденциальности',
    },
    'g0v7g6zh': {
      'en': 'Terms and Conditions',
      'cs': 'Obchodní podmínky',
      'ru': 'Условия использования',
    },
    'lt3j0i2d': {
      'en': 'All rights reserved.',
      'cs': 'Všechna práva vyhrazena.',
      'ru': 'Все права защищены.',
    },
    '0xfpqiul': {
      'en': 'Home',
      'cs': '',
      'ru': '',
    },
  },
  // MDBDEV
  {
    'ev9zaw4n': {
      'en': 'DEVELOPMENT',
      'cs': '',
      'ru': '',
    },
    'dei5gazz': {
      'en': '©',
      'cs': '',
      'ru': '',
    },
    'x2vyhw2u': {
      'en': '2025 ',
      'cs': '',
      'ru': '',
    },
    'gtncrbgm': {
      'en': 'Все права защищены ',
      'cs': '',
      'ru': '',
    },
    'rt3cacih': {
      'en': 'Moodpic',
      'cs': '',
      'ru': '',
    },
    '3btl0zco': {
      'en': '®',
      'cs': '',
      'ru': '',
    },
    'ozdvdlow': {
      'en': 'Политика конфиденциальности',
      'cs': '',
      'ru': '',
    },
    '3z2s833e': {
      'en': 'Условия использования',
      'cs': '',
      'ru': '',
    },
    'f2wtid13': {
      'en': 'Home',
      'cs': '',
      'ru': '',
    },
  },
  // DataRemoval
  {
    'lekteyjj': {
      'en': 'Menu',
      'cs': 'Menu',
      'ru': 'Меню',
    },
    'vhkcfrjl': {
      'en': 'Quick Moodpic Navigation',
      'cs': 'Rychlá navigace Moodpic',
      'ru': 'Быстрая навигация Moodpic',
    },
    'b3g9oivr': {
      'en': 'Home',
      'cs': 'Domů',
      'ru': 'Главная',
    },
    'lowgcadp': {
      'en': 'Your creative workflow starts here',
      'cs': 'Začněte svůj tvůrčí proces zde',
      'ru': 'Начало вашего творческого процесса',
    },
    '58tmygyn': {
      'en': 'Demo Moodboard',
      'cs': 'Ukázkový moodboard',
      'ru': 'Демо-мудборд',
    },
    'cf7gyk4k': {
      'en': 'Browse a sample board and workflow',
      'cs': 'Prohlédněte si ukázkový moodboard a postup',
      'ru': 'Посмотрите пример мудборда и рабочего процесса',
    },
    'zrv4gmgp': {
      'en': 'Contacts',
      'cs': 'Kontakt',
      'ru': 'Контакты',
    },
    '4306llbf': {
      'en': 'Get in touch with the Moodpic team',
      'cs': 'Spojte se s týmem Moodpic',
      'ru': 'Свяжитесь с командой Moodpic',
    },
    'vghk34ja': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    'ik0km5ef': {
      'en': 'Home',
      'cs': 'Domů',
      'ru': 'Главная',
    },
    '10bmji9u': {
      'en': 'Demo Moodboard',
      'cs': 'Ukázkový moodboard',
      'ru': 'Демо-мудборд',
    },
    'ixzida4c': {
      'en': 'Contacts',
      'cs': 'Kontakty',
      'ru': 'Контакты',
    },
    'r5i6riwn': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    'kksos729': {
      'en': 'Data Deletion Policy',
      'cs': 'Zásady mazání dat',
      'ru': 'Политика удаления данных',
    },
    '0pf9n3lb': {
      'en':
          'At Moodpic, we value your privacy and believe you should have full control over your data. If you decide to stop using our platform, we make it easy for you to remove your information from our systems. Below you will find detailed instructions on how to initiate a deletion request and what happens to your data afterward.',
      'cs':
          'V Moodpic si vážíme vašeho soukromí a věříme, že byste měli mít plnou kontrolu nad svými údaji. Pokud se rozhodnete přestat používat naši platformu, usnadnili jsme vám odstranění vašich informací z našich systémů. Níže naleznete podrobné pokyny, jak zahájit žádost o smazání a co se s vašimi údaji děje poté.',
      'ru':
          'В Moodpic мы ценим вашу конфиденциальность и считаем, что вы должны иметь полный контроль над своими данными. Если вы решили прекратить использование нашей платформы, мы упростили для вас процесс удаления информации из наших систем. Ниже вы найдете подробные инструкции о том, как инициировать запрос на удаление и что происходит с вашими данными после этого.',
    },
    'dlbikepa': {
      'en':
          'If you want to delete your Moodpic account and all associated data, you can choose one of these two official options:',
      'cs':
          'Pokud chcete smazat svůj účet Moodpic a všechna související data, můžete si vybrat jednu z těchto dvou oficiálních možností:',
      'ru':
          'Если вы хотите удалить свой аккаунт Moodpic и все связанные с ним данные, вы можете воспользоваться одним из двух официальных способов:',
    },
    '1r7ce543': {
      'en': '1) From the mobile app (Recommended Method)',
      'cs': '1) V mobilní aplikaci (doporučená metoda)',
      'ru': '1) Через мобильное приложение (рекомендуемый способ)',
    },
    'lmg709fd': {
      'en':
          'This is the fastest and most secure way to delete your account, as it uses your existing authentication to verify the request immediately.',
      'cs':
          'Toto je nejrychlejší a nejbezpečnější způsob smazání účtu, protože využívá vaši stávající autentizaci k okamžitému ověření požadavku.',
      'ru':
          'Это самый быстрый и безопасный способ удаления аккаунта, так как он использует вашу существующую авторизацию для немедленной проверки запроса.',
    },
    '9wii6dgi': {
      'en': '- Step 1: Open the Moodpic app on your device.',
      'cs': '- Krok 1: Otevřete aplikaci Moodpic ve svém zařízení.',
      'ru': '- Шаг 1: Откройте приложение Moodpic на вашем устройстве.',
    },
    'h63t9l91': {
      'en': '- Step 2: Navigate to My Profile (bottom right icon).',
      'cs': '- Krok 2: Přejděte na Můj profil (ikona vpravo dole).',
      'ru':
          '- Шаг 2: Перейдите в раздел Мой профиль (иконка в правом нижнем углу).',
    },
    '4eie3fsm': {
      'en': '- Step 3: Tap on Edit Profile or the settings gear icon.',
      'cs':
          '- Krok 3: Klepněte na Upravit profil nebo ikonu ozubeného kola nastavení.',
      'ru':
          '- Шаг 3: Нажмите на Редактировать профиль или иконку шестеренки настроек.',
    },
    'za56qkfq': {
      'en': '- Step 4: Scroll to the bottom and select Delete Account.',
      'cs': '- Krok 4: Přejděte dolů a vyberte Smazat účet.',
      'ru': '- Шаг 4: Прокрутите вниз и выберите Удалить аккаунт.',
    },
    'y774bc46': {
      'en':
          '- Step 5: Follow the on-screen instructions and confirmation prompts to verify your intent.',
      'cs':
          '- Krok 5: Postupujte podle pokynů na obrazovce a potvrďte svůj záměr.',
      'ru':
          '- Шаг 5: Следуйте инструкциям на экране и подтвердите свое намерение.',
    },
    'a733ix6s': {
      'en':
          'Once confirmed, you will be automatically logged out and we will begin the permanent deletion process for all your stored assets and metadata.',
      'cs':
          'Po potvrzení budete automaticky odhlášeni a my zahájíme proces trvalého smazání všech vašich uložených aktiv a metadat.',
      'ru':
          'После подтверждения вы будете автоматически выведены из системы, и мы начнем процесс окончательного удаления всех ваших сохраненных ресурсов и метаданных.',
    },
    'xl2qtrja': {
      'en': '2) By email request',
      'cs': '2) Žádostí e-mailem',
      'ru': '2) По официальному запросу через Email',
    },
    '0w8ge5c5': {
      'en':
          'If you no longer have access to the mobile app or prefer manual processing, you can contact our support team.',
      'cs':
          'Pokud již nemáte přístup k mobilní aplikaci nebo dáváte přednost ručnímu zpracování, můžete kontaktovat náš tým podpory.',
      'ru':
          'Если у вас больше нет доступа к мобильному приложению или вы предпочитаете ручную обработку, вы можете связаться с нашей службой поддержки.',
    },
    'uvbsj32a': {
      'en':
          '- Send an email to info@moodpic.app with the subject line: \"Delete my Moodpic account\".',
      'cs':
          '- Pošlete e-mail na adresu info@moodpic.app s předmětem: „Smazat můj účet Moodpic“.',
      'ru':
          '- Отправьте письмо на адрес info@moodpic.app с темой: \"Удалить мой аккаунт Moodpic\".',
    },
    'wq284996': {
      'en':
          '- In the body of the message, please include the email address associated with your Moodpic account.',
      'cs':
          '- Do těla zprávy uveďte e-mailovou adresu spojenou s vaším účtem Moodpic.',
      'ru':
          '- В тексте письма укажите адрес электронной почты, привязанный к вашему аккаунту Moodpic.',
    },
    '8fbeskup': {
      'en':
          '- Security Verification: For your protection, we may ask you to provide a short confirmation or perform a specific action (such as replying to a verification code sent to your registered email) to ensure the request is legitimate and prevent unauthorized account hijacking.',
      'cs':
          '- Bezpečnostní ověření: Pro vaši ochranu vás můžeme požádat o krátké potvrzení nebo provedení konkrétní akce (například odpověď na ověřovací kód zaslaný na váš registrovaný e-mail), abychom zajistili, že žádost je legitimní.',
      'ru':
          '- Проверка безопасности: Для вашей защиты мы можем попросить вас предоставить краткое подтверждение или выполнить определенное действие (например, ответить на код подтверждения, отправленный на ваш зарегистрированный email), чтобы убедиться, что запрос является законным.',
    },
    'qcdq0j1y': {
      'en': 'What data will be permanently deleted',
      'cs': 'Jaká data budou trvale smazána',
      'ru': 'Какие данные будут удалены безвозвратно',
    },
    'mb15l12i': {
      'en':
          'When your account is deleted, the following information is removed from our production servers:',
      'cs':
          'Při smazání účtu jsou z našich produkčních serverů odstraněny následující informace:',
      'ru':
          'При удалении аккаунта следующая информация удаляется с наших рабочих серверов:',
    },
    'jfbvcx2o': {
      'en':
          '- Profile Information: Your full name, display name, biography, and registered email address.',
      'cs':
          '- Informace o profilu: Vaše celé jméno, zobrazované jméno, biografie a registrovaná e-mailová adresa.',
      'ru':
          '- Информация профиля: Ваше полное имя, отображаемое имя, биография и зарегистрированный адрес электронной почты.',
    },
    'y59mxdmn': {
      'en':
          '- User-Created Content: All uploaded photos, videos, galleries, moodboards, and associated captions, tags, and layout settings.',
      'cs':
          '- Obsah vytvořený uživatelem: Všechny nahrané fotografie, videa, galerie, moodboardy a související popisky, štítky a nastavení rozvržení.',
      'ru':
          '- Контент пользователя: Все загруженные фотографии, видео, галереи, мудборды, а также связанные с ними подписи, теги и настройки макета.',
    },
    'h7fq3c2m': {
      'en':
          '- Metadata: Your saved preferences, interface settings, favorites, and search history tied to your unique user ID.',
      'cs':
          '- Metadata: Vaše uložené předvolby, nastavení rozhraní, oblíbené položky a historie vyhledávání spojená s vaším jedinečným ID uživatele.',
      'ru':
          '- Метаданные: Ваши сохраненные настройки интерфейса, избранное и история поиска, привязанные к вашему уникальному ID пользователя.',
    },
    'wra3x51i': {
      'en':
          '- Profile Media: Your current and previous profile pictures or avatars stored on Moodpic servers.',
      'cs':
          '- Profilová média: Vaše aktuální i předchozí profilové obrázky nebo avatary uložené na serverech Moodpic.',
      'ru':
          '- Медиа профиля: Ваши текущие и предыдущие фотографии профиля или аватары, хранящиеся на серверах Moodpic.',
    },
    'n3nyzqrp': {
      'en': 'What data will be retained (and why)',
      'cs': 'Jaká data budou uchována (a proč)',
      'ru': 'Какие данные будут сохранены (и почему)',
    },
    'eeyvn2mi': {
      'en':
          'In certain limited circumstances, we are required by law or for operational security to retain specific records:',
      'cs':
          'V určitých omezených případech jsme ze zákona nebo z důvodu provozní bezpečnosti povinni uchovávat konkrétní záznamy:',
      'ru':
          'В определенных ограниченных обстоятельствах требования закона или операционной безопасности обязывают нас сохранять определенные записи:',
    },
    'wdek7abs': {
      'en':
          '- Purchase & Billing Records: If you have subscribed to a Moodpic plan, we must retain transaction IDs, billing history, and payment records for legal, tax, and accounting purposes. These are kept for a period of up to 24 months in accordance with financial regulations.',
      'cs':
          '- Záznamy o nákupech a fakturaci: Pokud jste si předplatili tarif Moodpic, musíme uchovávat ID transakcí, historii fakturace a záznamy o platbách pro právní, daňové a účetní účely. Ty jsou uchovávány po dobu až 24 měsíců v souladu s finančními předpisy.',
      'ru':
          '- Записи о покупках и транзакциях: Если вы подписывались на платные услуги Moodpic, мы обязаны сохранять идентификаторы транзакций, историю платежей и финансовые отчеты для налоговых и бухгалтерских целей. Они хранятся в течение срока до 24 месяцев в соответствии с финансовым законодательством.',
    },
    'rg8c6p3b': {
      'en':
          '- Anonymized Analytics: We may keep aggregated, high-level usage data (e.g., \"how many users clicked a button\") that cannot be linked back to you personally. This helps us improve the app for everyone.',
      'cs':
          '- Anonymizovaná analytika: Můžeme uchovávat agregovaná data o používání na vysoké úrovni (např. „kolik uživatelů kliklo na tlačítko“), která nelze spojit přímo s vámi. To nám pomáhá zlepšovat aplikaci pro všechny.',
      'ru':
          '- Анонимизированная аналитика: Мы можем сохранять агрегированные данные об использовании (например, «сколько пользователей нажали кнопку»), которые не могут быть связаны с вами лично. Это помогает нам улучшать приложение для всех.',
    },
    'reesxsz0': {
      'en':
          '- Legal Compliance: Any information we are legally compelled to maintain to comply with active investigations, financial audits, or other statutory requirements.',
      'cs':
          '- Právní soulad: Jakékoli informace, které jsme ze zákona povinni uchovávat, abychom vyhověli aktivním vyšetřováním, finančním auditům nebo jiným zákonným požadavkům.',
      'ru':
          '- Соблюдение законодательства: Любая информация, которую мы обязаны хранить по закону для соблюдения требований проверок, аудитов или иных установленных законом правил.',
    },
    'cy6yheku': {
      'en': 'Processing and retention',
      'cs': 'Zpracování a uchovávání dat',
      'ru': 'Сроки обработки и хранения',
    },
    'gc8fkrtq': {
      'en':
          '- Confirmation: We will acknowledge receipt of manual email deletion requests within 3 business days.',
      'cs':
          '- Potvrzení: Přijetí ruční žádosti o smazání e-mailem potvrdíme do 3 pracovních dnů.',
      'ru':
          '- Подтверждение: Мы подтвердим получение ручного запроса на удаление по электронной почте в течение 3 рабочих дней.',
    },
    'mk7m04gt': {
      'en':
          '- Finality: The deletion of your active account and primary data is completed within 30 days of confirmation.',
      'cs':
          '- Dokončení: Smazání vašeho aktivního účtu a primárních dat je dokončeno do 30 dnů od potvrzení.',
      'ru':
          '- Окончательное удаление: Удаление вашего активного аккаунта и основных данных завершается в течение 30 дней после подтверждения запроса.',
    },
    '40w5239b': {
      'en': 'Partial deletions',
      'cs': 'Částečné smazání',
      'ru': 'Частичное удаление',
    },
    'rk278bwt': {
      'en':
          'If you do not wish to delete your entire account but want to remove specific items:',
      'cs':
          'Pokud si nepřejete smazat celý účet, ale chcete odstranit konkrétní položky:',
      'ru':
          'Если вы не хотите удалять весь аккаунт, но хотите удалить определенные элементы:',
    },
    '1rx3rb0y': {
      'en':
          '- Inside the app: Open a specific moodboard or gallery, tap settings/options, and select \"Delete\".',
      'cs':
          '- V aplikaci: Otevřete konkrétní moodboard nebo galerii, klepněte na nastavení/možnosti a vyberte „Smazat“.',
      'ru':
          '- В приложении: Откройте конкретный мудборд или галерею, нажмите настройки/опции и выберите «Удалить».',
    },
    'w05mfs5x': {
      'en':
          '- Contact us: You can email info@moodpic.app with the subject \"Delete my media\" to request the removal of specific content without closing your account.',
      'cs':
          '- Kontaktujte nás: Můžete poslat e-mail na info@moodpic.app s předmětem „Smazat moje média“ a požádat o odstranění konkrétního obsahu bez uzavření účtu.',
      'ru':
          '- Свяжитесь с нами: Вы можете написать на info@moodpic.app с темой «Удалить мои медиа», чтобы запросить удаление конкретного контента без закрытия аккаунта.',
    },
    'lz1t5fir': {
      'en': 'Final Warnings & Verification',
      'cs': 'Závěrečná varování a ověření',
      'ru': 'Важные предупреждения',
    },
    'qa7ze9y9': {
      'en':
          '- Irreversibility: Please note that once the 30-day processing window is complete, your data cannot be recovered. Any moodboards or galleries you have shared will no longer be accessible via their previous links.',
      'cs':
          '- Nevratnost: Vezměte prosím na vědomí, že po dokončení 30denní lhůty pro zpracování vaše data nelze obnovit. Jakékoli moodboardy nebo galerie, které jste sdíleli, již nebudou přístupné prostřednictvím svých předchozích odkazů.',
      'ru':
          '- Необратимость: Обратите внимание, что по истечении 30-дневного периода обработки ваши данные не могут быть восстановлены. Любые мудборды или галереи, которыми вы делились, больше не будут доступны по прежним ссылкам.',
    },
    '50w88xyt': {
      'en':
          '- Verification: After the process is complete, we will send a final confirmation email to your address on file (if provided) to notify you that the deletion has been successfully executed.',
      'cs':
          '- Ověření: Po dokončení procesu zašleme závěrečný potvrzovací e-mail na vaši adresu (pokud byla uvedena), abychom vás informovali, že smazání bylo úspěšně provedeno.',
      'ru':
          '- Подтверждение: После завершения процесса мы отправим финальное подтверждение на ваш адрес электронной почты (если он был указан), чтобы уведомить вас об успешном удалении данных.',
    },
    'l0zthiua': {
      'en':
          'For any additional questions regarding your data or our privacy practices, please contact us at info@moodpic.app',
      'cs':
          'V případě jakýchkoli dalších dotazů týkajících se vašich údajů nebo našich postupů ochrany osobních údajů nás prosím kontaktujte na info@moodpic.app',
      'ru':
          'По любым дополнительным вопросам, касающимся ваших данных или нашей политики конфиденциальности, пожалуйста, свяжитесь с нами по адресу info@moodpic.app',
    },
    'h5whsz64': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    '36cs2cog': {
      'en': 'Privacy Policy',
      'cs': 'Zásady ochrany osobních údajů',
      'ru': 'Политика конфиденциальности',
    },
    'fjsg3at0': {
      'en': 'Terms and Conditions',
      'cs': 'Obchodní podmínky',
      'ru': 'Условия использования',
    },
    'ix4fwnw4': {
      'en': 'All rights reserved.',
      'cs': 'Všechna práva vyhrazena.',
      'ru': 'Все права защищены.',
    },
    'jgpehcbq': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    'xph97ku7': {
      'en': 'Privacy Policy',
      'cs': 'Zásady ochrany osobních údajů',
      'ru': 'Политика конфиденциальности',
    },
    'z7ydxucg': {
      'en': 'Terms and Conditions',
      'cs': 'Obchodní podmínky',
      'ru': 'Условия использования',
    },
    'fo9oujmi': {
      'en': 'All rights reserved.',
      'cs': 'Všechna práva vyhrazena.',
      'ru': 'Все права защищены.',
    },
    '29smuf5z': {
      'en': 'Home',
      'cs': '',
      'ru': '',
    },
  },
  // PolicyDub
  {
    'i0vpqj36': {
      'en': 'Page Title',
      'cs': '',
      'ru': '',
    },
    '3zilx8qw': {
      'en': 'Home',
      'cs': '',
      'ru': '',
    },
  },
  // GoldenPage
  {
    'rs378wm1': {
      'en': 'Menu',
      'cs': 'Menu',
      'ru': 'Меню',
    },
    'bn9fbnwt': {
      'en': 'Quick navigation',
      'cs': 'Rychlá navigace',
      'ru': 'Быстрая навигация',
    },
    'pd766hkw': {
      'en': 'Hello World',
      'cs': '',
      'ru': '',
    },
    'puo7jdrh': {
      'en': 'Hello World',
      'cs': '',
      'ru': '',
    },
    'q911y2su': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    'w3gj1vqm': {
      'en': 'Features',
      'cs': 'Možnosti',
      'ru': 'Особенности',
    },
    '7t4eqeae': {
      'en': 'Demo Moodboard',
      'cs': 'Ukázkový moodboard',
      'ru': 'Демо-мудборд',
    },
    '6nzw37n3': {
      'en': 'Contacts',
      'cs': 'Kontakty',
      'ru': 'Контакты',
    },
    '58npc3if': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    'asq323u5': {
      'en': 'Visual planner for Photo & Video Pros',
      'cs': 'Vizuální plánovač pro foto a video profíky',
      'ru': 'Визуальный планер для фото и видео профи',
    },
    'ab0ltokm': {
      'en': 'Construct your ',
      'cs': 'Sestavte svou ',
      'ru': 'Конструируйте свое ',
    },
    'dwt9gkot': {
      'en': 'vision. ',
      'cs': 'vizi.',
      'ru': 'видение. ',
    },
    'ydzdjqtf': {
      'en': 'Don’t just send a list.',
      'cs': 'Nejen seznam fotek.',
      'ru': 'А не просто список фото.',
    },
    'kxk6mf40': {
      'en': 'Construct your ',
      'cs': 'Sestavte svou ',
      'ru': 'Конструируйте свое ',
    },
    'iht650uh': {
      'en': 'vision. ',
      'cs': 'vizi.',
      'ru': 'видение. ',
    },
    'w6jgic5i': {
      'en': 'Don’t just send a list.',
      'cs': 'Nejen seznam fotek.',
      'ru': 'А не просто список фото.',
    },
    'pvglwltk': {
      'en':
          'Move beyond flat attachments. Our planner helps you organize a visual journey that secures client trust. No more \"expectation vs. reality\" disasters - just a story well-planned.',
      'cs':
          'Překonejte hranice plochých příloh. Náš plánovač vám pomůže uspořádat vizuální cestu, která vzbuzuje důvěru. Už žádné katastrofy „očekávání vs. realita“ – jen skvěle naplánovaný příběh.',
      'ru':
          'Выходите за рамки плоских вложений. Наш планер помогает собрать визуальное путешествие, которое внушает доверие. Никакого «ожидания против реальности» - только четко спланированная история.',
    },
    'mwonfy6q': {
      'en': 'Download on the',
      'cs': 'Stáhnout na',
      'ru': 'Скачать на',
    },
    'fcgjkf9j': {
      'en': 'App Store',
      'cs': 'App Store',
      'ru': 'App Store',
    },
    'qyye9d1b': {
      'en': 'GET IT ON',
      'cs': 'Nyní na',
      'ru': 'Доступно в',
    },
    'dpcdo9j8': {
      'en': 'Google Play',
      'cs': 'Google Play',
      'ru': 'Google Play',
    },
    'to8ylwee': {
      'en': 'See Demo',
      'cs': 'Ukázka moodboardu',
      'ru': 'Пример мудборда',
    },
    'm2fljrqr': {
      'en': '50+ photo & video pros trust us',
      'cs': '50+ foto & video profíků',
      'ru': '50+ фото и видео профи с нами',
    },
    'mn8axd2l': {
      'en': 'Everything you need to plan the perfect shoot',
      'cs': 'Vše pro plánování vašeho dokonalého focení',
      'ru': 'Всё необходимое для планирования идеальной съёмки',
    },
    'pzxrk8eh': {
      'en':
          'From initial inspiration to final approval, Moodpic streamlines your creative workflow.',
      'cs':
          'Od první inspirace až po finální schválení – Moodpic zjednodušuje váš tvůrčí proces.',
      'ru':
          'От первого вдохновения до финального согласования — Moodpic оптимизирует ваш творческий процесс.',
    },
    '3jnw80lh': {
      'en': 'Powerfull Moodboards',
      'cs': 'Výkonné Moodboardy',
      'ru': 'Мощные мудборды',
    },
    'uoujc9q6': {
      'en':
          'Create detailed moodboards with up to 10 sections. Add photos, checklists, links, and comments to visualize your story.',
      'cs':
          'Vytvářejte detailní moodboardy s až 10 sekcemi. Přidávejte fotky, checklisty, odkazy a komentáře pro dokonalou vizualizaci vašeho příběhu.',
      'ru':
          'Создавайте детальные мудборды, используя до 10 разделов. Добавляйте фото, чек-листы, ссылки и комментарии, чтобы полностью визуализировать вашу историю.',
    },
    'x2u7khpd': {
      'en': 'Client Collaboration',
      'cs': 'Spolupráce s klienty',
      'ru': 'Работа с клиентами',
    },
    't9sn2ixj': {
      'en':
          'Share moodboards directly with clients for approval. Attach your policies and conditions to ensure smooth cooperation.',
      'cs':
          'Sdílejte moodboardy přímo s klienty pro získání schválení. Přiložte své podmínky a pravidla spolupráce, abyste zajistili hladký průběh celého procesu.',
      'ru':
          'Делитесь мудбордами напрямую с клиентами для получения согласования. Прикрепляйте свои правила и условия работы, чтобы обеспечить четкое и гладкое сотрудничество.',
    },
    'da5fjj6k': {
      'en': 'Session Scheduling',
      'cs': 'Plánování focení',
      'ru': 'Расписание съемок',
    },
    'hockfdkv': {
      'en':
          'Assign dates to your moodboards. Toggle between a traditional calendar view and a monthly session list to stay organized.',
      'cs':
          'Přiraďte ke svým moodboardům konkrétní termíny. Přepínejte mezi klasickým zobrazením kalendáře a měsíčním seznamem focení, abyste měli ve všem dokonalý pořádek.',
      'ru':
          'Назначайте даты вашим мудбордам. Переключайтесь между классическим календарем и списком съемок на месяц, чтобы всегда оставаться в курсе дел.',
    },
    'rf2noot2': {
      'en': 'Multi-language Support',
      'cs': 'Vícejazyčnost',
      'ru': 'Мультиязычность',
    },
    '9yr0rh2y': {
      'en':
          'Fully localized for English, Russian, Czech, and Ukrainian speakers to support a diverse clientele.',
      'cs':
          'Plná lokalizace do angličtiny, ruštiny, češtiny a ukrajinštiny pro bezproblémovou komunikaci s různorodou klientelou.',
      'ru':
          'Интерфейс полностью локализован на английский, русский, чешский и украинский языки для удобства работы с самыми разными клиентами.',
    },
    'bwiw8wa2': {
      'en': 'Personal Gallery',
      'cs': 'Vlastní galerie',
      'ru': 'Личная галерея',
    },
    'bazxgzft': {
      'en':
          'Build your own photo collections. Tag photos for easy retrieval and search by name or content tags.',
      'cs':
          'Vytvářejte si vlastní sbírky fotografií. Označujte fotky štítky pro snadné vyhledávání podle názvu nebo obsahu.',
      'ru':
          'Создавайте собственные коллекции фото. Добавляйте теги для быстрого поиска по названию или содержимому.',
    },
    'rz33h866': {
      'en': 'Clone & Reuse',
      'cs': 'Klonování',
      'ru': 'Дублирование',
    },
    '1jvoejyh': {
      'en':
          'Clone existing moodboards for quick preparation of future sessions. Never start from scratch again.',
      'cs':
          'Klonujte stávající moodboardy pro rychlou přípravu budoucích focení. Už nikdy nezačínejte úplně od nuly.',
      'ru':
          'Клонируйте готовые мудборды для быстрой подготовки к новым съёмкам. Больше не нужно начинать всё с чистого листа.',
    },
    'j7vbob9z': {
      'en': 'Visual Organization',
      'cs': 'Vizuální uspořádání',
      'ru': 'Визуальный порядок',
    },
    'z4ub7s68': {
      'en': 'Flexible moodboards for Personal & Brand projects',
      'cs': 'Moodboardy pro Osobní i Brandové projekty',
      'ru': 'Мудборды для Личных и Бренд-проектов',
    },
    'thqexaet': {
      'en':
          'Move beyond flat attachments. Our planner helps you organize a visual journey that secures client trust. No more \"expectation vs. reality\" disasters - just a story well-planned. ',
      'cs':
          'Překonejte hranice plochých příloh. Náš plánovač vám pomůže uspořádat vizuální cestu, která vzbuzuje důvěru. Už žádné katastrofy „očekávání vs. realita“ - jen skvěle naplánovaný příběh.',
      'ru':
          'Выходите за рамки плоских вложений. Наш планер помогает собрать визуальное путешествие, которое внушает доверие. Никакого «ожидания против реальности» -  только четко спланированная история.',
    },
    'tpyr1102': {
      'en': 'Photos, Links, Text, Comments',
      'cs': 'Fotky, Odkazy, Text, Komentáře',
      'ru': 'Фото, Ссылки, Текст, Комментарии',
    },
    'x9ok3spn': {
      'en': 'Categorize as Personal or Brand type',
      'cs': 'Označte jako osobní nebo brandový projekt',
      'ru': 'Указывайте тип проекта: Личный или Бренд',
    },
    'fqqbyebk': {
      'en': 'Search galleries by name and tags',
      'cs': 'Hledání podle názvu a štítků',
      'ru': 'Поиск по названию и тегам',
    },
    'oc61bby8': {
      'en': 'Visual Organization',
      'cs': 'Vizuální uspořádání',
      'ru': 'Визуальный порядок',
    },
    '2yucpcna': {
      'en': 'Flexible moodboards for Personal & Brand projects',
      'cs': 'Moodboardy pro Osobní i Brandové projekty',
      'ru': 'Мудборды для Личных и Бренд-проектов',
    },
    '6vy0ppb1': {
      'en':
          'Move beyond flat attachments. Our planner helps you organize a visual journey that secures client trust. No more \"expectation vs. reality\" disasters - just a story well-planned. ',
      'cs':
          'Překonejte hranice plochých příloh. Náš plánovač vám pomůže uspořádat vizuální cestu, která vzbuzuje důvěru. Už žádné katastrofy „očekávání vs. realita“ - jen skvěle naplánovaný příběh.',
      'ru':
          'Выходите за рамки плоских вложений. Наш планер помогает собрать визуальное путешествие, которое внушает доверие. Никакого «ожидания против реальности» -  только четко спланированная история.',
    },
    'gbww7fsh': {
      'en': 'Photos, Links, Text, Comments',
      'cs': 'Fotky, Odkazy, Text, Komentáře',
      'ru': 'Фото, Ссылки, Текст, Комментарии',
    },
    'tn03pfp0': {
      'en': 'Categorize as Personal or Brand type',
      'cs': 'Označte jako osobní nebo brandový projekt',
      'ru': 'Указывайте тип проекта: Личный или Бренд',
    },
    'ksw7jpjx': {
      'en': 'Search galleries by name and tags',
      'cs': 'Hledání podle názvu a štítků',
      'ru': 'Поиск по названию и тегам',
    },
    'm3cnv0ek': {
      'en': 'Planning',
      'cs': 'Plánování',
      'ru': 'Планирование',
    },
    'rrltjl1k': {
      'en': 'Never miss a session',
      'cs': 'Mějte termíny pod kontrolou',
      'ru': 'Ни одна съёмка не будет забыта',
    },
    'btpmnwhw': {
      'en':
          'Keep track of all your upcoming sessions. Assign dates to moodboards and view your schedule in a traditional calendar or a monthly list view.',
      'cs':
          'Mějte přehled o všech nadcházejících produkcích. Přiřazujte k moodboardům data a prohlížejte si svůj rozvrh v klasickém kalendáři nebo v měsíčním seznamu.',
      'ru':
          'Следите за всеми предстоящими съёмками. Назначайте даты мудбордам и просматривайте своё расписание в обычном календаре или в виде списка на месяц.',
    },
    'h58bc2f2': {
      'en': 'Versatile dual calendar view',
      'cs': 'Dva flexibilní pohledy na kalendář',
      'ru': 'Два удобных вида календаря',
    },
    'w9bd8o8m': {
      'en': 'One-tap moodboard access',
      'cs': 'Moodboard na jeden klik',
      'ru': 'Быстрый переход к мудборду',
    },
    'j8dl6rdb': {
      'en': 'Attach custom Policy & Conditions',
      'cs': 'Vlastní obchodní podmínky',
      'ru': 'Ваши правила и условия под рукой',
    },
    'kbas9hw6': {
      'en': 'Planning',
      'cs': 'Plánování',
      'ru': 'Планирование',
    },
    'eeeqrkyh': {
      'en': 'Flexible moodboards for Personal & Brand projects',
      'cs': 'Moodboardy pro Osobní i Brandové projekty',
      'ru': 'Мудборды для Личных и Бренд-проектов',
    },
    'oz8r1l6i': {
      'en':
          'Keep track of all your upcoming sessions. Assign dates to moodboards and view your schedule in a traditional calendar or a monthly list view.',
      'cs':
          'Mějte přehled o všech nadcházejících produkcích. Přiřazujte k moodboardům data a prohlížejte si svůj rozvrh v klasickém kalendáři nebo v měsíčním seznamu.',
      'ru':
          'Следите за всеми предстоящими съёмками. Назначайте даты мудбордам и просматривайте своё расписание в обычном календаре или в виде списка на месяц.',
    },
    'j1sl7bcy': {
      'en': 'Versatile dual calendar view',
      'cs': 'Dva flexibilní pohledy na kalendář',
      'ru': 'Два удобных вида календаря',
    },
    'vxmwqveg': {
      'en': 'One-tap moodboard access',
      'cs': 'Moodboard na jeden klik',
      'ru': 'Быстрый переход к мудборду',
    },
    'y6a86av9': {
      'en': 'Attach custom Policy & Conditions',
      'cs': 'Vlastní obchodní podmínky',
      'ru': 'Ваши правила и условия под рукой',
    },
    'c7qnw0gf': {
      'en': 'Seamless Sharing',
      'cs': 'Přímé sdílení',
      'ru': 'Прямой доступ',
    },
    '6sdq2n92': {
      'en': 'Frictionless client collaboration',
      'cs': 'Spolupráce s klienty bez bariér',
      'ru': 'Никаких лишних действий для клиента',
    },
    'kd28cjhb': {
      'en':
          'Send your moodboards as instant web links to your clients. They can view your vision directly in their browser - no app downloads or accounts required. This frictionless process ensures a professional experience that keeps your projects moving forward.',
      'cs':
          'Posílejte své moodboardy klientům jako okamžité webové odkazy. Vaše vize si prohlédnou přímo v prohlížeči — bez nutnosti stahovat aplikaci nebo si zakládat účet. Tento plynulý proces působí profesionálně a zajistí, že se vaše projekty budou hýbat kupředu.',
      'ru':
          'Отправляйте мудборды клиентам в виде мгновенных веб-ссылок. Они могут просматривать ваши идеи прямо в браузере - без регистрации и скачивания приложений. Такой простой подход подчеркивает ваш профессионализм и ускоряет согласование проекта.',
    },
    'ablxc1r8': {
      'en': 'Instant web-link generation',
      'cs': 'Okamžité generování webových odkazů',
      'ru': 'Мгновенное создание веб-ссылок',
    },
    'ahbjsx4d': {
      'en': 'Custom background styling',
      'cs': 'Vlastní stylování pozadí',
      'ru': 'Персонализация фона',
    },
    '0zhmqf3g': {
      'en': 'Universal browser compatibility',
      'cs': 'Univerzální kompatibilita prohlížečů',
      'ru': 'Универсальный доступ',
    },
    'mhq5r6g1': {
      'en': 'Seamless Sharing',
      'cs': 'Přímé sdílení',
      'ru': 'Прямой доступ',
    },
    'xkc6h623': {
      'en': 'Frictionless client collaboration',
      'cs': 'Spolupráce s klienty bez bariér',
      'ru': 'Никаких лишних действий для клиента',
    },
    'j5539u4i': {
      'en':
          'Send your moodboards as instant web links to your clients. They can view your vision directly in their browser - no app downloads or accounts required. This frictionless process ensures a professional experience that keeps your projects moving forward.',
      'cs':
          'Posílejte své moodboardy klientům jako okamžité webové odkazy. Vaše vize si prohlédnou přímo v prohlížeči — bez nutnosti stahovat aplikaci nebo si zakládat účet. Tento plynulý proces působí profesionálně a zajistí, že se vaše projekty budou hýbat kupředu.',
      'ru':
          'Отправляйте мудборды клиентам в виде мгновенных веб-ссылок. Они могут просматривать ваши идеи прямо в браузере - без регистрации и скачивания приложений. Такой простой подход подчеркивает ваш профессионализм и ускоряет согласование проекта.',
    },
    'p97dfirb': {
      'en': 'Instant web-link generation',
      'cs': 'Okamžité generování webových odkazů',
      'ru': 'Мгновенное создание веб-ссылок',
    },
    'q4iaeyk2': {
      'en': 'Custom background styling',
      'cs': 'Vlastní stylování pozadí',
      'ru': 'Персонализация фона',
    },
    'pwhrw1il': {
      'en': 'Universal browser compatibility',
      'cs': 'Univerzální kompatibilita prohlížečů',
      'ru': 'Универсальный доступ',
    },
    '8mwymm88': {
      'en': 'Bring your work process to a new level',
      'cs': 'Pozvedněte své pracovní postupy',
      'ru': 'Выведите свой рабочий процесс на новый уровень',
    },
    '7l8skqpb': {
      'en':
          'Whether you’re shooting weddings, branding sessions, or portraits, Moodpic adapts to your workflow. Organize your inspiration and get client buy-in faster.',
      'cs':
          'Ať už fotíte svatby, brandy nebo portréty, Moodpic se přizpůsobí vašemu stylu práce. Uspořádejte si inspiraci a získejte souhlas klienta mnohem rychleji.',
      'ru':
          'Снимаете ли вы свадьбы, бренды или портреты — Moodpic адаптируется под ваш стиль работы. Упорядочите свои идеи и быстрее получайте одобрение клиентов.',
    },
    'huk6f04d': {
      'en': 'Download on the',
      'cs': 'Stáhnout na',
      'ru': 'Скачать на',
    },
    'kqhpn7tk': {
      'en': 'App Store',
      'cs': 'App Store',
      'ru': 'App Store',
    },
    'th9764un': {
      'en': 'GET IT ON',
      'cs': 'Nyní na',
      'ru': 'Доступно в',
    },
    'ko2mabms': {
      'en': 'Google Play',
      'cs': 'Google Play',
      'ru': 'Google Play',
    },
    'ww55gtav': {
      'en': 'PHOTOGRAPHY',
      'cs': 'FOTOGRAFIE',
      'ru': 'ФОТОГРАФИЯ',
    },
    'btq72ho9': {
      'en': 'VIDEOGRAPHY',
      'cs': 'VIDEOGRAFIE',
      'ru': 'ВИДЕОСЪЕМКА',
    },
    '6pj0whdd': {
      'en': 'PLANNING',
      'cs': 'PLÁNOVÁNÍ',
      'ru': 'ПЛАНИРОВАНИЕ',
    },
    'qxu54at0': {
      'en': 'Bring your work process to a new level',
      'cs': 'Pozvedněte své pracovní postupy',
      'ru': 'Выведите свой рабочий процесс на новый уровень',
    },
    'rzymraby': {
      'en':
          'Whether you’re shooting weddings, branding sessions, or portraits, Moodpic adapts to your workflow. Organize your inspiration and get client buy-in faster.',
      'cs':
          'Ať už fotíte svatby, brandy nebo portréty, Moodpic se přizpůsobí vašemu stylu práce. Uspořádejte si inspiraci a získejte souhlas klienta mnohem rychleji.',
      'ru':
          'Снимаете ли вы свадьбы, бренды или портреты — Moodpic адаптируется под ваш стиль работы. Упорядочите свои идеи и быстрее получайте одобрение клиентов.',
    },
    'a2rvtiim': {
      'en': 'Download on the',
      'cs': 'Stáhnout na',
      'ru': 'Скачать на',
    },
    'ai0mj3x3': {
      'en': 'App Store',
      'cs': 'App Store',
      'ru': 'App Store',
    },
    'hoyr727r': {
      'en': 'GET IT ON',
      'cs': 'Nyní na',
      'ru': 'Доступно в',
    },
    'sanllspc': {
      'en': 'Google Play',
      'cs': 'Google Play',
      'ru': 'Google Play',
    },
    '9q42v9r0': {
      'en': 'PHOTOGRAPHY',
      'cs': 'FOTOGRAFIE',
      'ru': 'ФОТОГРАФИЯ',
    },
    'j1lbj92a': {
      'en': 'VIDEOGRAPHY',
      'cs': 'VIDEOGRAFIE',
      'ru': 'ВИДЕОСЪЕМКА',
    },
    '6u9b1wlv': {
      'en': 'PLANNING',
      'cs': 'PLÁNOVÁNÍ',
      'ru': 'ПЛАНИРОВАНИЕ',
    },
    '13yrij0a': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    'rwkkttq6': {
      'en': 'Privacy Policy',
      'cs': 'Zásady ochrany osobních údajů',
      'ru': 'Политика конфиденциальности',
    },
    'f40e7pwk': {
      'en': 'Terms and Conditions',
      'cs': 'Obchodní podmínky',
      'ru': 'Условия использования',
    },
    'j3nlmmrh': {
      'en': '© 2025 - 2026 Moodpic. All rights reserved.',
      'cs': '© 2025 - 2026 Moodpic. Všechna práva vyhrazena.',
      'ru': '© 2025 - 2026 Moodpic. Все права защищены.',
    },
    'cxqvryrt': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    'd0op5o78': {
      'en': 'Privacy Policy',
      'cs': 'Zásady ochrany osobních údajů',
      'ru': 'Политика конфиденциальности',
    },
    'lv5yfmaa': {
      'en': 'Terms and Conditions',
      'cs': 'Obchodní podmínky',
      'ru': 'Условия использования',
    },
    'kz6scd82': {
      'en': '© 2025 - 2026 Moodpic. All rights reserved.',
      'cs': '© 2025 - 2026 Moodpic. Všechna práva vyhrazena.',
      'ru': '© 2025 - 2026 Moodpic. Все права защищены.',
    },
    'kmyhicyk': {
      'en': 'Home',
      'cs': '',
      'ru': '',
    },
  },
  // GoldenPageCopy
  {
    'bk46hlb2': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    '6um8872r': {
      'en': 'Features',
      'cs': 'Možnosti',
      'ru': 'Особенности',
    },
    'ia0it33d': {
      'en': 'Demo Moodboard',
      'cs': 'Ukázkový moodboard',
      'ru': 'Демо-мудборд',
    },
    'zioq6qf3': {
      'en': 'Contacts',
      'cs': 'Kontakty',
      'ru': 'Контакты',
    },
    'lh2frml1': {
      'en': 'Visual planner for Photo & Video Pros',
      'cs': 'Vizuální plánovač pro foto a video profíky',
      'ru': 'Визуальный планер для фото и видео профи',
    },
    'a3rnjcjy': {
      'en': 'Construct your ',
      'cs': 'Sestavte svou ',
      'ru': 'Конструируйте свое ',
    },
    '3nei74lf': {
      'en': 'vision. ',
      'cs': 'vizi.',
      'ru': 'видение. ',
    },
    '2c2ur3o7': {
      'en': 'Don’t just send a list.',
      'cs': 'Nejen seznam fotek.',
      'ru': 'А не просто список фото.',
    },
    'bbtk1tzj': {
      'en':
          'Move beyond flat attachments. Our planner helps you organize a visual journey that secures client trust. No more \"expectation vs. reality\" disasters—just a story well-planned.',
      'cs':
          'Překonejte hranice plochých příloh. Náš plánovač vám pomůže uspořádat vizuální cestu, která vzbuzuje důvěru. Už žádné katastrofy „očekávání vs. realita“ – jen skvěle naplánovaný příběh.',
      'ru':
          'Выходите за рамки плоских вложений. Наш планер помогает собрать визуальное путешествие, которое внушает доверие. Никакого «ожидания против реальности» — только четко спланированная история.',
    },
    'qj4gik6g': {
      'en': 'See Demo',
      'cs': 'Ukázka moodboardu',
      'ru': 'Пример мудборда',
    },
    'klbi5p4r': {
      'en': 'View moodboard example',
      'cs': 'Zobrazit ukázku moodboardu',
      'ru': 'Посмотреть пример мудборда',
    },
    'rl59xiwk': {
      'en': 'Download on the',
      'cs': 'Stáhnout na',
      'ru': 'Скачать на',
    },
    'lrpmnghj': {
      'en': 'App Store',
      'cs': 'App Store',
      'ru': 'App Store',
    },
    'cl8fomy6': {
      'en': 'GET IT ON',
      'cs': 'Nyní na',
      'ru': 'Доступно в',
    },
    '25zz381i': {
      'en': 'Google Play',
      'cs': 'Google Play',
      'ru': 'Google Play',
    },
    'iz2fp1f8': {
      'en': 'Everything you need to plan the perfect shoot',
      'cs': 'Vše pro plánování vašeho dokonalého focení',
      'ru': 'Всё необходимое для планирования идеальной съёмки',
    },
    'o7b4e669': {
      'en':
          'From initial inspiration to final approval, Moodpic streamlines your creative workflow.',
      'cs':
          'Od první inspirace až po finální schválení – Moodpic zjednodušuje váš tvůrčí proces.',
      'ru':
          'От первого вдохновения до финального согласования — Moodpic оптимизирует ваш творческий процесс.',
    },
    '34ozfeuv': {
      'en': 'Powerfull Moodboards',
      'cs': 'Výkonné Moodboardy',
      'ru': 'Мощные мудборды',
    },
    '23u3uuog': {
      'en':
          'Create detailed moodboards with up to 10 sections. Add photos, checklists, links, and comments to visualize your story.',
      'cs':
          'Vytvářejte detailní moodboardy s až 10 sekcemi. Přidávejte fotky, checklisty, odkazy a komentáře pro dokonalou vizualizaci vašeho příběhu.',
      'ru':
          'Создавайте детальные мудборды, используя до 10 разделов. Добавляйте фото, чек-листы, ссылки и комментарии, чтобы полностью визуализировать вашу историю.',
    },
    'lq2ylf7g': {
      'en': 'Client Collaboration',
      'cs': 'Spolupráce s klienty',
      'ru': 'Работа с клиентами',
    },
    'qskqrq7j': {
      'en':
          'Share moodboards directly with clients for approval. Attach your policies and conditions to ensure smooth cooperation.',
      'cs':
          'Sdílejte moodboardy přímo s klienty pro získání schválení. Přiložte své podmínky a pravidla spolupráce, abyste zajistili hladký průběh celého procesu.',
      'ru':
          'Делитесь мудбордами напрямую с клиентами для получения согласования. Прикрепляйте свои правила и условия работы, чтобы обеспечить четкое и гладкое сотрудничество.',
    },
    'ykfwtkbv': {
      'en': 'Session Scheduling',
      'cs': 'Plánování focení',
      'ru': 'Расписание съемок',
    },
    'ag9q2sc9': {
      'en':
          'Assign dates to your moodboards. Toggle between a traditional calendar view and a monthly session list to stay organized.',
      'cs':
          'Přiraďte ke svým moodboardům konkrétní termíny. Přepínejte mezi klasickým zobrazením kalendáře a měsíčním seznamem focení, abyste měli ve všem dokonalý pořádek.',
      'ru':
          'Назначайте даты вашим мудбордам. Переключайтесь между классическим календарем и списком съемок на месяц, чтобы всегда оставаться в курсе дел.',
    },
    'krxb0j8u': {
      'en': 'Multi-language Support',
      'cs': 'Vícejazyčnost',
      'ru': 'Мультиязычность',
    },
    'g2cyoek4': {
      'en':
          'Fully localized for English, Russian, Czech, and Ukrainian speakers to support a diverse clientele.',
      'cs':
          'Plná lokalizace do angličtiny, ruštiny, češtiny a ukrajinštiny pro bezproblémovou komunikaci s různorodou klientelou.',
      'ru':
          'Интерфейс полностью локализован на английский, русский, чешский и украинский языки для удобства работы с самыми разными клиентами.',
    },
    'jxxo62ug': {
      'en': 'Personal Gallery',
      'cs': 'Vlastní galerie',
      'ru': 'Личная галерея',
    },
    'p90zve46': {
      'en':
          'Build your own photo collections. Tag photos for easy retrieval and search by name or content tags.',
      'cs':
          'Vytvářejte si vlastní sbírky fotografií. Označujte fotky štítky pro snadné vyhledávání podle názvu nebo obsahu.',
      'ru':
          'Создавайте собственные коллекции фото. Добавляйте теги для быстрого поиска по названию или содержимому.',
    },
    'oksfrp4f': {
      'en': 'Clone & Reuse',
      'cs': 'Klonování',
      'ru': 'Дублирование',
    },
    '3cwkwxh7': {
      'en':
          'Clone existing moodboards for quick preparation of future sessions. Never start from scratch again.',
      'cs':
          'Klonujte stávající moodboardy pro rychlou přípravu budoucích focení. Už nikdy nezačínejte úplně od nuly.',
      'ru':
          'Клонируйте готовые мудборды для быстрой подготовки к новым съёмкам. Больше не нужно начинать всё с чистого листа.',
    },
    '6tzd2m62': {
      'en': 'Visual Organization',
      'cs': 'Vizuální uspořádání',
      'ru': 'Визуальный порядок',
    },
    'ikivos2k': {
      'en': 'Flexible moodboards for Personal & Brand projects',
      'cs': 'Moodboardy pro Osobní i Brandové projekty',
      'ru': 'Мудборды для Личных и Бренд-проектов',
    },
    '4n3fh9un': {
      'en':
          'Move beyond flat attachments. Our planner helps you organize a visual journey that secures client trust. No more \"expectation vs. reality\" disasters—just a story well-planned.',
      'cs':
          'Překonejte hranice plochých příloh. Náš plánovač vám pomůže uspořádat vizuální cestu, která vzbuzuje důvěru. Už žádné katastrofy „očekávání vs. realita“ – jen skvěle naplánovaný příběh.',
      'ru':
          'Выходите за рамки плоских вложений. Наш планер помогает собрать визуальное путешествие, которое внушает доверие. Никакого «ожидания против реальности» — только четко спланированная история.',
    },
    '9g17lm17': {
      'en': 'Photos, Links, Text, Comments',
      'cs': 'Fotky, Odkazy, Text, Komentáře',
      'ru': 'Фото, Ссылки, Текст, Комментарии',
    },
    'ulip0ifa': {
      'en': 'Categorize as Personal or Brand type',
      'cs': 'Označte jako osobní nebo brandový projekt',
      'ru': 'Указывайте тип проекта: Личный или Бренд',
    },
    'shku0d7q': {
      'en': 'Search galleries by name and tags',
      'cs': 'Hledání podle názvu a štítků',
      'ru': 'Поиск по названию и тегам',
    },
    'g5m46wf3': {
      'en': 'Planning',
      'cs': 'Plánování',
      'ru': 'Планирование',
    },
    '3f39y2r9': {
      'en': 'Never miss a session',
      'cs': 'Mějte termíny pod kontrolou',
      'ru': 'Ни одна съёмка не будет забыта',
    },
    't23zng0z': {
      'en':
          'Keep track of all your upcoming sessions. Assign dates to moodboards and view your schedule in a traditional calendar or a monthly list view.',
      'cs':
          'Mějte přehled o všech nadcházejících produkcích. Přiřazujte k moodboardům data a prohlížejte si svůj rozvrh v klasickém kalendáři nebo v měsíčním seznamu.',
      'ru':
          'Следите за всеми предстоящими съёмками. Назначайте даты мудбордам и просматривайте своё расписание в обычном календаре или в виде списка на месяц.',
    },
    'wp1998i0': {
      'en': 'Versatile dual calendar view',
      'cs': 'Dva flexibilní pohledy na kalendář',
      'ru': 'Два удобных вида календаря',
    },
    '5d2yczf7': {
      'en': 'One-tap moodboard access',
      'cs': 'Moodboard na jeden klik',
      'ru': 'Быстрый переход к мудборду',
    },
    't4jpaw5v': {
      'en': 'Attach custom Policy & Conditions',
      'cs': 'Vlastní obchodní podmínky',
      'ru': 'Ваши правила и условия под рукой',
    },
    'mq03rq9h': {
      'en': 'Seamless Sharing',
      'cs': 'Přímé sdílení',
      'ru': 'Прямой доступ',
    },
    'u0v17ec5': {
      'en': 'Frictionless client collaboration',
      'cs': 'Spolupráce s klienty bez bariér',
      'ru': 'Никаких лишних действий для клиента',
    },
    'pja217xz': {
      'en':
          'Send your moodboards as instant web links to your clients. They can view your vision directly in their browser - no app downloads or accounts required. This frictionless process ensures a professional experience that keeps your projects moving forward.',
      'cs':
          'Posílejte své moodboardy klientům jako okamžité webové odkazy. Vaše vize si prohlédnou přímo v prohlížeči — bez nutnosti stahovat aplikaci nebo si zakládat účet. Tento plynulý proces působí profesionálně a zajistí, že se vaše projekty budou hýbat kupředu.',
      'ru':
          'Отправляйте мудборды клиентам в виде мгновенных веб-ссылок. Они могут просматривать ваши идеи прямо в браузере - без регистрации и скачивания приложений. Такой простой подход подчеркивает ваш профессионализм и ускоряет согласование проекта.',
    },
    's2nsw9u6': {
      'en': 'Instant web-link generation',
      'cs': 'Okamžité generování webových odkazů',
      'ru': 'Мгновенное создание веб-ссылок',
    },
    'b2bslpey': {
      'en': 'Custom background styling',
      'cs': 'Vlastní stylování pozadí',
      'ru': 'Персонализация фона',
    },
    'kwyst2yj': {
      'en': 'Universal browser compatibility',
      'cs': 'Univerzální kompatibilita prohlížečů',
      'ru': 'Универсальный доступ',
    },
    'ug2oj1lu': {
      'en': 'Home',
      'cs': '',
      'ru': '',
    },
  },
  // MobileMenu
  {
    'tyyx78kw': {
      'en': 'Home',
      'cs': '',
      'ru': '',
    },
  },
  // MoodpicCopy
  {
    'douaakp5': {
      'en': 'Возможности',
      'cs': '',
      'ru': '',
    },
    '0t39t3bk': {
      'en': 'Мудборд демо',
      'cs': '',
      'ru': '',
    },
    'neayfwze': {
      'en': 'Контакты',
      'cs': '',
      'ru': '',
    },
    '9fqit07b': {
      'en': 'Скачать',
      'cs': '',
      'ru': '',
    },
    'a23ry5pe': {
      'en': 'Создание мудбордов и эффективная совместная работа с клиентами',
      'cs': '',
      'ru': '',
    },
    '5nqayjzj': {
      'en': 'в одном месте ',
      'cs': '',
      'ru': '',
    },
    'bj4sa2oy': {
      'en':
          'Сделайте вашу фотосессию безупречной.\nСосредоточьтесь на творчестве, а не на инструментах – создавайте, организуйте и делитесь мудбордами.',
      'cs': '',
      'ru': '',
    },
    'yprr24nw': {
      'en': 'Загрузите в',
      'cs': '',
      'ru': '',
    },
    'w5tfgkv9': {
      'en': 'App Store',
      'cs': '',
      'ru': '',
    },
    'egtgmhgo': {
      'en': 'Загрузите в',
      'cs': '',
      'ru': '',
    },
    '5nfd0lsk': {
      'en': 'Google Play',
      'cs': '',
      'ru': '',
    },
    'l5wbu9z4': {
      'en': 'Создавайте мудборды без усилий.',
      'cs': '',
      'ru': '',
    },
    '9qlm9knw': {
      'en':
          'Больше не теряйте свою творческую задумку — добавляйте изображения и ',
      'cs': '',
      'ru': '',
    },
    'gr5jmo2p': {
      'en': 'важные детали  ',
      'cs': '',
      'ru': '',
    },
    'inxmn4rz': {
      'en': 'в одно место, чтобы оптимизировать рабочий процесс.',
      'cs': '',
      'ru': '',
    },
    'wi7bs6ut': {
      'en': 'Галерея изображений — правильные референсы, когда они вам нужны.',
      'cs': '',
      'ru': '',
    },
    '6hh3oq28': {
      'en': 'Попрощайтесь с беспорядком — организуйте свои референсы по ',
      'cs': '',
      'ru': '',
    },
    '4t8jbfmd': {
      'en': 'папкам, ',
      'cs': '',
      'ru': '',
    },
    '13oxgoeg': {
      'en': 'чтобы каждый ресурс был всегда под рукой.',
      'cs': '',
      'ru': '',
    },
    'hiwfmmh4': {
      'en': 'Для клиентов не требуется скачивать приложение.',
      'cs': '',
      'ru': '',
    },
    '3e4ga4am': {
      'en':
          'Мгновенно делитесь мудбордами по веб-ссылкам, чтобы клиентам было легко просматривать и оставлять отзывы - ',
      'cs': '',
      'ru': '',
    },
    'hy533xer': {
      'en': 'не требуется скачивать приложение ',
      'cs': '',
      'ru': '',
    },
    'ee8ktq6f': {
      'en': 'для клиентов.',
      'cs': '',
      'ru': '',
    },
    'h828jx2n': {
      'en': 'Встроенный календарь.',
      'cs': '',
      'ru': '',
    },
    'z7adyua1': {
      'en': 'Упростите планирование - ',
      'cs': '',
      'ru': '',
    },
    'qbr2gm67': {
      'en': 'планируйте ',
      'cs': '',
      'ru': '',
    },
    'r3txq841': {
      'en': 'фотосессии и ',
      'cs': '',
      'ru': '',
    },
    'c7p0air7': {
      'en': 'отслеживайте ',
      'cs': '',
      'ru': '',
    },
    'b0osztk7': {
      'en': 'дедлайны, не переключаясь между приложениями.',
      'cs': '',
      'ru': '',
    },
    '3dve1nym': {
      'en': 'Откройте для себя силу идеальных мудбордов',
      'cs': '',
      'ru': '',
    },
    'dsgzrn4q': {
      'en': 'Откройте живой пример и посмотрите, как легко ваши клиенты могут ',
      'cs': '',
      'ru': '',
    },
    'ii1q05uc': {
      'en': 'просматривать и взаимодействовать ',
      'cs': '',
      'ru': '',
    },
    'bc22pl6o': {
      'en': 'с вашим творческим видением.',
      'cs': '',
      'ru': '',
    },
    'j0uspl86': {
      'en': 'Посмотреть демо мудборда',
      'cs': '',
      'ru': '',
    },
    'fqbj7ppf': {
      'en': 'FAQ',
      'cs': '',
      'ru': '',
    },
    '6ra4ute7': {
      'en': 'Приложение бесплатное?',
      'cs': '',
      'ru': '',
    },
    '3zwuj4g6': {
      'en':
          'Частично бесплатно, с ограниченным функционалом. Вы можете создавать мудборды и делиться ими без какой-либо платы, но с ограниченными функциями. Дополнительные функции, такие как списки задач и расширенные инструменты, доступны с планом Pro.',
      'cs': '',
      'ru': '',
    },
    'k7ws3m29': {
      'en':
          'Могут ли клиенты просматривать мудборды без скачивания приложения?',
      'cs': '',
      'ru': '',
    },
    'w3gnr2a2': {
      'en':
          'Да! Вы можете делиться мудбордами по веб-ссылкам, что позволит клиентам легко просматривать их без необходимости создавать аккаунт или скачивать приложение.',
      'cs': '',
      'ru': '',
    },
    'ms7rw40s': {
      'en': 'Где я могу брать изображения для своих мудбордов?',
      'cs': '',
      'ru': '',
    },
    'td25a8b7': {
      'en':
          'Вы можете загружать изображения со своего устройства и сохранять их в Галереи  изображений для будущих проектов.',
      'cs': '',
      'ru': '',
    },
    '7kpf887i': {
      'en': 'Что такое галерея изображений?',
      'cs': '',
      'ru': '',
    },
    'szsc2ff6': {
      'en':
          'Галерея изображений — это функция внутри приложения, где вы можете организовывать и хранить свои изображения. Она позволяет загружать, классифицировать и легко получать доступ к вашим фотографиям в одном централизованном месте. Вы можете создавать тематические папки для различных проектов или типов съемок, что упрощает поиск нужных изображений при создании мудбордов.',
      'cs': '',
      'ru': '',
    },
    'gsa5yl7o': {
      'en': 'Могу ли я настраивать внешний вид своих мудбордов?',
      'cs': '',
      'ru': '',
    },
    'heu2k2il': {
      'en':
          'Да, вы можете настраивать макеты и фоны, делая каждый мудборд визуально привлекательным и соответствующим вашему стилю.',
      'cs': '',
      'ru': '',
    },
    '55gr8ihz': {
      'en': 'Включает ли приложение инструменты для планирования фотосессий?',
      'cs': '',
      'ru': '',
    },
    '2gmul4jb': {
      'en':
          'Да, есть встроенный календарь, который поможет вам планировать фотосессии, отслеживать дедлайны и контролировать ваши творческие проекты.',
      'cs': '',
      'ru': '',
    },
    '68nojpcb': {
      'en':
          'Чем это приложение отличается от других инструментов для мудбордов?',
      'cs': '',
      'ru': '',
    },
    'zk06z1o4': {
      'en':
          'Наше приложение объединяет все ваши потребности — организацию изображений, создание мудбордов, совместную работу с клиентами и планирование — в одном месте, избавляя от необходимости переключаться между несколькими инструментами.',
      'cs': '',
      'ru': '',
    },
    'w8n2bvze': {
      'en':
          'Могу ли я использовать приложение как на мобильных устройствах, так и на компьютере?',
      'cs': '',
      'ru': '',
    },
    'a29gt70e': {
      'en':
          'Приложение полностью оптимизировано для бесперебойного использования как на мобильных устройствах Android, так и Apple. Но клиенты могут просматривать мудборды по ссылкам на любом устройстве, что делает совместную работу максимально простой.',
      'cs': '',
      'ru': '',
    },
    '8nkduj5b': {
      'en': 'Воплотите свое ',
      'cs': '',
      'ru': '',
    },
    'st4wyqa0': {
      'en': 'видение ',
      'cs': '',
      'ru': '',
    },
    '353xvs2m': {
      'en': 'в жизнь с легкостью',
      'cs': '',
      'ru': '',
    },
    'dsxa6457': {
      'en': 'Загрузите в',
      'cs': '',
      'ru': '',
    },
    '4tcllxi5': {
      'en': 'App Store',
      'cs': '',
      'ru': '',
    },
    'skvxrpxn': {
      'en': 'Загрузите в',
      'cs': '',
      'ru': '',
    },
    'e9x5cerb': {
      'en': 'Google Play',
      'cs': '',
      'ru': '',
    },
    't5cerxz9': {
      'en': '©',
      'cs': '',
      'ru': '',
    },
    'ab3iuq73': {
      'en': '2025 ',
      'cs': '',
      'ru': '',
    },
    't66qwtc4': {
      'en': 'Все права защищены ',
      'cs': '',
      'ru': '',
    },
    '6ip4tft0': {
      'en': 'Moodpic',
      'cs': '',
      'ru': '',
    },
    'ute8ltat': {
      'en': '®',
      'cs': '',
      'ru': '',
    },
    'b58j07wy': {
      'en': 'Политика конфиденциальности',
      'cs': '',
      'ru': '',
    },
    'sfty91fm': {
      'en': 'Условия использования',
      'cs': '',
      'ru': '',
    },
    '58zuvzl7': {
      'en': 'Home',
      'cs': '',
      'ru': '',
    },
  },
  // Features
  {
    'o0ryl69o': {
      'en': 'Menu',
      'cs': 'Menu',
      'ru': 'Меню',
    },
    'vehowh9z': {
      'en': 'Quick Moodpic Navigation',
      'cs': 'Rychlá navigace Moodpic',
      'ru': 'Быстрая навигация Moodpic',
    },
    '0r4ycuti': {
      'en': 'Home',
      'cs': 'Domů',
      'ru': 'Главная',
    },
    'ch7ltt1f': {
      'en': 'Your creative workflow starts here',
      'cs': 'Začněte svůj tvůrčí proces zde',
      'ru': 'Начало вашего творческого процесса',
    },
    'bwa4u0g1': {
      'en': 'Demo Moodboard',
      'cs': 'Ukázkový moodboard',
      'ru': 'Демо-мудборд',
    },
    '5zdqwtbo': {
      'en': 'Browse a sample board and workflow',
      'cs': 'Prohlédněte si ukázkový moodboard a postup',
      'ru': 'Посмотрите пример мудборда и рабочего процесса',
    },
    'u972a9j5': {
      'en': 'Contacts',
      'cs': 'Kontakt',
      'ru': 'Контакты',
    },
    'oo535j5y': {
      'en': 'Get in touch with the Moodpic team',
      'cs': 'Spojte se s týmem Moodpic',
      'ru': 'Свяжитесь с командой Moodpic',
    },
    'gkygfqwk': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    '3rak24au': {
      'en': 'Home',
      'cs': 'Domů',
      'ru': 'Главная',
    },
    'ij1ux05l': {
      'en': 'Demo Moodboard',
      'cs': 'Ukázkový moodboard',
      'ru': 'Демо-мудборд',
    },
    '8rp18ty3': {
      'en': 'Contacts',
      'cs': 'Kontakty',
      'ru': 'Контакты',
    },
    'tej154n7': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    'wol2762i': {
      'en': 'Everything included in Moodpic',
      'cs': 'Vše, co Moodpic obsahuje',
      'ru': 'Всё, что входит в Moodpic',
    },
    'gpodudex': {
      'en':
          'A comprehensive toolkit designed to organize and elevate your photography and videography workflow.',
      'cs':
          'Komplexní sada nástrojů navržená pro organizaci a zefektivnění vašeho foto a video workflow.',
      'ru':
          'Полный набор инструментов для организации и совершенствования вашего съемочного процесса.',
    },
    'g69br5l6': {
      'en': 'Create Moodboards',
      'cs': 'Tvorba moodboardů',
      'ru': 'Создание мудбордов',
    },
    'bhxyvfyz': {
      'en':
          'Create visual boards specifically tailored for photography and videography sessions.',
      'cs':
          'Vytvářejte profesionální vizuální nástěnky navržené přímo pro foto a video produkci.',
      'ru':
          'Создавайте визуальные доски, разработанные специально для ваших всех фотосессий.',
    },
    'qmrtxed8': {
      'en': 'Up to 10 Sections',
      'cs': 'Až 10 sekcí',
      'ru': 'До 10 разделов',
    },
    'kz8v71ba': {
      'en':
          'Modify moodboards with a flexible structure allowing up to ten distinct sections.',
      'cs':
          'Upravte své moodboardy pomocí našeho schématu s až deseti úplně různými sekcemi.',
      'ru':
          'Гибкая структура мудборда, позволяющая добавить до десяти самых разных разделов.',
    },
    'bhqne20q': {
      'en': 'Customizable Content',
      'cs': 'Vlastní obsah',
      'ru': 'Настройка контента',
    },
    'j7qbsexz': {
      'en':
          'Add photos, text, checklists, links and comments to enrich your creative planning.',
      'cs':
          'Přidejte své vlastní fotky, text, seznamy, odkazy a komentáře pro lepší plánování.',
      'ru':
          'Добавляйте фото, текст, списки, ссылки и ваши комментарии для планирования дел.',
    },
    '2sknph79': {
      'en': 'Client Sharing',
      'cs': 'Sdílení klientům',
      'ru': 'Доступ для клиентов',
    },
    'i8ca1inw': {
      'en':
          'Share your moodboards directly with clients for seamless review and final approval.',
      'cs':
          'Sdílejte moodboardy přímo se svými klienty pro velmi snadné schválení a revizi.',
      'ru':
          'Делитесь мудбордами с клиентами для согласования и всех нужных правок в проекте.',
    },
    'q1wpkid8': {
      'en': 'Multi-language Support',
      'cs': 'Vícejazyčná podpora',
      'ru': 'Мультиязычность',
    },
    'dp6klkld': {
      'en':
          'Available in English, Russian, Ukrainian and Czech to suit all your personal needs.',
      'cs':
          'Aplikace je plně dostupná v angličtině, ruštině, ukrajinštině a také v české verzi.',
      'ru':
          'Приложение доступно на английском, русском, чешском и украинском языках для вас.',
    },
    'g0lqr09a': {
      'en': 'Attach Policies',
      'cs': 'Přiložení zásad',
      'ru': 'Привязка политик',
    },
    'aip4x1q6': {
      'en':
          'Include terms, conditions, and policies directly within all your shared work boards.',
      'cs':
          'Vložte obchodní podmínky a pracovní pravidla přímo do svých sdílených tabulí práce.',
      'ru':
          'Добавляйте свои условия, правила и политики прямо в общие доски ваших проектов.',
    },
    '30oal6er': {
      'en': 'Assign Dates',
      'cs': 'Přiřazení termínů',
      'ru': 'Планирование дат',
    },
    'b3220so8': {
      'en':
          'Set specific dates for moodboards to keep your session schedule perfectly organized.',
      'cs':
          'Nastavte si konkrétní data focení a mějte svůj pracovní rozvrh vždy pod kontrolou.',
      'ru':
          'Устанавливайте даты для мудбордов, чтобы организовать ваш рабочий график планов.',
    },
    'gdktoxj0': {
      'en': 'Two Calendar Views',
      'cs': 'Dva pohledy kalendáře',
      'ru': 'Два вида календаря',
    },
    'w0gstp0v': {
      'en':
          'Switch between a traditional calendar view and monthly sessions list for better view.',
      'cs':
          'Přepínejte mezi tradičním kalendářem a přehledným měsíčním seznamem všech focení.',
      'ru':
          'Переключайтесь между видом календаря и очень удобным списком всех ваших съемок.',
    },
    'zztzy262': {
      'en': 'Personal & Brand Types',
      'cs': 'Osobní a brandové',
      'ru': 'Персональные и бренды',
    },
    'ez7mcjri': {
      'en':
          'Categorize work effectively by distinguishing between your personal and brand work.',
      'cs':
          'Rozlišujte zcela efektivně mezi osobními nápady a komerčními zakázkovými projekty.',
      'ru':
          'Разделяйте свои проекты на персональные творческие идеи и коммерческие бренды.',
    },
    '51zbyt7w': {
      'en': 'Clone Moodboards',
      'cs': 'Klonování moodboardů',
      'ru': 'Клонирование',
    },
    'pgrd6icg': {
      'en':
          'Duplicate existing boards to quickly prepare for all future photography sessions.',
      'cs':
          'Duplikujte existující nástěnky pro velmi rychlou přípravu vašich příštích focení.',
      'ru':
          'Дублируйте мудборды для быстрой подготовки к вашим будущим съемкам в приложении.',
    },
    'nvxppvzx': {
      'en': 'Personal Galleries',
      'cs': 'Osobní galerie',
      'ru': 'Личные галереи',
    },
    'o6s15mzw': {
      'en':
          'Create and access personal galleries with your pre-built photo collections easily.',
      'cs':
          'Vytvářejte a spravujte vlastní galerie se svými předem připravenými fotkami práce.',
      'ru':
          'Создавайте и используйте личные галереи с вашими готовыми подборками фотографий.',
    },
    'uxdfq4em': {
      'en': 'Galleries Tagging',
      'cs': 'Štítkování galerií',
      'ru': 'Теги в галереях',
    },
    '5s7if39y': {
      'en':
          'Tag galleries to keep your visual assets organized and easily retrievable for you.',
      'cs':
          'Označte své galerie štítky pro velmi snadnou organizaci a rychlé vyhledávání tam.',
      'ru':
          'Группируйте визуальные ассеты тегами для удобного и очень быстрого поиска здесь.',
    },
    '3z864a5p': {
      'en': 'Smart Search',
      'cs': 'Chytré hledání',
      'ru': 'Умный поиск',
    },
    'hwbm1y76': {
      'en':
          'Quickly find what you need by searching names and tags within your growing collection.',
      'cs':
          'Najděte velmi rychle vše potřebné podle zadaných názvů nebo vašich vlastních tagů.',
      'ru':
          'Быстро находите все необходимое по названиям или по заданным вами тегам поиска.',
    },
    '3zy52pdt': {
      'en': 'Rename Sections',
      'cs': 'Přejmenování sekcí',
      'ru': 'Переименование',
    },
    'v126ma4c': {
      'en':
          'Quickly find what you need by searching names and tags within your growing collection.',
      'cs':
          'Najděte velmi rychle vše potřebné podle zadaných názvů nebo vašich vlastních tagů.',
      'ru':
          'Быстро находите все необходимое по названиям или по заданным вами тегам поиска.',
    },
    '64y1m5y4': {
      'en': 'Edit Content',
      'cs': 'Úprava obsahu',
      'ru': 'Правка контента',
    },
    'u0n4i172': {
      'en':
          'Easily modify content within each section whenever your creative plans change fast...',
      'cs':
          'Snadno upravujte veškerý obsah každé sekce při jakékoli změně vašich plánů práce.',
      'ru':
          'Легко меняйте содержимое внутри секций при любых ваших изменениях в планах дел.',
    },
    'ztnzzaca': {
      'en': 'Intuitive Navigation',
      'cs': 'Intuitivní navigace',
      'ru': 'Интуитивная навигация',
    },
    'eduhrxtb': {
      'en':
          'Designed specifically for the seamless workflow of visual creatives for better result.',
      'cs':
          'Navrženo přímo pro plynulé a zcela bezproblémové workflow všech vizuálních umělců.',
      'ru':
          'Специально разработано для обеспечения быстрого процесса для всех креаторов тут.',
    },
    '5pd8gyv9': {
      'en': 'Easy-to-use Interface',
      'cs': 'Jednoduché rozhraní',
      'ru': 'Простой интерфейс',
    },
    '18zokxi9': {
      'en':
          'A clean, user-friendly interface for managing moodboards and calendars easily now!!!!',
      'cs':
          'Čisté a intuitivní prostředí pro snadnou správu všech vašich moodboardů a plánů',
      'ru':
          'Чистый и интуитивно понятный дизайн для управления мудбордами и календарем тут.',
    },
    'yyvefkoa': {
      'en': 'Premium Features',
      'cs': 'Prémiové funkce',
      'ru': 'Премиум-функции',
    },
    'nee6io2p': {
      'en': 'Unlock your full potential ',
      'cs': 'Využijte svůj potenciál naplno',
      'ru': 'Раскройте свой потенциал на полную',
    },
    'rqv65d1c': {
      'en':
          'Upgrade to Moodpic Premium for an ad-free experience and expanded limits for your professional projects.',
      'cs':
          'Přejděte na Moodpic Premium pro práci bez reklam a s rozšířenými limity pro vaše náročné projekty.',
      'ru':
          'Перейдите на Moodpic Premium: работайте без рекламы и с расширенными лимитами для ваших профессиональных проектов.',
    },
    'equvhxt1': {
      'en': 'Download on the',
      'cs': 'Stáhnout na',
      'ru': 'Скачать на',
    },
    'hqwmmdxx': {
      'en': 'App Store',
      'cs': 'App Store',
      'ru': 'App Store',
    },
    'lepssjtw': {
      'en': 'GET IT ON',
      'cs': 'Nyní na',
      'ru': 'Доступно в',
    },
    'qln628ju': {
      'en': 'Google Play',
      'cs': 'Google Play',
      'ru': 'Google Play',
    },
    'qitb7raf': {
      'en': 'Creativity',
      'cs': 'Kreativíta ',
      'ru': 'Творчество',
    },
    'np9d3zyh': {
      'en': 'Up to 10 sections',
      'cs': 'Až 10 sekcí',
      'ru': 'До 10 разделов',
    },
    'whjqatp6': {
      'en': '6 Background colors',
      'cs': '6 barev pozadí',
      'ru': '6 цветов фона',
    },
    'q57tp57t': {
      'en': 'No ads',
      'cs': 'Zcela bez reklam',
      'ru': 'Без рекламы',
    },
    'ci7koune': {
      'en': 'Content',
      'cs': 'Obsah',
      'ru': 'Контент',
    },
    'm6j5vek0': {
      'en': '20 Checklist items',
      'cs': '20 položek v kontrolním seznamu',
      'ru': '20 пунктов чек-листа',
    },
    'kj7yap31': {
      'en': '5 External links',
      'cs': '5 externích odkazů',
      'ru': '5 внешних ссылок',
    },
    '8g7rplo1': {
      'en': '5 Comments per board',
      'cs': '5 komentářů k nástěnce',
      'ru': '5 комментариев к борду',
    },
    'xy1215i3': {
      'en': 'Premium Features',
      'cs': 'Prémiové funkce',
      'ru': 'Премиум-функции',
    },
    'agmkuibg': {
      'en': 'Unlock your full potential ',
      'cs': 'Využijte svůj potenciál naplno',
      'ru': 'Раскройте свой потенциал на полную',
    },
    'lxyifcd2': {
      'en':
          'Upgrade to Moodpic Premium for an ad-free experience and expanded limits for your professional projects.',
      'cs':
          'Přejděte na Moodpic Premium pro práci bez reklam a s rozšířenými limity pro vaše náročné projekty.',
      'ru':
          'Перейдите на Moodpic Premium: работайте без рекламы и с расширенными лимитами для ваших профессиональных проектов.',
    },
    'g8p6tocw': {
      'en': 'Download on the',
      'cs': 'Stáhnout na',
      'ru': 'Скачать на',
    },
    'wmxx05xv': {
      'en': 'App Store',
      'cs': 'App Store',
      'ru': 'App Store',
    },
    '4glsg8kz': {
      'en': 'GET IT ON',
      'cs': 'Nyní na',
      'ru': 'Доступно в',
    },
    '6hpqsy4t': {
      'en': 'Google Play',
      'cs': 'Google Play',
      'ru': 'Google Play',
    },
    '6m72hqnf': {
      'en': 'Creativity',
      'cs': 'Kreativíta ',
      'ru': 'Творчество',
    },
    'ww53s1j8': {
      'en': 'Up to 10 sections',
      'cs': 'Až 10 sekcí',
      'ru': 'До 10 разделов',
    },
    'i60c7rn5': {
      'en': '6 Background colors',
      'cs': '6 barev pozadí',
      'ru': '6 цветов фона',
    },
    '2npix2ks': {
      'en': 'No ads',
      'cs': 'Zcela bez reklam',
      'ru': 'Без рекламы',
    },
    'jbfyvu4i': {
      'en': 'Content',
      'cs': 'Obsah',
      'ru': 'Контент',
    },
    '55viqqvx': {
      'en': '20 Checklist items',
      'cs': '20 položek v kontrolním seznamu',
      'ru': '20 пунктов чек-листа',
    },
    '7xino1gm': {
      'en': '5 External links',
      'cs': '5 externích odkazů',
      'ru': '5 внешних ссылок',
    },
    'lz0zkrnm': {
      'en': '5 Comments per board',
      'cs': '5 komentářů k nástěnce',
      'ru': '5 комментариев к борду',
    },
    'sxunmjkq': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    'yehwrz3h': {
      'en': 'Privacy Policy',
      'cs': 'Zásady ochrany osobních údajů',
      'ru': 'Политика конфиденциальности',
    },
    'ffpqjqnh': {
      'en': 'Terms and Conditions',
      'cs': 'Obchodní podmínky',
      'ru': 'Условия использования',
    },
    '8jexyj5g': {
      'en': 'All rights reserved.',
      'cs': 'Všechna práva vyhrazena.',
      'ru': 'Все права защищены.',
    },
    '26w47udm': {
      'en': 'Moodpic',
      'cs': 'Moodpic',
      'ru': 'Moodpic',
    },
    'v8xhuwav': {
      'en': 'Privacy Policy',
      'cs': 'Zásady ochrany osobních údajů',
      'ru': 'Политика конфиденциальности',
    },
    'lsboxh9b': {
      'en': 'Terms and Conditions',
      'cs': 'Obchodní podmínky',
      'ru': 'Условия использования',
    },
    '3z6y53q0': {
      'en': 'All rights reserved.',
      'cs': 'Všechna práva vyhrazena.',
      'ru': 'Все права защищены.',
    },
    'rl5h9qud': {
      'en': 'Home',
      'cs': '',
      'ru': '',
    },
  },
  // ContactsCopy
  {
    'j2oqtyv8': {
      'en': 'Главная',
      'cs': '',
      'ru': '',
    },
    'op532xmv': {
      'en': 'Мудборд демо',
      'cs': '',
      'ru': '',
    },
    '8wwy0rmd': {
      'en': 'Скачать',
      'cs': '',
      'ru': '',
    },
    'zetoii6r': {
      'en': 'Свяжитесь с нами',
      'cs': '',
      'ru': '',
    },
    'zktcpeqb': {
      'en':
          'Мы будем рады услышать от вас! Если у вас есть вопросы, отзывы или нужна поддержка, пожалуйста, свяжитесь с нами, используя контактные данные ниже.',
      'cs': '',
      'ru': '',
    },
    'vfx13x13': {
      'en': 'Напишите нам',
      'cs': '',
      'ru': '',
    },
    'tg9o0y5d': {
      'en': 'info@moodpic.app',
      'cs': '',
      'ru': '',
    },
    'x4ekt3z7': {
      'en': 'Подпишитесь на нас',
      'cs': '',
      'ru': '',
    },
    'j56i6ymv': {
      'en': '@evakobz',
      'cs': '',
      'ru': '',
    },
    '8hqwgu4p': {
      'en': '©',
      'cs': '',
      'ru': '',
    },
    '3qcpu494': {
      'en': '2025 ',
      'cs': '',
      'ru': '',
    },
    'rp4csfrc': {
      'en': 'Все права защищены ',
      'cs': '',
      'ru': '',
    },
    'cr5ltogs': {
      'en': 'Moodpic',
      'cs': '',
      'ru': '',
    },
    'fn994y13': {
      'en': '®',
      'cs': '',
      'ru': '',
    },
    '71yx8q4k': {
      'en': 'Home',
      'cs': '',
      'ru': '',
    },
  },
  // DataRemovalCopy
  {
    '3jfieet3': {
      'en': 'Главная',
      'cs': '',
      'ru': '',
    },
    '6e8t1gxf': {
      'en': 'Мудборд демо',
      'cs': '',
      'ru': '',
    },
    'd9ck46pt': {
      'en': 'Скачать',
      'cs': '',
      'ru': '',
    },
    'nlhlv0fs': {
      'en': '',
      'cs': '',
      'ru': '',
    },
    '7pmt2kb4': {
      'en': 'Как удалить аккаунт Moodpic ?',
      'cs': '',
      'ru': '',
    },
    'd9uobgtj': {
      'en':
          'Если вы хотите удалить свой аккаунт Moodpic и связанные с ним данные, вы можете воспользоваться одним из вариантов:',
      'cs': '',
      'ru': '',
    },
    'bw4ga7mt': {
      'en': '1) Через мобильное приложение (рекомендуется)',
      'cs': '',
      'ru': '',
    },
    '6uo2uivi': {
      'en':
          '- Откройте Moodpic → Мой профиль → Редактировать профиль → Удалить аккаунт.\n- Подтвердите действие в приложении — после подтверждения мы начнём обработку запроса.',
      'cs': '',
      'ru': '',
    },
    'tt3abo1g': {
      'en': '2) По электронной почте',
      'cs': '',
      'ru': '',
    },
    'uycbrdu8': {
      'en':
          '- Отправьте письмо на info@moodipic.app с темой: «Удалить мой аккаунт Moodpic».\n- Укажите email, привязанный к аккаунту. Мы можем запросить дополнительное подтверждение личности для безопасности.',
      'cs': '',
      'ru': '',
    },
    'jp0zopzq': {
      'en': 'Что будет удалено',
      'cs': '',
      'ru': '',
    },
    'd6ir23xa': {
      'en':
          '- Профиль аккаунта (имя, отображаемое имя, адрес электронной почты).\n- Контент, созданный пользователем: фотографии, видео, галереи, мудборды, подписи и теги.\n- Метаданные аккаунта: настройки, избранное, история поиска и прочие данные, привязанные к аккаунту.\n- Поля профиля и аватар, хранящиеся в Moodpic.',
      'cs': '',
      'ru': '',
    },
    'epwujtg8': {
      'en': 'Что будет сохранено (и почему)',
      'cs': '',
      'ru': '',
    },
    'sun2qk6h': {
      'en':
          '- Записи о покупках и финансовые данные, необходимые для бухгалтерии и соответствия требованиям закона (хранятся до 24 месяцев).\n- Агрегированные и обезличенные аналитические данные, которые нельзя использовать для идентификации пользователя.\n- Информация, которую мы обязаны хранить по закону.',
      'cs': '',
      'ru': '',
    },
    '5z52ewz4': {
      'en': 'Сроки обработки и хранения',
      'cs': '',
      'ru': '',
    },
    '26a1opar': {
      'en':
          '- Мы подтвердим получение запроса по электронной почте в течение 3 рабочих дней.\n- Полное удаление аккаунта и основных данных будет завершено в течение 30 дней после подтверждения.\n- Финансовые/платёжные записи сохраняются до 24 месяцев в соответствии с требованиями учета.',
      'cs': '',
      'ru': '',
    },
    'qd2vna08': {
      'en': 'Частичное удаление',
      'cs': '',
      'ru': '',
    },
    '9q06zmzt': {
      'en':
          '- Если вы хотите удалить только часть данных (например, конкретные фотографии или галерею), удалите их в приложении (откройте элемент → Удалить) или отправьте запрос на info@moodipic.app с темой «Удалить мои медиа» и укажите, какие именно данные удалить.',
      'cs': '',
      'ru': '',
    },
    'wky7ni8h': {
      'en': 'Проверка и вопросы',
      'cs': '',
      'ru': '',
    },
    'qyq6rm6b': {
      'en':
          '- После удаления мы отправим подтверждение на ваш email (если он указан в аккаунте).\n- По вопросам обращайтесь на info@moodipic.app.',
      'cs': '',
      'ru': '',
    },
    'vpklvcok': {
      'en': '©',
      'cs': '',
      'ru': '',
    },
    'b7mut1bf': {
      'en': '2025 ',
      'cs': '',
      'ru': '',
    },
    'w2536sfl': {
      'en': 'Все права защищены ',
      'cs': '',
      'ru': '',
    },
    'rqqzpfhc': {
      'en': 'Moodpic',
      'cs': '',
      'ru': '',
    },
    'lufn20nm': {
      'en': '®',
      'cs': '',
      'ru': '',
    },
    'ya5rdq0v': {
      'en': 'Home',
      'cs': '',
      'ru': '',
    },
  },
  // PrivacyCopy
  {
    '9k9xd2ta': {
      'en': 'Главная',
      'cs': '',
      'ru': '',
    },
    '61ldhhsq': {
      'en': 'Мудборд демо',
      'cs': '',
      'ru': '',
    },
    'ckit3gzr': {
      'en': 'Скачать',
      'cs': '',
      'ru': '',
    },
    '7udx7idq': {
      'en': 'Политика конфиденциальности',
      'cs': '',
      'ru': '',
    },
    'ecbtzhgb': {
      'en': '©',
      'cs': '',
      'ru': '',
    },
    'bbo1t924': {
      'en': '2025 ',
      'cs': '',
      'ru': '',
    },
    '7nfjyyyh': {
      'en': 'Все права защищены ',
      'cs': '',
      'ru': '',
    },
    '8nglzw2g': {
      'en': 'Moodpic',
      'cs': '',
      'ru': '',
    },
    '5zwdhntl': {
      'en': '®',
      'cs': '',
      'ru': '',
    },
    '4p2y7j9e': {
      'en': 'Home',
      'cs': '',
      'ru': '',
    },
  },
  // TermsCopy
  {
    'j20jctey': {
      'en': 'Главная',
      'cs': '',
      'ru': '',
    },
    '4nibhu6t': {
      'en': 'Мудборд демо',
      'cs': '',
      'ru': '',
    },
    'lt39ppfd': {
      'en': 'Скачать',
      'cs': '',
      'ru': '',
    },
    'hymtatau': {
      'en': 'Условия и положения',
      'cs': '',
      'ru': '',
    },
    'iv97z876': {
      'en': 'Дата вступления в силу: 20.7.2025',
      'cs': '',
      'ru': '',
    },
    'fgry3ss9': {
      'en':
          'Добро пожаловать в Moodpic.app. Настоящие Условия использования («Условия») регулируют ваш доступ и использование нашего мобильного приложения (далее «Приложение») и нашего веб-сайта (далее «Сайт»), предоставляемых Евгенией Кобзевой («мы», «нас», «наш»). Используя Приложение или Сайт, вы подтверждаете, что прочитали, поняли и соглашаетесь соблюдать настоящие Условия. Если вы не согласны с какой-либо частью настоящих Условий, вы не должны использовать Приложение или Сайт.\n\nМы находимся в Чешской Республике. Эти Условия составлены с учетом европейских стандартов для цифровых услуг.',
      'cs': '',
      'ru': '',
    },
    'c17lokuu': {
      'en': '1. Согласие с Условиями',
      'cs': '',
      'ru': '',
    },
    'pk15coiy': {
      'en':
          'Получая доступ к Приложению или Сайту и используя их, вы подтверждаете, что прочитали, поняли и соглашаетесь соблюдать настоящие Условия, а также нашу Политику конфиденциальности. Если вы не согласны со всеми настоящими Условиями, вам прямо запрещается использовать Приложение и Сайт, и вы должны немедленно прекратить их использование.',
      'cs': '',
      'ru': '',
    },
    '6ow97pfp': {
      'en': '2. Изменения Условий',
      'cs': '',
      'ru': '',
    },
    '12cnf8aq': {
      'en':
          'Мы оставляем за собой право по нашему усмотрению вносить изменения или модификации в настоящие Условия в любое время и по любой причине. Мы уведомим вас о любых изменениях, обновив дату «Дата вступления в силу» настоящих Условий. Вы отказываетесь от любого права получать конкретное уведомление о каждом таком изменении. Вы обязаны периодически просматривать настоящие Условия, чтобы быть в курсе обновлений. Ваше дальнейшее использование Приложения или Сайта после даты публикации пересмотренных Условий будет означать ваше согласие с такими изменениями.',
      'cs': '',
      'ru': '',
    },
    '3wh8g0ha': {
      'en': '3. Пользователи Приложения и Сайта',
      'cs': '',
      'ru': '',
    },
    'oj1cogk2': {
      'en':
          'Приложение и Сайт предназначены для пользователей, достигших возраста 16 лет. Если вам меньше 16 лет, вы не можете использовать Приложение или Сайт. Если вы являетесь родителем или опекуном несовершеннолетнего, использующего Приложение или Сайт, вы соглашаетесь нести полную ответственность за онлайн-поведение такого несовершеннолетнего, контроль доступа к Приложению или Сайту и его использование, а также за последствия любого неправомерного использования.',
      'cs': '',
      'ru': '',
    },
    'obzust3r': {
      'en': '4. Интеллектуальная собственность',
      'cs': '',
      'ru': '',
    },
    'lfzqcnij': {
      'en':
          'Если не указано иное, Приложение и Сайт, включая весь исходный код, базы данных, функциональность, программное обеспечение, дизайн веб-сайтов, аудио, видео, текст, фотографии и графику (далее «Контент»), а также товарные знаки, знаки обслуживания и логотипы, содержащиеся в них (далее «Знаки»), являются нашей собственностью и контролируются нами или лицензированы нами. Они защищены законами об авторском праве и товарных знаках, а также различными другими правами интеллектуальной собственности.',
      'cs': '',
      'ru': '',
    },
    'oj6lftp6': {
      'en':
          'Предоставляется личная, непередаваемая, неисключительная, отзывная лицензия на доступ и использование Приложения/Сайта исключительно для ваших личных, некоммерческих целей. Все права, явно не предоставленные вам в отношении Приложения/Сайта, Контента и Знаков, защищены.',
      'cs': '',
      'ru': '',
    },
    '6fmlxf7b': {
      'en': '5. Представления пользователя',
      'cs': '',
      'ru': '',
    },
    'ofdd05nk': {
      'en':
          'Используя Приложение или Сайт, вы заявляете и гарантируете, что: \na) вся предоставленная вами регистрационная информация будет правдивой, точной, актуальной и полной;\nb) вы будете поддерживать точность такой информации и своевременно обновлять такую регистрационную информацию по мере необходимости; \nc) вы обладаете правоспособностью и соглашаетесь соблюдать настоящие Условия;\nd) вы не будете получать доступ к Приложению или Сайту с помощью автоматизированных или нечеловеческих средств, будь то бот, скрипт или иным образом;\ne) вы не будете использовать Приложение или Сайт для каких-либо незаконных или несанкционированных целей;\nf) ваше использование Приложения или Сайта не нарушит никаких применимых законов или нормативных актов.',
      'cs': '',
      'ru': '',
    },
    'wj47ycgi': {
      'en': '6. Пользовательский контент',
      'cs': '',
      'ru': '',
    },
    'wve09rg3': {
      'en':
          'Вы понимаете, что весь Пользовательский контент, который вы публикуете, передаете или иным образом делаете доступным в Приложении или на Сайте, является вашей исключительной ответственностью. Вы соглашаетесь, что вы будете единолично ответственны за любые убытки или ущерб, связанные с Пользовательским контентом, который вы сделаете доступным.',
      'cs': '',
      'ru': '',
    },
    'qflzj1q5': {
      'en':
          'Вы подтверждаете и гарантируете, что:\na) вы либо являетесь единственным и исключительным владельцем всего Пользовательского контента, либо у вас есть все права, лицензии, согласия и разрешения, необходимые для использования и разрешения нам использования такого Пользовательского контента любым способом, разрешенным настоящими Условиями;\nb) ни Пользовательский контент, ни ваше размещение, загрузка, публикация, отправка или передача Пользовательского контента, ни использование Пользовательского контента нами (или любой его части) не будут нарушать, незаконно присваивать или нарушать патент, авторское право, товарный знак, коммерческую тайну, моральные права или другие права собственности или интеллектуальной собственности третьих лиц, или права на публичное использование или конфиденциальность, или приводить к нарушению любого применимого закона или нормативного акта.',
      'cs': '',
      'ru': '',
    },
    '0ezofnhs': {
      'en':
          'Вы предоставляете нам неисключительную, безвозмездную, передаваемую, сублицензируемую, всемирную лицензию на использование, хранение, копирование, изменение, создание производных работ, распространение, публикацию, передачу, трансляцию, публичное исполнение и публичную демонстрацию Пользовательского контента во всех форматах и на всех каналах распространения, известных сейчас или разработанных позже, для целей эксплуатации, продвижения и улучшения Приложения и Сайта.',
      'cs': '',
      'ru': '',
    },
    'hh3scb29': {
      'en': '7. Запрещенная деятельность',
      'cs': '',
      'ru': '',
    },
    'y5mgzr6r': {
      'en':
          'Вы не можете получать доступ к Приложению или Сайту или использовать их для каких-либо иных целей, кроме тех, для которых мы их предоставляем. Приложение и Сайт не могут использоваться в связи с какими-либо коммерческими проектами, кроме тех, которые специально одобрены или утверждены нами.',
      'cs': '',
      'ru': '',
    },
    'yllchr4v': {
      'en':
          'В качестве пользователя Приложения или Сайта вы соглашаетесь не:\n\nСистематически извлекать данные или другой контент из Приложения или Сайта для создания или компиляции, прямо или косвенно, коллекции, компиляции, базы данных или каталога без письменного разрешения от нас.\n\nОсуществлять несанкционированное использование Приложения или Сайта, включая сбор имен пользователей и/или адресов электронной почты пользователей с помощью электронных или других средств с целью рассылки нежелательной почты.\n\nИспользовать Приложение или Сайт для рекламы или предложения продажи товаров и услуг.\n\nОбходить, отключать или иным образом вмешиваться в функции, связанные с безопасностью Приложения или Сайта, включая функции, которые предотвращают или ограничивают использование или копирование любого Контента или обеспечивают соблюдение ограничений на использование Приложения и/\nили Контента.\n\nУчаствовать в несанкционированном создании фреймов или ссылок на Приложение или Сайт.\n\nВмешиваться, нарушать или создавать чрезмерную нагрузку на Приложение или Сайт, или сети или службы, подключенные к Приложению или Сайту.\n\nКопировать или адаптировать программное обеспечение Приложения или Сайта, включая, помимо прочего, Flash, PHP, HTML, JavaScript или другой код.\n\nДекодировать, декомпилировать, дизассемблировать или вскрывать любую часть программного обеспечения, составляющего Приложение или Сайт.\n\nИспользовать Приложение или Сайт в любой попытке конкурировать с нами или иным образом использовать Контент для любых коммерческих целей.',
      'cs': '',
      'ru': '',
    },
    'u0xo6nnj': {
      'en': '8. Сторонние веб-сайты и контент',
      'cs': '',
      'ru': '',
    },
    'kudpfgv0': {
      'en':
          'Приложение и Сайт могут содержать ссылки на другие веб-сайты («Сторонние веб-сайты»), а также статьи, фотографии, текст, графику, изображения, дизайн, музыку, звук, видео, информацию, программное обеспечение и другой контент, принадлежащий или исходящий от третьих лиц («Сторонний контент»). Мы не исследуем, не отслеживаем и не проверяем Сторонние веб-сайты и Сторонний контент на точность, полноту или надёжность, и мы не несём ответственности за какие-либо Сторонние веб-сайты, доступ к которым осуществляется через Приложение или Сайт, или за любой Сторонний контент, опубликованный в Приложении, на Сайте, или доступный через них. Вы используете Сторонние веб-сайты и Сторонний контент на свой страх и риск, и вам следует ознакомиться с применимыми условиями и политиками, включая политику конфиденциальности, любого веб-сайта, на который вы переходите из Приложения или Сайта.',
      'cs': '',
      'ru': '',
    },
    'iz3rt4xk': {
      'en': '9. Управление Приложением и Сайтом',
      'cs': '',
      'ru': '',
    },
    'v441j2pc': {
      'en':
          'Мы оставляем за собой право, но не обязанность: \na) отслеживать Приложение и Сайт на предмет нарушений настоящих Условий;\nb) предпринимать соответствующие юридические действия против любого, кто по нашему единоличному усмотрению нарушает закон или настоящие Условия, включая, помимо прочего, сообщение о таком пользователе правоохранительным органам;\nc) по нашему единоличному усмотрению и без ограничений отказать, ограничить доступ, ограничить доступность или отключить (в той мере, в какой это технологически осуществимо) любой из ваших вкладов или любую их часть;\nd) по нашему единоличному усмотрению и без ограничений, уведомления или ответственности удалить из Приложения и Сайта или иным образом отключить все файлы и контент, которые имеют чрезмерный размер или каким-либо образом обременительны для наших систем;\ne) иным образом управлять Приложением и Сайтом способом, предназначенным для защиты наших прав и собственности и облегчения надлежащего функционирования Приложения и Сайта.',
      'cs': '',
      'ru': '',
    },
    '6qxha9bi': {
      'en': '10. Политика конфиденциальности',
      'cs': '',
      'ru': '',
    },
    'v6p4fkzz': {
      'en':
          'Мы заботимся о конфиденциальности данных и безопасности. Пожалуйста, ознакомьтесь с нашей Политикой конфиденциальности. Используя Приложение или Сайт, вы соглашаетесь соблюдать нашу Политику конфиденциальности, которая включена в настоящие Условия посредством ссылки.',
      'cs': '',
      'ru': '',
    },
    'mhf0qr5w': {
      'en': '11. Срок действия и прекращение действия',
      'cs': '',
      'ru': '',
    },
    'll8rm3zq': {
      'en':
          'Настоящие Условия остаются в полной силе до тех пор, пока вы используете Приложение или Сайт. БЕЗ ОГРАНИЧЕНИЯ КАКИХ-ЛИБО ДРУГИХ ПОЛОЖЕНИЙ НАСТОЯЩИХ УСЛОВИЙ, МЫ ОСТАВЛЯЕМ ЗА СОБОЙ ПРАВО ПО НАШЕМУ ЕДИНОЛИЧНОМУ УСМОТРЕНИЮ И БЕЗ УВЕДОМЛЕНИЯ ИЛИ ОТВЕТСТВЕННОСТИ ОТКАЗАТЬ В ДОСТУПЕ И ИСПОЛЬЗОВАНИИ ПРИЛОЖЕНИЯ И САЙТА (ВКЛЮЧАЯ БЛОКИРОВКУ ОПРЕДЕЛЕННЫХ IP-АДРЕСОВ) ЛЮБОМУ ЛИЦУ ПО ЛЮБОЙ ПРИЧИНЕ ИЛИ БЕЗ ПРИЧИНЫ, ВКЛЮЧАЯ, ПОМИМО ПРОЧЕГО, НАРУШЕНИЕ ЛЮБОГО ПОЛОЖЕНИЯ ИЛИ ЗАВЕРЕНИЯ, СОДЕРЖАЩЕГОСЯ В НАСТОЯЩИХ УСЛОВИЯХ ИЛИ В ЛЮБОМ ПРИМЕНИМОМ ЗАКОНЕ ИЛИ НОРМАТИВНОМ АКТЕ. МЫ МОЖЕМ ПРЕКРАТИТЬ ВАШЕ ИСПОЛЬЗОВАНИЕ ИЛИ УЧАСТИЕ В ПРИЛОЖЕНИИ И САЙТЕ ИЛИ УДАЛИТЬ ЛЮБОЙ КОНТЕНТ ИЛИ ИНФОРМАЦИЮ, КОТОРЫЕ ВЫ ОПУБЛИКОВАЛИ, В ЛЮБОЕ ВРЕМЯ, БЕЗ ПРЕДУПРЕЖДЕНИЯ, ПО НАШЕМУ ЕДИНОЛИЧНОМУ УСМОТРЕНИЮ.',
      'cs': '',
      'ru': '',
    },
    'emkz8t9k': {
      'en':
          'Если мы прекратим или приостановим действие вашей учётной записи по какой-либо причине, вам запрещается регистрировать и создавать новую учётную запись под вашим именем, вымышленным именем или именем любой третьей стороны, даже если вы можете действовать от имени третьей стороны. В дополнение к прекращению или приостановлению действия вашей учётной записи, мы оставляем за собой право предпринять соответствующие юридические действия, включая, помимо прочего, гражданские, уголовные и судебные иски.',
      'cs': '',
      'ru': '',
    },
    'iycblnp6': {
      'en': '12. Отказ от гарантий',
      'cs': '',
      'ru': '',
    },
    's434xy82': {
      'en':
          'ПРИЛОЖЕНИЕ И САЙТ ПРЕДОСТАВЛЯЮТСЯ ВАМ НА УСЛОВИЯХ «КАК ЕСТЬ» И «КАК ДОСТУПНО». В МАКСИМАЛЬНОЙ СТЕПЕНИ, РАЗРЕШЕННОЙ ЗАКОНОМ, МЫ ОТКАЗЫВАЕМСЯ ОТ ВСЕХ ГАРАНТИЙ, ЯВНЫХ ИЛИ ПОДРАЗУМЕВАЕМЫХ, В СВЯЗИ С ПРИЛОЖЕНИЕМ И САЙТОМ И ВАШИМ ИСПОЛЬЗОВАНИЕМ, ВКЛЮЧАЯ, ПОМИМО ПРОЧЕГО, ПОДРАЗУМЕВАЕМЫЕ ГАРАНТИИ КОММЕРЧЕСКОЙ ЦЕННОСТИ, ПРИГОДНОСТИ ДЛЯ ОПРЕДЕЛЕННОЙ ЦЕЛИ И ОТСУТСТВИЯ НАРУШЕНИЙ. МЫ НЕ ДАЕМ НИКАКИХ ГАРАНТИЙ ИЛИ ЗАВЕРЕНИЙ ОТНОСИТЕЛЬНО ТОЧНОСТИ ИЛИ ПОЛНОТЫ КОНТЕНТА ПРИЛОЖЕНИЯ ИЛИ САЙТА ИЛИ КОНТЕНТА ЛЮБЫХ ВЕБ-САЙТОВ, СВЯЗАННЫХ С ПРИЛОЖЕНИЕМ ИЛИ САЙТОМ, И МЫ НЕ БУДЕМ НЕСТИ ОТВЕТСТВЕННОСТЬ ЗА ЛЮБЫЕ (1) ОШИБКИ, ОШИБКИ ИЛИ НЕТОЧНОСТИ КОНТЕНТА И МАТЕРИАЛОВ, (2) ЛЮБОЙ ВРЕД ЛИЧНОСТИ ИЛИ ИМУЩЕСТВУ, ЛЮБОГО ХАРАКТЕРА, ВЫЗВАННЫЙ ВАШИМ ДОСТУПОМ К ПРИЛОЖЕНИЮ И САЙТУ И ИСПОЛЬЗОВАНИЕМ, (3) ЛЮБОЙ НЕСАНКЦИОНИРОВАННЫЙ ДОСТУП ИЛИ ИСПОЛЬЗОВАНИЕ НАШИХ ЗАЩИЩЕННЫХ СЕРВЕРОВ И/ИЛИ ЛЮБОЙ И ВСЕЙ ЛИЧНОЙ ИНФОРМАЦИИ И/ИЛИ ФИНАНСОВОЙ ИНФОРМАЦИИ, ХРАНЯЩЕЙСЯ НА НИХ, (4) ЛЮБОЕ ПРЕРЫВАНИЕ ИЛИ ПРЕКРАЩЕНИЕ ПЕРЕДАЧИ НА ПРИЛОЖЕНИЕ ИЛИ С САЙТА, (5) ЛЮБЫЕ ОШИБКИ, ВИРУСЫ, ТРОЯНСКИЕ КОНИ ИЛИ ПОДОБНЫЕ ВЕЩИ, КОТОРЫЕ МОГУТ БЫТЬ ПЕРЕДАНЫ ЧЕРЕЗ ПРИЛОЖЕНИЕ ИЛИ САЙТ ЛЮБОЙ ТРЕТЬЕЙ СТОРОНОЙ, И/ИЛИ (6) ЛЮБЫЕ ОШИБКИ ИЛИ УПУЩЕНИЯ В ЛЮБОМ КОНТЕНТЕ И МАТЕРИАЛАХ ИЛИ ЗА ЛЮБЫЕ УБЫТКИ ИЛИ УЩЕРБ ЛЮБОГО РОДА, ПОНЕСЕННЫЕ В РЕЗУЛЬТАТЕ ИСПОЛЬЗОВАНИЯ ЛЮБОГО КОНТЕНТА, ОПУБЛИКОВАННОГО, ПЕРЕДАННОГО ИЛИ ИНЫМ ОБРАЗОМ ДОСТУПНОГО ЧЕРЕЗ ПРИЛОЖЕНИЕ ИЛИ САЙТ.',
      'cs': '',
      'ru': '',
    },
    'nt52mx5d': {
      'en': '13. Ограничение ответственности',
      'cs': '',
      'ru': '',
    },
    'ie7epyvo': {
      'en':
          'НИ ПРИ КАКИХ ОБСТОЯТЕЛЬСТВАХ МЫ ИЛИ НАШИ ДИРЕКТОРЫ, СОТРУДНИКИ ИЛИ АГЕНТЫ НЕ БУДЕМ НЕСТИ ОТВЕТСТВЕННОСТЬ ПЕРЕД ВАМИ ИЛИ ЛЮБОЙ ТРЕТЬЕЙ СТОРОНОЙ ЗА ЛЮБОЙ ПРЯМОЙ, КОСВЕННЫЙ, КОСВЕННЫЙ, ПОБОЧНЫЙ, СПЕЦИАЛЬНЫЙ ИЛИ КАРАТЕЛЬНЫЙ УЩЕРБ, ВКЛЮЧАЯ УПУЩЕННУЮ ПРИБЫЛЬ, ПОТЕРЮ ДОХОДА, ПОТЕРЮ ДАННЫХ ИЛИ ДРУГИЕ УБЫТКИ, ВОЗНИКАЮЩИЕ ИЗ ВАШЕГО ИСПОЛЬЗОВАНИЯ ПРИЛОЖЕНИЯ И САЙТА, ДАЖЕ ЕСЛИ МЫ БЫЛИ УВЕДОМЛЕНЫ О ВОЗМОЖНОСТИ ТАКОГО УЩЕРБА. НЕСМОТРЯ НА ПРОТИВОПОЛОЖНЫЕ ПОЛОЖЕНИЯ, СОДЕРЖАЩИЕСЯ В НАСТОЯЩЕМ ДОКУМЕНТЕ, НАША ОТВЕТСТВЕННОСТЬ ПЕРЕД ВАМИ ПО ЛЮБОЙ ПРИЧИНЕ И НЕЗАВИСИМО ОТ ФОРМЫ ИСКА ВСЕГДА БУДЕТ ОГРАНИЧЕНА СУММОЙ 25 евро ИЛИ СУММОЙ, КОТОРУЮ ВЫ ЗАПЛАТИЛИ НАМ ЗА УСЛУГИ ЗА ПОСЛЕДНИЕ ШЕСТЬ (6) МЕСЯЦЕВ ДО ЛЮБОГО ПРИЧИНЕНИЯ ВРЕДА, В ЗАВИСИМОСТИ ОТ ТОГО, КАКАЯ СУММА БОЛЬШЕ. НЕКОТОРЫЕ ЗАКОНЫ ШТАТОВ НЕ ДОПУСКАЮТ ОГРАНИЧЕНИЙ ПОДРАЗУМЕВАЕМЫХ ГАРАНТИЙ ИЛИ ИСКЛЮЧЕНИЯ ИЛИ ОГРАНИЧЕНИЯ ОПРЕДЕЛЕННЫХ УБЫТКОВ. ЕСЛИ ЭТИ ЗАКОНЫ ПРИМЕНЯЮТСЯ К ВАМ, НЕКОТОРЫЕ ИЛИ ВСЕ ВЫШЕУКАЗАННЫЕ ОТКАЗЫ ОТ ОТВЕТСТВЕННОСТИ ИЛИ ОГРАНИЧЕНИЯ МОГУТ НЕ ПРИМЕНЯТЬСЯ К ВАМ, И ВЫ МОЖЕТЕ ИМЕТЬ ДОПОЛНИТЕЛЬНЫЕ ПРАВА.',
      'cs': '',
      'ru': '',
    },
    'x5wjuo24': {
      'en': '14. Возмещение ущерба',
      'cs': '',
      'ru': '',
    },
    '1vpsb8ur': {
      'en':
          'Вы соглашаетесь защищать, возмещать ущерб и ограждать нас, включая наших дочерних компаний, аффилированных лиц и всех наших соответствующих должностных лиц, агентов, партнеров и сотрудников, от любых потерь, ущерба, ответственности, претензий или требований, включая разумные гонорары адвокатов и расходы, предъявленные любой третьей стороной в связи с:\na) использованием вами Приложения и Сайта;\nb) нарушением настоящих Условий;\nc) любым нарушением ваших заявлений и гарантий, изложенных в настоящих Условиях;\nd) вашим нарушением прав третьей стороны, включая, помимо прочего, права интеллектуальной собственности; или\ne) любым явно вредоносным действием в отношении любого другого пользователя Приложения или Сайта, с которым вы связались через Приложение или Сайт. \n\nНесмотря на вышеизложенное, мы оставляем за собой право за ваш счет взять на себя исключительную защиту и контроль над любым вопросом, по которому вы обязаны возместить нам ущерб, и вы соглашаетесь сотрудничать с нашей защитой таких претензий. Мы приложим разумные усилия, чтобы уведомить вас о любой такой претензии, действии или разбирательстве, на которое распространяется это возмещение, как только узнаем о нем.',
      'cs': '',
      'ru': '',
    },
    '5iu6itss': {
      'en': '15. Регулирующее законодательство и разрешение споров',
      'cs': '',
      'ru': '',
    },
    'u4b6ahzw': {
      'en':
          'Настоящие Условия регулируются и толкуются в соответствии с законодательством Чешской Республики, без учета её коллизионных норм. Любой спор, возникающий из или в связи с настоящими Условиями, будет рассматриваться в судах Чешской Республики.',
      'cs': '',
      'ru': '',
    },
    '3x5190rm': {
      'en': '16. Специальные условия для пользователей Apple App Store',
      'cs': '',
      'ru': '',
    },
    'wqtp8vjj': {
      'en':
          'Если вы загрузили Приложение из Apple App Store, применяются следующие дополнительные условия:',
      'cs': '',
      'ru': '',
    },
    'yww1gpse': {
      'en': '16.1. Подтверждение',
      'cs': '',
      'ru': '',
    },
    '1anbntku': {
      'en':
          'Вы подтверждаете, что настоящие Условия заключены между вами и владельцем приложения Ievgeniia Kobzeva (Moodpic.app), а не с Apple Inc. («Apple»). Ievgeniia Kobzeva, а не Apple, несёт единоличную ответственность за Приложение и его содержимое.',
      'cs': '',
      'ru': '',
    },
    'kxs4vjkz': {
      'en': '16.2. Объём лицензии',
      'cs': '',
      'ru': '',
    },
    'prrbzut6': {
      'en':
          'Лицензия, предоставленная вам для использования Приложения, ограничена непередаваемой лицензией на использование Приложения на любых устройствах с брендом Apple, которыми вы владеете или управляете, и в соответствии с Правилами использования, изложенными в Условиях предоставления услуг Apple Media Services. Такое Приложение не может быть доступно и не может  использоваться другими учётными записями, связанными с покупателем через Семейный доступ или корпоративные закупки.',
      'cs': '',
      'ru': '',
    },
    'mklnou7l': {
      'en': '16.3. Техническое обслуживание и поддержка',
      'cs': '',
      'ru': '',
    },
    'ntaqwgcs': {
      'en':
          'Мы несём единоличную ответственность за предоставление любых услуг по техническому обслуживанию и поддержке в отношении Приложения, как указано в настоящих Условиях или как требуется применимым законодательством. Вы подтверждаете, что Apple не имеет никаких обязательств по предоставлению каких-либо услуг по техническому обслуживанию и поддержке в отношении Приложения.',
      'cs': '',
      'ru': '',
    },
    'wavo1oj3': {
      'en': '16.4. Гарантии',
      'cs': '',
      'ru': '',
    },
    'c54gf5vp': {
      'en':
          'Мы несём единоличную ответственность за любые гарантии на продукт, будь то явные или подразумеваемые законом, в той степени, в которой они не были эффективно отклонены. В случае, если Приложение не соответствует какой-либо применимой гарантии, вы можете уведомить Apple, и Apple вернёт вам покупную цену Приложения. В максимальной степени, разрешенной применимым законодательством, Apple не будет иметь никаких других гарантийных обязательств в отношении Приложения, и любые другие претензии, убытки, обязательства, ущерб, расходы или издержки, связанные с любым несоблюдением какой-либо гарантии, будут нашей единоличной ответственностью.',
      'cs': '',
      'ru': '',
    },
    '8ux96mc1': {
      'en': '16.5. Претензии по продукту',
      'cs': '',
      'ru': '',
    },
    'euvgwv8j': {
      'en':
          'Вы и мы подтверждаем, что мы, а не Apple, несём ответственность за рассмотрение любых претензий с вашей стороны или любой третьей стороны, касающихся Приложения или вашего владения и/или использования Приложения, включая, но не ограничиваясь: (i) претензиями об ответственности за качество продукции; (ii) любыми претензиями о том, что Приложение не соответствует каким-либо применимым юридическим или нормативным требованиям; и (iii) претензиями, возникающими в соответствии с законодательством о защите прав потребителей, конфиденциальности или аналогичным законодательством.',
      'cs': '',
      'ru': '',
    },
    'n0s075uu': {
      'en': '16.6. Права интеллектуальной собственности',
      'cs': '',
      'ru': '',
    },
    'x9qdxkdc': {
      'en':
          'Вы и мы подтверждаем, что в случае любой претензии третьей стороны о том, что Приложение или ваше владение и использование Приложения нарушает права интеллектуальной собственности этой третьей стороны, мы, а не Apple, будем нести единоличную ответственность за расследование, защиту, урегулирование и выполнение любой такой претензии о нарушении прав интеллектуальной собственности.',
      'cs': '',
      'ru': '',
    },
    '3g5dhgbz': {
      'en': '16.7. Юридическое соответствие',
      'cs': '',
      'ru': '',
    },
    '6frd5ite': {
      'en':
          'Вы заявляете и гарантируете, что: (i) вы не находитесь в стране, на которую распространяется эмбарго правительства США или которая была обозначена правительством США как страна, «поддерживающая терроризм»; и (ii) вы не включены ни в какой список запрещённых или ограниченных сторон правительства США.',
      'cs': '',
      'ru': '',
    },
    'uezwli62': {
      'en': '16.8. Условия соглашения третьих сторон',
      'cs': '',
      'ru': '',
    },
    '3l8e20tn': {
      'en':
          'Вы должны соблюдать применимые условия соглашений третьих сторон при использовании Приложения, например, если у вас есть приложение VoIP, вы не должны нарушать условия вашего соглашения о беспроводной передаче данных при использовании Приложения.',
      'cs': '',
      'ru': '',
    },
    'sp691gdn': {
      'en': '16.9. Выгодоприобретатель третьей стороны',
      'cs': '',
      'ru': '',
    },
    'b3aezbfa': {
      'en':
          'Вы и мы признаём и соглашаемся, что Apple и дочерние компании Apple являются сторонними выгодоприобретателями настоящих Условий, и что после вашего принятия условий настоящих Условий Apple будет иметь право (и будет считаться, что она приняла это право) обеспечивать соблюдение настоящих Условий в отношении вас в качестве стороннего выгодоприобретателя.',
      'cs': '',
      'ru': '',
    },
    'cfqrs5il': {
      'en': '17. Разное',
      'cs': '',
      'ru': '',
    },
    'oe68u94q': {
      'en':
          'Настоящие Условия и любые политики или операционные правила, опубликованные нами в Приложении или на Сайте, составляют полное соглашение и взаимопонимание между вами и нами. Наша неспособность реализовать или принудить к строгому соблюдению любого права или положения настоящих Условий не означает отказ от такого права или положения. Настоящие Условия действуют в максимально допустимой степени, разрешенной законом. Мы можем передать любые или все наши права и обязанности любому третьему лицу в любое время. Мы не несем ответственности за любые убытки, ущерб, задержки или бездействие, вызванные какой-либо причиной, находящейся вне нашего разумного контроля. Если какое-либо положение или часть положения настоящих Условий будет признано незаконным, недействительным или неисполнимым, это положение или часть положения считается отделимым от настоящих Условий и не влияет на действительность и применимость любых остальных положений. В результате использования Приложения или Сайта между вами и нами не возникают отношения совместного предприятия, партнерства, трудоустройства или агентства. Вы соглашаетесь, что настоящие Условия не будут толковаться против нас на основании их составления. Вы настоящим отказываетесь от любых и всех возражений, которые могут возникнуть у вас в связи с электронной формой настоящих Условий и отсутствием подписи сторон для выполнения настоящих Условий.',
      'cs': '',
      'ru': '',
    },
    'h1lb295h': {
      'en': '18. Свяжитесь с нами',
      'cs': '',
      'ru': '',
    },
    '6pyfx29o': {
      'en':
          'Если у вас есть вопросы или комментарии относительно настоящих Условий, пожалуйста, свяжитесь с нами по адресу: info@moodpic.app',
      'cs': '',
      'ru': '',
    },
    '44c3fb1y': {
      'en': '©',
      'cs': '',
      'ru': '',
    },
    'y1c26pll': {
      'en': '2025 ',
      'cs': '',
      'ru': '',
    },
    '5xwkamf3': {
      'en': 'Все права защищены ',
      'cs': '',
      'ru': '',
    },
    'bth1c1tx': {
      'en': 'Moodpic',
      'cs': '',
      'ru': '',
    },
    'nghx59ok': {
      'en': '®',
      'cs': '',
      'ru': '',
    },
    'dcwxsswx': {
      'en': 'Home',
      'cs': '',
      'ru': '',
    },
  },
  // LabelV2
  {
    'icjclalj': {
      'en': 'Visual planner for Photo & Video Pros',
      'cs': '',
      'ru': '',
    },
  },
  // MoodBoardPreviewComp
  {
    'ed6pa99x': {
      'en': 'Moodboard preview',
      'cs': 'Náhled moodboardu',
      'ru': 'Обзор мудборда',
    },
  },
  // Miscellaneous
  {
    '7wjydo97': {
      'en': '',
      'cs': '',
      'ru': '',
    },
    'bez371f2': {
      'en': '',
      'cs': '',
      'ru': '',
    },
    'joweck9c': {
      'en': '',
      'cs': '',
      'ru': '',
    },
    'jqvoa8fa': {
      'en': '',
      'cs': '',
      'ru': '',
    },
    '2pig1fcn': {
      'en': '',
      'cs': '',
      'ru': '',
    },
    'g8xuv96l': {
      'en': '',
      'cs': '',
      'ru': '',
    },
    '80gumyou': {
      'en': '',
      'cs': '',
      'ru': '',
    },
    'p8v36wuj': {
      'en': '',
      'cs': '',
      'ru': '',
    },
    't88pvwno': {
      'en': '',
      'cs': '',
      'ru': '',
    },
    '00kb00a8': {
      'en': '',
      'cs': '',
      'ru': '',
    },
    'sjkfcs6x': {
      'en': '',
      'cs': '',
      'ru': '',
    },
    'itzb1inl': {
      'en': '',
      'cs': '',
      'ru': '',
    },
    '8kc6lfe6': {
      'en': '',
      'cs': '',
      'ru': '',
    },
    'w48qu09k': {
      'en': '',
      'cs': '',
      'ru': '',
    },
    'vf2g2mat': {
      'en': '',
      'cs': '',
      'ru': '',
    },
    'frm7rbjt': {
      'en': '',
      'cs': '',
      'ru': '',
    },
    '6d41iy4z': {
      'en': '',
      'cs': '',
      'ru': '',
    },
    '46ih5yzu': {
      'en': '',
      'cs': '',
      'ru': '',
    },
    'vf6yrqaf': {
      'en': '',
      'cs': '',
      'ru': '',
    },
    'eltq6irm': {
      'en': '',
      'cs': '',
      'ru': '',
    },
    '7e6hcigf': {
      'en': '',
      'cs': '',
      'ru': '',
    },
    'ffjwcy7u': {
      'en': '',
      'cs': '',
      'ru': '',
    },
    'x8yp768u': {
      'en': '',
      'cs': '',
      'ru': '',
    },
    'facbxz5g': {
      'en': '',
      'cs': '',
      'ru': '',
    },
    'il194hfp': {
      'en': '',
      'cs': '',
      'ru': '',
    },
  },
].reduce((a, b) => a..addAll(b));
