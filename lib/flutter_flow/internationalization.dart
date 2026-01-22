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

  static List<String> languages() => ['ru', 'en', 'cs'];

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
    String? ruText = '',
    String? enText = '',
    String? csText = '',
  }) =>
      [ruText, enText, csText][languageIndex] ?? '';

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
  // Moodpic
  {
    'hx8qy2ii': {
      'ru': 'Возможности',
      'cs': 'Funkce',
      'en': 'Features',
    },
    '675t1zge': {
      'ru': 'Мудборд демо',
      'cs': 'Demoverze moodboardu',
      'en': 'Moodboard demo',
    },
    'lzhkeyk5': {
      'ru': 'Контакты',
      'cs': 'Kontakty',
      'en': 'Contacts',
    },
    'omr5qd92': {
      'ru': 'Скачать',
      'cs': 'Stáhnout',
      'en': 'Download',
    },
    '8xca31lr': {
      'ru': 'Создание мудбордов и эффективная совместная работа с клиентами',
      'cs': 'Jednoduché vytváření moodboardů a efektivní spolupráce s klienty',
      'en': 'Simple moodboard creation and effective client collaboration',
    },
    'wgb565ty': {
      'ru': 'в одном месте ',
      'cs': 'na jednom místě',
      'en': 'in one place',
    },
    '0d49v9za': {
      'ru':
          'Сделайте вашу фотосессию безупречной.\nСосредоточьтесь на творчестве, а не на инструментах – создавайте, организуйте и делитесь мудбордами.',
      'cs':
          'Zajistěte bezproblémové focení.\nZaměřte se na kreativitu, ne na nástroje – vytvářejte, organizujte a sdílejte moodboardy.',
      'en':
          'Make your photoshoot seamless. \nFocus on creativity, not tools - create, organize, and share moodboards.',
    },
    '4upzzm8n': {
      'ru': 'Загрузите в',
      'cs': 'Stáhnout v',
      'en': 'Download on the',
    },
    '5omh3io3': {
      'ru': 'App Store',
      'cs': 'App Store',
      'en': 'App Store',
    },
    '9dlg56hv': {
      'ru': 'Загрузите в',
      'cs': 'Stáhnout v',
      'en': 'Download on the',
    },
    'ako3x0t0': {
      'ru': 'Google Play',
      'cs': 'Google Play',
      'en': 'Google Play',
    },
    'iyeamo8e': {
      'ru': 'Создавайте мудборды без усилий.',
      'cs': 'Vytvářejte moodboardy bez námahy.',
      'en': 'Create moodboards effortlessly',
    },
    'n1sr6yl1': {
      'ru':
          'Больше не теряйте свою творческую задумку — добавляйте изображения и ',
      'cs':
          'Přestaňte ztrácet přehled o své kreativní vizi – přidejte obrázky a ',
      'en': 'Stop losing track of your creative vision - add images and ',
    },
    '64m8t4qy': {
      'ru': 'важные детали  ',
      'cs': 'důležité detaily ',
      'en': 'essential details ',
    },
    'lwi5u5i7': {
      'ru': 'в одно место, чтобы оптимизировать рабочий процесс.',
      'cs': 'na jedno místo, abyste zefektivnili svůj pracovní postup.',
      'en': 'in one place to streamline your workflow.',
    },
    'u90ugkeo': {
      'ru': 'Галерея изображений — правильные референсы, когда они вам нужны.',
      'cs': 'Galerie obrázků – správné reference, když je potřebujete.',
      'en': 'Image gallery – right references when you need.',
    },
    '7kqrojv2': {
      'ru': 'Попрощайтесь с беспорядком — организуйте свои референсы по ',
      'cs': 'Dejte sbohem nepořádku – uspořádejte si reference do ',
      'en': 'Say goodbye to clutter – organize your references into ',
    },
    '3bz45bbj': {
      'ru': 'папкам, ',
      'cs': 'složek, ',
      'en': 'folders, ',
    },
    'o9kawhc9': {
      'ru': 'чтобы каждый ресурс был всегда под рукой.',
      'cs': 'takže každý zdroj budete mít vždy po ruce.',
      'en': 'so every resource is ready at your fingertips.',
    },
    '7tuzpztc': {
      'ru': 'Для клиентов не требуется скачивать приложение.',
      'cs': 'Pro klienty není nutné stahovat aplikaci.',
      'en': 'No app download required for clients.',
    },
    '0srin7dq': {
      'ru':
          'Мгновенно делитесь мудбордами по веб-ссылкам, чтобы клиентам было легко просматривать и оставлять отзывы - ',
      'cs':
          'Okamžitě sdílejte moodboardy prostřednictvím webových odkazů, aby si je klienti mohli snadno prohlížet a poskytovat zpětnou vazbu – ',
      'en':
          'Share moodboards instantly via web links, making it easy for clients to view and give feedback – ',
    },
    'zvne0gd7': {
      'ru': 'не требуется скачивать приложение ',
      'cs': 'není nutné stahovat aplikaci ',
      'en': 'no app download required ',
    },
    'at4o0njc': {
      'ru': 'для клиентов.',
      'cs': 'pro klienty.',
      'en': 'for clients.',
    },
    'qt2rgik7': {
      'ru': 'Встроенный календарь.',
      'cs': 'Vestavěný kalendář.',
      'en': 'Built-in calendar.',
    },
    '1z815qhf': {
      'ru': 'Упростите планирование - ',
      'cs': 'Zjednodušte si plánování - ',
      'en': 'Simplify your planning - ',
    },
    '0bt1tcg0': {
      'ru': 'планируйте ',
      'cs': 'plánujte ',
      'en': 'schedule ',
    },
    'w0g4tjex': {
      'ru': 'фотосессии и ',
      'cs': 'focení a ',
      'en': 'photoshoots and ',
    },
    '78khpwug': {
      'ru': 'отслеживайте ',
      'cs': 'sledujte ',
      'en': 'track ',
    },
    '71lhdp0n': {
      'ru': 'дедлайны, не переключаясь между приложениями.',
      'cs': 'termíny bez přepínání mezi aplikacemi.',
      'en': 'deadlines without switching between apps.',
    },
    'ivy065ev': {
      'ru': 'Откройте для себя силу идеальных мудбордов',
      'cs': 'Objevte sílu dokonalých moodboardů',
      'en': 'Discover the power of perfect moodboards',
    },
    'r0f0vnde': {
      'ru': 'Откройте живой пример и посмотрите, как легко ваши клиенты могут ',
      'cs':
          'Okamžitě sdílejte moodboardy Prozkoumejte živý příklad a uvidíte, jak snadno mohou vaši klienti ',
      'en': 'Explore a live example and see how effortlessly your clients can ',
    },
    'icap3c25': {
      'ru': 'просматривать и взаимодействовать ',
      'cs': 'prohlížet a interagovat ',
      'en': 'view and interact ',
    },
    'tr6qi2t7': {
      'ru': 'с вашим творческим видением.',
      'cs': 's vaší kreativní vizí.',
      'en': 'with your creative vision.',
    },
    'txf05tfr': {
      'ru': 'Посмотреть демо мудборда',
      'cs': 'Prohlédnout si demo moodboardu',
      'en': 'Explore moodboard demo',
    },
    'ootnznqp': {
      'ru': 'FAQ',
      'cs': 'FAQ',
      'en': 'FAQ',
    },
    'o7gyjwsw': {
      'ru': 'Приложение бесплатное?',
      'cs': 'Je aplikace zdarma?',
      'en': 'Is the app free to use?',
    },
    'u76zq0p8': {
      'ru':
          'Частично бесплатно, с ограниченным функционалом. Вы можете создавать мудборды и делиться ими без какой-либо платы, но с ограниченными функциями. Дополнительные функции, такие как списки задач и расширенные инструменты, доступны с планом Pro.',
      'cs':
          'Částečně zdarma, s omezenými funkcemi. Můžete vytvářet a sdílet moodboardy bez jakýchkoli nákladů, ale s omezenými funkcemi. Další funkce, jako jsou kontrolní seznamy a pokročilé nástroje, jsou dostupné s plánem Pro.',
      'en':
          'Partially free, with limited functions. You can create and share moodboards without any cost, but with limited features. Additional features like checklists and advanced tools are available with the Pro plan.',
    },
    '4itssssi': {
      'ru':
          'Могут ли клиенты просматривать мудборды без скачивания приложения?',
      'cs': 'Mohou si klienti prohlížet moodboardy bez stažení aplikace?',
      'en': 'Can clients view moodboards without downloading the app?',
    },
    's94zbyj6': {
      'ru':
          'Да! Вы можете делиться мудбордами по веб-ссылкам, что позволит клиентам легко просматривать их без необходимости создавать аккаунт или скачивать приложение.',
      'cs':
          'Ano! Moodboardy můžete sdílet prostřednictvím webových odkazů, což klientům umožní si je snadno prohlížet, aniž by potřebovali účet nebo stahovali aplikaci.',
      'en':
          'Yes! You can share moodboards via web links, allowing clients to view them effortlessly without needing an account or downloading the app.',
    },
    'ilik7nim': {
      'ru': 'Где я могу брать изображения для своих мудбордов?',
      'cs': 'Kde mohu získat obrázky pro své moodboardy?',
      'en': 'Where can I source images for my moodboards?',
    },
    'wnytotez': {
      'ru':
          'Вы можете загружать изображения со своего устройства и сохранять их в Галереи  изображений для будущих проектов.',
      'cs':
          'Můžete nahrávat obrázky ze svého zařízení a ukládat je do Galerie obrázků pro další tvorbu.',
      'en':
          'You can upload images from your device and save them in the Image gallery for next creations.',
    },
    'kpqxmt68': {
      'ru': 'Что такое галерея изображений?',
      'cs': 'Co je galerie obrázků?',
      'en': 'What is an image gallery?',
    },
    'kxzb974o': {
      'ru':
          'Галерея изображений — это функция внутри приложения, где вы можете организовывать и хранить свои изображения. Она позволяет загружать, классифицировать и легко получать доступ к вашим фотографиям в одном централизованном месте. Вы можете создавать тематические папки для различных проектов или типов съемок, что упрощает поиск нужных изображений при создании мудбордов.',
      'cs':
          'Galerie obrázků je funkce v aplikaci, kde si můžete uspořádat a ukládat své obrázky. Umožňuje vám nahrávat, kategorizovat a snadno přistupovat k vašim fotografiím na jednom centralizovaném místě. Můžete vytvářet tematické složky pro různé projekty nebo typy focení, což usnadňuje nalezení správných obrázků při tvorbě vašich moodboardů.',
      'en':
          'An image gallery is a feature within the app where you can organize and store your images. It allows you to upload, categorize, and easily access your photos in one centralized location. You can create thematic folders for different projects or types of shoots, making it simple to find the right images when building your moodboards.',
    },
    'gkq77zc6': {
      'ru': 'Могу ли я настраивать внешний вид своих мудбордов?',
      'cs': 'Mohu si přizpůsobit vzhled svých moodboardů?',
      'en': 'Can I customize the look of my moodboards?',
    },
    'nelsejic': {
      'ru':
          'Да, вы можете настраивать макеты и фоны, делая каждый мудборд визуально привлекательным и соответствующим вашему стилю.',
      'cs':
          'Ano, můžete upravovat rozvržení a pozadí, díky čemuž bude každý moodboard vizuálně přitažlivý a přizpůsobený vašemu stylu.',
      'en':
          'Yes, you can adjust layouts and backgrounds, making each moodboard visually appealing and tailored to your style.',
    },
    'm3124hyi': {
      'ru': 'Включает ли приложение инструменты для планирования фотосессий?',
      'cs': 'Obsahuje aplikace nástroje pro plánování focení?',
      'en': 'Does the app include tools for planning photoshoots?',
    },
    '0ywz58da': {
      'ru':
          'Да, есть встроенный календарь, который поможет вам планировать фотосессии, отслеживать дедлайны и контролировать ваши творческие проекты.',
      'cs':
          'Ano, je k dispozici vestavěný kalendář, který vám pomůže plánovat focení, sledovat termíny a mít přehled o vašich kreativních projektech.',
      'en':
          'Yes, there’s a built-in calendar to help you schedule photoshoots, track deadlines, and stay on top of your creative projects.',
    },
    's70ta9db': {
      'ru':
          'Чем это приложение отличается от других инструментов для мудбордов?',
      'cs': 'Čím se tato aplikace liší od ostatních nástrojů pro moodboardy?',
      'en': 'What makes this app different from other moodboard tools?',
    },
    'rmb39tc6': {
      'ru':
          'Наше приложение объединяет все ваши потребности — организацию изображений, создание мудбордов, совместную работу с клиентами и планирование — в одном месте, избавляя от необходимости переключаться между несколькими инструментами.',
      'cs':
          'Naše aplikace kombinuje všechny vaše potřeby – organizaci obrázků, tvorbu moodboardů, spolupráci s klienty a plánování – na jednom místě, čímž eliminuje potřebu přepínat mezi více nástroji.',
      'en':
          'Our app combines all your needs - image organization, moodboard creation, client collaboration, and planning - in one place, eliminating the need to switch between multiple tools.',
    },
    '8ulfo7n4': {
      'ru':
          'Могу ли я использовать приложение как на мобильных устройствах, так и на компьютере?',
      'cs': 'Mohu aplikaci používat jak na mobilu, tak na počítači?',
      'en': 'Can I use the app on both mobile and desktop?',
    },
    '0gwej5yp': {
      'ru':
          'Приложение полностью оптимизировано для бесперебойного использования как на мобильных устройствах Android, так и Apple. Но клиенты могут просматривать мудборды по ссылкам на любом устройстве, что делает совместную работу максимально простой.',
      'cs':
          'Aplikace je plně optimalizována pro bezproblémové používání na mobilních zařízeních Android i Apple. Klienti si však mohou prohlížet moodboardy prostřednictvím odkazů na jakémkoli zařízení, což usnadňuje spolupráci.',
      'en':
          'The app is fully optimized for seamless use on both Android and Apple mobile devices. But clients can view moodboards via links on any device, making collaboration effortless.',
    },
    '1w9danpi': {
      'ru': 'Воплотите свое ',
      'cs': 'Přiveďte svou ',
      'en': 'Bring your ',
    },
    'i4a5e208': {
      'ru': 'видение ',
      'cs': 'vizi ',
      'en': 'vision ',
    },
    '4bze8xfm': {
      'ru': 'в жизнь с легкостью',
      'cs': 'k životu snadno',
      'en': 'to life with ease',
    },
    'x9pkcvgu': {
      'ru': 'Загрузите в',
      'cs': 'Stáhnout v',
      'en': 'Download on the',
    },
    '0e43yz5e': {
      'ru': 'App Store',
      'cs': 'App Store',
      'en': 'App Store',
    },
    'kzrh0y1q': {
      'ru': 'Загрузите в',
      'cs': 'Stáhnout v',
      'en': 'Download on the',
    },
    'ol3qn48q': {
      'ru': 'Google Play',
      'cs': 'Google Play',
      'en': 'Google Play',
    },
    'ui94rb8y': {
      'ru': '©',
      'cs': '©',
      'en': '©',
    },
    'pt9o3dw9': {
      'ru': '2025 ',
      'cs': '2025 ',
      'en': '2025 ',
    },
    'rgfle8ca': {
      'ru': 'Все права защищены ',
      'cs': 'Všechna práva vyhrazena ',
      'en': 'All rights reserved ',
    },
    'ry5f348j': {
      'ru': 'Moodpic',
      'cs': 'Moodpic',
      'en': 'Moodpic',
    },
    'g0w1jfqm': {
      'ru': '®',
      'cs': '®',
      'en': '®',
    },
    'p645xpum': {
      'ru': 'Политика конфиденциальности',
      'cs': 'Zásady ochrany osobních údajů',
      'en': 'Privacy Policy',
    },
    'lc2yrnkb': {
      'ru': 'Условия использования',
      'cs': 'Obchodní podmínky',
      'en': 'Terms and Conditions',
    },
    'dk5ra4q3': {
      'ru': 'Home',
      'cs': '',
      'en': '',
    },
  },
  // Comming-Soon
  {
    'ndjxd41n': {
      'ru': 'Уже скоро',
      'cs': 'Již brzy',
      'en': 'Coming soon',
    },
    '6dijgqhd': {
      'ru': 'Готовим к запуску новое крутое мобильное приложение!',
      'cs': 'Připravujeme spuštění nové skvělé mobilní aplikace!',
      'en': 'We are preparing to launch a new cool mobile application!',
    },
    'd88gt9ks': {
      'ru': '© 2025 Moodpic App. All rights reserved.',
      'cs': '© 2025 Moodpic App. All rights reserved.',
      'en': '© 2025 Moodpic App. All rights reserved.',
    },
  },
  // Moodboard
  {
    'fhxehc7i': {
      'ru': '©',
      'cs': '©',
      'en': '©',
    },
    'j2o4fy1d': {
      'ru': '2025 ',
      'cs': '2025 ',
      'en': '2025 ',
    },
    'tnswyxzv': {
      'ru': 'Все права защищены ',
      'cs': 'Všechna práva vyhrazena ',
      'en': 'All rights reserved ',
    },
    'yrigivm3': {
      'ru': 'Moodpic',
      'cs': 'Moodpic',
      'en': 'Moodpic',
    },
    '1jz7fnj7': {
      'ru': '®',
      'cs': '®',
      'en': '®',
    },
    'eqcqx8wa': {
      'ru': 'Политика конфиденциальности',
      'cs': 'Zásady ochrany osobních údajů',
      'en': 'Privacy Policy',
    },
    'qix4uar8': {
      'ru': 'Условия использования',
      'cs': 'Obchodní podmínky',
      'en': 'Terms and Conditions',
    },
    'fesej65d': {
      'ru': 'Home',
      'cs': '',
      'en': '',
    },
  },
  // Privacy
  {
    'sm9emwcl': {
      'ru': 'Главная',
      'cs': 'Domov',
      'en': 'Home',
    },
    'r2vo3g17': {
      'ru': 'Мудборд демо',
      'cs': 'Demoverze moodboardu',
      'en': 'Moodboard demo',
    },
    'sgtg1u6v': {
      'ru': 'Скачать',
      'cs': 'Stáhnout',
      'en': 'Download',
    },
    'kq1u8xov': {
      'ru': 'Политика конфиденциальности',
      'cs': 'Zásady ochrany osobních údajů',
      'en': 'Privacy Policy',
    },
    'kxljqs45': {
      'ru': 'Дата вступления в силу: 20.7.2025',
      'cs': 'Datum účinnosti: 20. 7. 2025',
      'en': 'Effective Date: 20.7.2025',
    },
    '3cqgy2pd': {
      'ru':
          'Благодарим вас за использование Moodpic.app («мы», «нас», «наш»). Настоящая Политика конфиденциальности объясняет, как мы собираем, используем, раскрываем и защищаем вашу информацию, когда вы используете наше мобильное приложение (далее «Приложение») и наш веб-сайт (далее «Сайт»). Пожалуйста, внимательно ознакомьтесь с данной Политикой конфиденциальности. Если вы не согласны с условиями данной политики конфиденциальности, пожалуйста, не используйте Приложение или Сайт.',
      'cs':
          'Děkujeme, že používáte Moodpic.app („my“, „nás“, „naše“). Tyto Zásady ochrany osobních údajů vysvětlují, jak shromažďujeme, používáme, zveřejňujeme a chráníme vaše informace, když používáte naši mobilní aplikaci („Aplikace“) a naše webové stránky („Stránky“). Pečlivě si prosím přečtěte tyto Zásady ochrany osobních údajů. Pokud s podmínkami těchto Zásad ochrany osobních údajů nesouhlasíte, nepoužívejte prosím Aplikaci ani Stránky.',
      'en':
          'Thank you for using Moodpic.app (“we”, “us”, “our”). This Privacy Policy explains how we collect, use, disclose and protect your information when you use our mobile application (the “Application”) and our website (the “Site”). Please read this Privacy Policy carefully. If you do not agree to the terms of this Privacy Policy, please do not use the Application or the Site.',
    },
    '433krfix': {
      'ru':
          'Мы находимся в Чешской Республике, и данная политика разработана в соответствии с Общим регламентом по защите данных (GDPR) Европейского Союза. Поскольку наши услуги доступны по всему миру и поддерживают несколько языков, мы также учитываем другие соответствующие правила защиты данных, где это применимо.',
      'cs':
          'Sídlíme v České republice a tyto zásady jsou vypracovány v souladu s obecným nařízením o ochraně osobních údajů (GDPR) Evropské unie. Vzhledem k tomu, že naše služby jsou dostupné po celém světě a podporují více jazyků, bereme v úvahu i další relevantní předpisy o ochraně osobních údajů, pokud jsou relevantní.',
      'en':
          'We are located in the Czech Republic and this policy is developed in accordance with the General Data Protection Regulation (GDPR) of the European Union. As our services are available worldwide and support multiple languages, we also take into account other relevant data protection regulations where applicable.',
    },
    'ni8nhw1j': {
      'ru': '1. Контролёр данных',
      'cs': '1. Správce údajů',
      'en': '1. Data Controller',
    },
    'f5xvjqad': {
      'ru':
          'Контролёром ваших персональных данных является Кобзева Евгения, индивидуальный фотограф, базирующиеся в Чешской Республике.',
      'cs':
          'Správcem vašich osobních údajů je Evgeniya Kobzeva, fotografka na volné noze se sídlem v České republice.',
      'en':
          'The controller of your personal data is Evgeniya Kobzeva, a freelance photographer based in the Czech Republic.',
    },
    'ui1n874c': {
      'ru': 'Контактный email: info@moodpic.app',
      'cs': 'Kontaktní email: info@moodpic.app',
      'en': 'Contact email: info@moodpic.app',
    },
    'fwgq3fb9': {
      'ru': '2. Информация, которую мы собираем',
      'cs': '2. Informace, které shromažďujeme',
      'en': '2. Information we collect',
    },
    '0x2vztld': {
      'ru':
          'Мы можем собирать информацию о вас различными способами. Информация, которую мы можем собирать, включает:',
      'cs':
          'Informace o vás můžeme shromažďovat různými způsoby. Mezi informace, které můžeme shromažďovat, patří:',
      'en':
          'We may collect information about you in a variety of ways. Information we may collect includes:',
    },
    'fd1olgq4': {
      'ru':
          'a) Персональные данные, которые вы нам предоставляете\n\nИнформация об аккаунте: Когда вы регистрируете аккаунт, мы можем собирать ваше имя пользователя, адрес электронной почты и пароль (в зашифрованном виде). Эти данные необходимы для создания и управления вашим пользовательским аккаунтом.\n\nПользовательский контент: Мы собираем фотографии, информацию о фотосессиях, подписи и другой контент, который вы публикуете в сервисе («Пользовательский контент»). Этот контент собирается с целью предоставления и отображения функционала «MoodPic».\n\nКоммуникации: Если вы связываетесь с нами напрямую (например, по электронной почте службы поддержки), мы можем получить дополнительную информацию о вас, такую как ваше имя, адрес электронной почты, содержание сообщения и/или вложений, которые вы можете нам отправить, а также любую другую информацию, которую вы решите предоставить. Эту информацию мы используем для ответа на ваши запросы и предоставления клиентской поддержки.\n\nПлатёжные данные: Если вы совершаете покупки в Приложении (например, подписки или внутриигровые покупки), платежи обрабатываются сторонней компанией, а именно Apple App Store, Google Play Store, Stripe. Мы сами не собираем и не храним ваши полные платёжные данные (например, номера кредитных карт). От Stripe мы можем получать ограниченную информацию о транзакции, такую как дата покупки, сумма и подтверждение успешной оплаты, для целей управления вашими подписками и ведения бухгалтерского учёта.',
      'cs':
          'a) Osobní údaje, které nám poskytnete\n\nInformace o účtu: Při registraci účtu můžeme shromažďovat vaše uživatelské jméno, e-mailovou adresu a heslo (v šifrované podobě). Tyto údaje jsou nezbytné pro vytvoření a správu vašeho uživatelského účtu.\n\nUživatelský obsah: Shromažďujeme fotografie, informace o focení, popisky a další obsah, který zveřejňujete ve službě („Uživatelský obsah“). Tento obsah je shromažďován za účelem poskytování a zobrazování funkcí MoodPic.\n\nKomunikace: Pokud nás kontaktujete přímo (např. prostřednictvím e-mailu podpory), můžeme obdržet další informace o vás, jako je vaše jméno, e-mailová adresa, obsah zprávy a/nebo příloh, které nám můžete zaslat, a jakékoli další informace, které se rozhodnete poskytnout. Tyto informace používáme k zodpovězení vašich dotazů a poskytování zákaznické podpory.\n\nPlatební informace: Pokud v Aplikaci provádíte nákupy (např. předplatné nebo nákupy v aplikaci), platby zpracovává třetí strana, konkrétně Apple App Store, Google Play Store, Stripe. Sami neshromažďujeme ani neukládáme vaše úplné platební údaje (například čísla kreditních karet). Od společnosti Stripe můžeme obdržet omezené informace o transakcích, jako je datum nákupu, částka a potvrzení úspěšné platby, pro účely správy vašich předplatných a pro účetní účely.',
      'en':
          'a) Personal data you provide to us\n\nAccount information: When you register for an account, we may collect your username, email address, and password (in encrypted form). This data is necessary to create and manage your user account.\n\nUser content: We collect photos, photo shoot information, captions, and other content that you post on the service (“User Content”). This content is collected for the purpose of providing and displaying the MoodPic functionality.\n\nCommunications: If you contact us directly (e.g. via support email), we may receive additional information about you, such as your name, email address, the contents of the message and/or attachments you may send us, and any other information you choose to provide. We use this information to respond to your inquiries and provide customer support.\n\nPayment information: If you make purchases in the Application (e.g. subscriptions or in-app purchases), payments are processed by a third party, namely the Apple App Store, Google Play Store, Stripe. We do not collect or store your full payment details (such as credit card numbers) ourselves. We may receive limited transaction information from Stripe, such as the purchase date, amount, and confirmation of successful payment, for the purposes of managing your subscriptions and for accounting purposes.',
    },
    '38a6m7t3': {
      'ru':
          'b) Автоматически собираемые данные\n\nДанные об использовании: Мы автоматически собираем информацию о вашей активности в наших сервисах, такую как используемые функции и совершаемые вами действия (например, время, проведенное в приложении, количество созданных записей, посещенные экраны, взаимодействие с функциями ИИ). Эти данные собираются для понимания того, как используются наши услуги, и для их постоянного улучшения.\n\nИнформация об устройстве и логах (Log Data): Мы собираем информацию из файлов журнала вашего устройства, включая тип устройства (например, производитель и модель), операционную систему, уникальные идентификаторы устройства, IP-адрес, настройки языка. Для Веба мы собираем тип браузера и посещенные страницы. Эти данные помогают нам обеспечить совместимость, решать технические проблемы и улучшать производительность.\n\nФайлы cookie и аналогичные технологии (только для Веба): На нашем Вебе мы используем файлы cookie и аналогичные технологии отслеживания для мониторинга активности на наших страницах и хранения определенной информации. Эти технологии помогают нам анализировать тенденции, управлять веб-сайтом, отслеживать перемещения пользователей и собирать демографическую информацию. Вы можете настроить свой браузер на отказ от всех файлов cookie или на уведомление о том, когда файл cookie отправляется. Обратите внимание, что если вы не принимаете файлы cookie, некоторые части нашего Веба могут работать некорректно.\n',
      'cs':
          'b) Automaticky shromažďovaná data\n\nData o používání: Automaticky shromažďujeme informace o vaší aktivitě v našich službách, jako jsou funkce, které používáte, a akce, které provádíte (např. čas strávený v aplikaci, počet vytvořených příspěvků, navštívené obrazovky, interakce s funkcemi umělé inteligence). Tato data se shromažďují, abychom pochopili, jak se naše služby používají, a abychom je mohli neustále vylepšovat.\n\nInformace o zařízení a protokolech (Log Data): Shromažďujeme informace ze souborů protokolů vašeho zařízení, včetně typu zařízení (např. výrobce a model), operačního systému, jedinečných identifikátorů zařízení, IP adresy a nastavení jazyka. V případě webu shromažďujeme typ prohlížeče a navštívené stránky. Tato data nám pomáhají zajistit kompatibilitu, řešit technické problémy a zlepšovat výkon.\n\nSoubory cookie a podobné technologie (pouze web): Na našem webu používáme soubory cookie a podobné technologie sledování ke sledování aktivity na našich stránkách a ukládání určitých informací. Tyto technologie nám pomáhají analyzovat trendy, spravovat webové stránky, sledovat pohyby uživatelů a shromažďovat demografické informace. Svůj prohlížeč můžete nastavit tak, aby odmítal všechny soubory cookie nebo vás upozorňoval na odesílání souboru cookie. Upozorňujeme, že pokud soubory cookie nepřijmete, některé části našeho webu nemusí fungovat správně.',
      'en':
          'b) Automatically collected data\n\nUsage data: We automatically collect information about your activity on our services, such as the features you use and the actions you take (e.g. time spent in the app, number of posts created, screens visited, interactions with AI features). This data is collected to understand how our services are used and to continually improve them.\n\nDevice and log information (Log Data): We collect information from your device log files, including device type (e.g. manufacturer and model), operating system, unique device identifiers, IP address, language settings. For the Web, we collect browser type and pages visited. This data helps us ensure compatibility, troubleshoot technical issues and improve performance.\n\nCookies and similar technologies (Web only): We use cookies and similar tracking technologies on our Web to monitor the activity on our pages and store certain information. These technologies help us analyze trends, administer the website, track users\' movements and gather demographic information. You can set your browser to refuse all cookies or to notify you when a cookie is being sent. Please note that if you do not accept cookies, some parts of our Web may not function properly.',
    },
    'z2zsbm06': {
      'ru':
          'c) Данные от третьих сторон\n\nДанные из магазинов приложений: Магазины приложений, такие как Apple App Store и Google Play Store, могут собирать данные, связанные с вашей установкой, использованием и покупками в приложении (например, история покупок, статус подписки, сообщения об ошибках). Эти платформы обрабатывают данные в соответствии со своими собственными политиками конфиденциальности.',
      'cs':
          'c) Data třetích stran\n\nData z obchodů s aplikacemi: Obchody s aplikacemi, jako je Apple App Store a Google Play Store, mohou shromažďovat data související s vaší instalací, používáním a nákupy v aplikaci (např. historie nákupů, stav předplatného, chybové zprávy). Tyto platformy zpracovávají data v souladu se svými vlastními zásadami ochrany osobních údajů.',
      'en':
          'c) Third-Party Data\n\nData from App Stores: App stores such as the Apple App Store and Google Play Store may collect data related to your installation, usage, and in-app purchases (e.g. purchase history, subscription status, error messages). These platforms process the data in accordance with their own privacy policies.',
    },
    'g3lm07ji': {
      'ru': '3. Как мы используем вашу информацию',
      'cs': '3. Jak používáme vaše informace',
      'en': '3. How we use your information',
    },
    '1sacasv3': {
      'ru':
          'Мы используем собранную информацию для различных целей, включая:\n\nПредоставление, эксплуатация и поддержание наших услуг: Это включает обеспечение доступа к функциям Приложения и Веба, управление вашей учётной записью и отображение вашего Пользовательского контента.\n\nУлучшение, персонализация и расширение наших услуг: Мы анализируем данные об использовании, чтобы понять, как пользователи взаимодействуют с нашим приложением, и на основе этого оптимизировать дизайн, функции и пользовательский опыт.\n\nПонимание и анализ того, как вы используете наши услуги: Это помогает нам выявлять популярные функции, слабые места и потенциальные области для инноваций.\n\nКоммуникация с вами: Напрямую или через наших партнёров (для технической поддержки), включая предоставление клиентского обслуживания, отправку обновлений и другой информации, касающейся сервиса (например, уведомления о новых функциях, изменениях условий).\n\nОбработка ваших транзакций: Для управления вашими покупками и подписками через Apple App Store, Google Play Store, Stripe.\n\nВ целях соблюдения законодательства: Включая принуждение к соблюдению наших Условий обслуживания или других юридических прав, а также соблюдение применимых законов и нормативных актов.\n\nИспользование технологии ИИ: Мы используем искусственный интеллект для анализа текста ваших записей настроения для предоставления персонализированной статистики или рекомендаций, или для улучшения функций приложения (например, интеллектуальные текстовые предложения). Ваши данные не будут использоваться для обучения сторонних моделей ИИ без вашего явного согласия, если это не является абсолютно необходимым для предоставления конкретной функции и прямо указано в наших Условиях обслуживания.',
      'cs':
          'Informace, které shromažďujeme, používáme k různým účelům, včetně:\n\nPoskytování, provozování a údržba našich služeb: To zahrnuje zpřístupnění funkcí aplikace a webu, správu vašeho účtu a zobrazování vašeho uživatelského obsahu.\n\nZlepšování, personalizace a rozšiřování našich služeb: Analyzujeme data o používání, abychom pochopili, jak uživatelé interagují s naší aplikací, a na základě toho optimalizovali design, funkce a uživatelskou zkušenost.\n\nPochopení a analýza toho, jak používáte naše služby: To nám pomáhá identifikovat oblíbené funkce, slabiny a potenciální oblasti pro inovace.\n\nKomunikace s vámi: Přímo nebo prostřednictvím našich partnerů (pro technickou podporu), včetně poskytování zákaznických služeb, zasílání aktualizací a dalších informací souvisejících se službou (např. oznámení o nových funkcích, změnách podmínek).\n\nZpracování vašich transakcí: Pro správu vašich nákupů a předplatného prostřednictvím Apple App Store, Google Play Store, Stripe.\n\nPro účely dodržování právních předpisů: Včetně vymáhání našich Podmínek služby nebo jiných zákonných práv a dodržování platných zákonů a předpisů.\n\nPoužití technologie umělé inteligence: K analýze textu vašich záznamů sentimentu používáme umělou inteligenci za účelem poskytování personalizovaných statistik nebo doporučení nebo ke zlepšení funkcí aplikace (např. návrhů chytrých textů). Vaše data nebudou použita k trénování modelů umělé inteligence třetích stran bez vašeho výslovného souhlasu, pokud to není nezbytně nutné k poskytnutí konkrétní funkce a není to výslovně uvedeno v našich Podmínkách služby.',
      'en':
          'We use the information we collect for various purposes, including:\n\nProviding, operating, and maintaining our services: This includes making the App and Web features available, managing your account, and displaying your User Content.\n\nImproving, personalizing, and expanding our services: We analyze usage data to understand how users interact with our app and to optimize the design, features, and user experience based on this.\n\nUnderstanding and analyzing how you use our services: This helps us identify popular features, weaknesses, and potential areas for innovation.\n\nCommunicating with you: Directly or through our partners (for technical support), including providing customer service, sending updates, and other information related to the service (e.g. notifications of new features, changes to terms).\n\nProcessing your transactions: To manage your purchases and subscriptions through the Apple App Store, Google Play Store, Stripe.\n\nFor legal compliance purposes: Including enforcing our Terms of Service or other legal rights, and complying with applicable laws and regulations.\n\nUse of AI technology: We use artificial intelligence to analyze the text of your sentiment recordings to provide personalized statistics or recommendations, or to improve app features (e.g., smart text suggestions). Your data will not be used to train third-party AI models without your explicit consent, unless it is strictly necessary to provide a specific feature and is expressly stated in our Terms of Service.',
    },
    '0lashgod': {
      'ru':
          'Мы используем собранную информацию для различных целей, включая:\n\nПредоставление, эксплуатация и поддержание наших услуг: Это включает обеспечение доступа к функциям Приложения и Веба, управление вашей учётной записью и отображение вашего Пользовательского контента.\n\nУлучшение, персонализация и расширение наших услуг: Мы анализируем данные об использовании, чтобы понять, как пользователи взаимодействуют с нашим приложением, и на основе этого оптимизировать дизайн, функции и пользовательский опыт.\n\nПонимание и анализ того, как вы используете наши услуги: Это помогает нам выявлять популярные функции, слабые места и потенциальные области для инноваций.\n\nКоммуникация с вами: Напрямую или через наших партнёров (для технической поддержки), включая предоставление клиентского обслуживания, отправку обновлений и другой информации, касающейся сервиса (например, уведомления о новых функциях, изменениях условий).\n\nОбработка ваших транзакций: Для управления вашими покупками и подписками через Apple App Store, Google Play Store, Stripe.\n\nВ целях соблюдения законодательства: Включая принуждение к соблюдению наших Условий обслуживания или других юридических прав, а также соблюдение применимых законов и нормативных актов.',
      'cs':
          'Informace, které shromažďujeme, používáme k různým účelům, včetně:\n\nPoskytování, provozování a údržba našich služeb: To zahrnuje zpřístupnění funkcí aplikace a webu, správu vašeho účtu a zobrazování vašeho uživatelského obsahu.\n\nZlepšování, personalizace a rozšiřování našich služeb: Analyzujeme data o používání, abychom pochopili, jak uživatelé interagují s naší aplikací, a na základě toho optimalizovali design, funkce a uživatelskou zkušenost.\n\nPochopení a analýza toho, jak používáte naše služby: To nám pomáhá identifikovat oblíbené funkce, slabiny a potenciální oblasti pro inovace.\n\nKomunikace s vámi: Přímo nebo prostřednictvím našich partnerů (pro technickou podporu), včetně poskytování zákaznických služeb, zasílání aktualizací a dalších informací souvisejících se službou (např. oznámení o nových funkcích, změnách podmínek).\n\nZpracování vašich transakcí: Pro správu vašich nákupů a předplatného prostřednictvím Apple App Store, Google Play Store, Stripe.\n\nPro dodržování zákona: Včetně vymáhání našich Podmínek služby nebo jiných zákonných práv a dodržování platných zákonů a předpisů.',
      'en':
          'We use the information we collect for various purposes, including:\n\nProviding, operating, and maintaining our services: This includes making the App and Web features available, managing your account, and displaying your User Content.\n\nImproving, personalizing, and expanding our services: We analyze usage data to understand how users interact with our app and to optimize the design, features, and user experience based on this.\n\nUnderstanding and analyzing how you use our services: This helps us identify popular features, weaknesses, and potential areas for innovation.\n\nCommunicating with you: Directly or through our partners (for technical support), including providing customer service, sending updates, and other information related to the service (e.g. notifications of new features, changes to terms).\n\nProcessing your transactions: To manage your purchases and subscriptions through the Apple App Store, Google Play Store, Stripe.\n\nTo comply with the law: Including enforcing our Terms of Service or other legal rights, and complying with applicable laws and regulations.',
    },
    '7fkrk7fd': {
      'ru': '4. Передача вашей информации',
      'cs': '4. Sdílení vašich informací',
      'en': '4. Sharing your information',
    },
    '22d0aad2': {
      'ru':
          'Мы не продаём ваши персональные данные. Мы можем передавать собранную о вас информацию в определённых ситуациях:\n\nПоставщикам услуг: Мы можем передавать вашу информацию сторонним поставщикам и поставщикам услуг, которые выполняют услуги для нас или от нашего имени. К ним относятся, например:\n\nУслуги облачного хостинга: Например, Google Cloud Platform или аналогичные, где хранятся данные Приложения и Веба.\n\nАналитические службы: Например, Google Analytics/Firebase Analytics для отслеживания использования Приложения и Веба, Crashlytics / Sentry для отчётов об ошибках и повышения стабильности.\n\nПлатёжный шлюз: Apple App Store, Google Play Store, Stripe. для обработки платежей.\n\nПоставщики услуг ИИ: Если мы используем внешние API ИИ (например, для обработки естественного языка), данные, необходимые для работы сервиса, могут быть переданы этим поставщикам.\n\nЭти поставщики по договору обязаны защищать ваши данные и использовать их исключительно для предоставления услуг нам.\n\nВ соответствии с законом или для защиты прав: Мы можем раскрывать вашу информацию, если это требуется по закону, или в добросовестном убеждении, что такие действия необходимы для выполнения юридического обязательства, защиты наших прав или собственности, или в экстренных обстоятельствах для защиты личной безопасности пользователей Приложения или общественности.\n\nС вашего согласия: Мы можем раскрывать вашу персональную информацию для любых других целей с вашего явного согласия.',
      'cs':
          'Vaše osobní údaje neprodáváme. Informace, které o vás shromažďujeme, můžeme v určitých situacích sdílet:\n\nPoskytovatelé služeb: Vaše informace můžeme sdílet s externími dodavateli a poskytovateli služeb, kteří pro nás nebo naším jménem poskytují služby. Patří mezi ně například:\n\nCloudové hostingové služby: Například Google Cloud Platform nebo podobné, kde jsou uložena data aplikací a webu.\n\nAnalytické služby: Například Google Analytics/Firebase Analytics pro sledování používání aplikací a webu, Crashlytics/Sentry pro hlášení chyb a vylepšení stability.\n\nPlatební brána: Apple App Store, Google Play Store, Stripe pro zpracování plateb.\n\nPoskytovatelé služeb umělé inteligence: Pokud používáme externí API umělé inteligence (např. pro zpracování přirozeného jazyka), mohou být data nezbytná pro poskytování služby převedena těmto poskytovatelům.\n\nTito poskytovatelé jsou smluvně zavázáni chránit vaše data a používat je výhradně k poskytování služeb nám.\n\nPro dodržování zákona nebo ochranu práv: Vaše informace můžeme zveřejnit, pokud to vyžaduje zákon nebo pokud se v dobré víře domníváme, že je takový krok nezbytný ke splnění zákonné povinnosti, ochraně našich práv nebo majetku nebo k jednání v naléhavých případech k ochraně osobní bezpečnosti uživatelů Aplikace nebo veřejnosti.\n\nS vaším souhlasem: Vaše osobní údaje můžeme zveřejnit pro jakýkoli jiný účel s vaším výslovným souhlasem.',
      'en':
          'We do not sell your personal data. We may share the information we collect about you in certain situations:\n\nService providers: We may share your information with third-party vendors and service providers who perform services for us or on our behalf. These include, for example:\n\nCloud hosting services: For example, Google Cloud Platform or similar, where Application and Web data is stored.\n\nAnalytics services: For example, Google Analytics/Firebase Analytics to track Application and Web usage, Crashlytics/Sentry for error reporting and stability improvements.\n\nPayment gateway: Apple App Store, Google Play Store, Stripe. to process payments.\n\nAI service providers: If we use external AI APIs (e.g. for natural language processing), the data necessary for the service may be transferred to these providers.\n\nThese providers are contractually obligated to protect your data and use it exclusively to provide services to us.\n\nTo comply with law or to protect rights: We may disclose your information if required to do so by law or in the good faith belief that such action is necessary to comply with a legal obligation, protect our rights or property, or act in urgent circumstances to protect the personal safety of users of the Application or the public.\n\nWith your consent: We may disclose your personal information for any other purpose with your express consent.',
    },
    'ctbljlma': {
      'ru': '5. Хранение данных и международные передачи',
      'cs': '5. Ukládání dat a mezinárodní přenosy',
      'en': '5. Data storage and international transfers',
    },
    't4fwhdgb': {
      'ru':
          'Ваша информация, включая персональные данные, может быть передана и храниться на компьютерах, расположенных за пределами вашего штата, провинции, страны или другой правительственной юрисдикции, где законы о защите данных могут отличаться от законов вашей юрисдикции.\n\nБудучи контролёром данных, базирующимся в Чешской Республике (Европейский Союз), мы предпримем все разумно необходимые шаги для обеспечения безопасной обработки ваших данных в соответствии с настоящей Политикой конфиденциальности и GDPR.\n\nДля передачи данных за пределы Европейского Союза (например, в США, где базируются многие наши поставщики услуг, такие как Google, Apple, Stripe), мы гарантируем, что такая передача осуществляется на основе адекватных гарантий, таких как Стандартные договорные положения (Standard Contractual Clauses - SCC), одобренные Европейской комиссией, или других действующих механизмов, одобренных GDPR. Таким образом, мы обеспечиваем защиту ваших данных даже в странах за пределами ЕС на уровне, соответствующем GDPR.',
      'cs':
          'Vaše informace, včetně osobních údajů, mohou být přeneseny do – a uloženy – počítačů umístěných mimo váš stát, kraj, zemi nebo jinou vládní jurisdikci, kde se zákony na ochranu osobních údajů mohou lišit od zákonů ve vaší jurisdikci.\n\nJako správce údajů se sídlem v České republice (Evropská unie) podnikneme veškeré nezbytné kroky k zajištění bezpečného zacházení s vašimi údaji v souladu s těmito Zásadami ochrany osobních údajů a GDPR.\n\nV případě přenosů údajů mimo Evropskou unii (např. do Spojených států, kde sídlí mnoho našich poskytovatelů služeb, jako jsou Google, Apple a Stripe), zajišťujeme, aby tyto přenosy byly prováděny na základě odpovídajících záruk, jako jsou standardní smluvní doložky (SCC) schválené Evropskou komisí nebo jiné platné mechanismy schválené GDPR. Tímto způsobem zajišťujeme, aby vaše údaje byly chráněny i v zemích mimo EU na úrovni odpovídající GDPR.',
      'en':
          'Your information, including personal data, may be transferred to — and stored on — computers located outside of your state, province, country or other governmental jurisdiction where the data protection laws may differ than those from your jurisdiction.\n\nAs a data controller based in the Czech Republic (European Union), we will take all steps reasonably necessary to ensure that your data is treated securely and in accordance with this Privacy Policy and the GDPR.\n\nFor data transfers outside the European Union (e.g. to the United States, where many of our service providers such as Google, Apple, Stripe are based), we ensure that such transfers are made on the basis of adequate safeguards, such as Standard Contractual Clauses (SCC) approved by the European Commission or other mechanisms in force approved by the GDPR. In this way, we ensure that your data is protected even in countries outside the EU at a level consistent with the GDPR.',
    },
    'l31mj9qg': {
      'ru': '6. Ваши права на защиту данных (GDPR)',
      'cs': '6. Vaše práva na ochranu osobních údajů (GDPR)',
      'en': '6. Your data protection rights (GDPR)',
    },
    'l7p1hi16': {
      'ru':
          'Если вы являетесь резидентом Европейской экономической зоны (ЕЭЗ) или Великобритании, вы имеете следующие права в соответствии с GDPR и соответствующими национальными законами:\n\nПраво на доступ: Вы имеете право получить подтверждение, обрабатываются ли ваши персональные данные, и если да, получить доступ к этим данным и другой информации.\n\nПраво на исправление: Вы имеете право на то, чтобы мы без неоправданной задержки исправили неточные персональные данные, касающиеся вас.\n\nПраво на удаление («право быть забытым»): Вы имеете право на то, чтобы мы без неоправданной задержки удалили касающиеся вас персональные данные, если соблюдены определённые условия (например, данные больше не нужны для целей, для которых они были собраны).\n\nПраво на ограничение обработки: Вы имеете право на то, чтобы мы ограничили обработку ваших данных, если соблюдены определённые условия (например, вы оспариваете точность данных).\n\nПраво на возражение: Вы имеете право возражать против обработки ваших персональных данных, если обработка основана на законных интересах или для целей прямого маркетинга.\n\nПраво на переносимость данных: Вы имеете право получить персональные данные, касающиеся вас, в структурированном, общепринятом и машиночитаемом формате и передать их другому контролёру, если обработка основана на согласии или договоре и осуществляется автоматизированными средствами.\n\nПраво на отзыв согласия: Вы имеете право в любое время отозвать своё согласие на обработку персональных данных, если обработка основана на вашем согласии. Отзыв согласия не влияет на законность обработки, основанной на согласии до его отзыва.\n\nКак реализовать свои права: Эти права вы можете реализовать, связавшись с нами по адресу info@moodpic.app. Мы обработаем ваш запрос в соответствии с GDPR и другими применимыми законами. Мы можем попросить вас о подтверждении вашей личности, прежде чем сможем выполнить ваш запрос.\n\nЕсли у вас есть опасения относительно нашей обработки ваших персональных данных, вы имеете право подать жалобу в надзорный орган в стране вашего проживания в ЕЭЗ/Великобритании. Для Чешской Республики это Управление по защите персональных данных (ÚOOÚ).',
      'cs':
          'Pokud jste rezidentem Evropského hospodářského prostoru (EHP) nebo Spojeného království, máte podle GDPR a platných vnitrostátních právních předpisů následující práva:\n\nPrávo na přístup k údajům: Máte právo získat potvrzení, zda jsou zpracovávány vaše osobní údaje, a pokud ano, máte právo na přístup k těmto údajům a dalším informacím.\n\nPrávo na opravu: Máte právo na to, aby byly nepřesné osobní údaje, které se vás týkají, bez zbytečného odkladu opraveny.\n\nPrávo na výmaz („právo být zapomenut“): Máte právo na to, aby byly vaše osobní údaje bez zbytečného odkladu vymazány, pokud jsou splněny určité podmínky (např. údaje již nejsou nezbytné pro účely, pro které byly shromážděny).\n\nPrávo na omezení zpracování: Máte právo na omezení zpracování vašich údajů, pokud jsou splněny určité podmínky (např. zpochybňujete přesnost údajů).\n\nPrávo vznést námitku: Máte právo vznést námitku proti zpracování vašich osobních údajů, pokud je zpracování založeno na oprávněných zájmech nebo pro účely přímého marketingu.\n\nPrávo na přenositelnost údajů: Máte právo získat osobní údaje, které se vás týkají, ve strukturovaném, běžně používaném a strojově čitelném formátu a předat je jinému správci, pokud je zpracování založeno na souhlasu nebo smlouvě a je prováděno automatizovanými prostředky.\n\nPrávo odvolat souhlas: Máte právo kdykoli odvolat svůj souhlas se zpracováním osobních údajů, pokud je zpracování založeno na vašem souhlasu. Odvolání souhlasu nemá vliv na zákonnost zpracování založeného na souhlasu před jeho odvoláním.\n\nJak uplatnit svá práva: Tato práva můžete uplatnit kontaktováním na adrese info@moodpic.app. Vaši žádost vyřídíme v souladu s GDPR a dalšími platnými právními předpisy. Před vyřízením vaší žádosti vás můžeme požádat o prokázání vaší totožnosti.\n\nMáte-li obavy ohledně našeho zpracování vašich osobních údajů, máte právo podat stížnost u dozorového úřadu ve vaší zemi bydliště v EHP/Spojeném království. Pro Českou republiku je to Úřad pro ochranu osobních údajů (ÚOOÚ).',
      'en':
          'If you are a resident of the European Economic Area (EEA) or the United Kingdom, you have the following rights under the GDPR and applicable national laws:\n\nRight of access: You have the right to obtain confirmation as to whether personal data concerning you is being processed and, if so, to access that data and other information.\n\nRight to rectification: You have the right to have inaccurate personal data concerning you rectified without undue delay.\n\nRight to erasure (“right to be forgotten”): You have the right to have personal data concerning you erased without undue delay where certain conditions are met (e.g. the data is no longer necessary for the purposes for which it was collected).\n\nRight to restriction of processing: You have the right to have the processing of your data restricted where certain conditions are met (e.g. you contest the accuracy of the data).\n\nRight to object: You have the right to object to the processing of your personal data where the processing is based on legitimate interests or for direct marketing purposes.\n\nRight to data portability: You have the right to receive personal data concerning you in a structured, commonly used and machine-readable format and to transmit it to another controller, if the processing is based on consent or a contract and is carried out by automated means.\n\nRight to withdraw consent: You have the right to withdraw your consent to the processing of personal data at any time, if the processing is based on your consent. Withdrawal of consent does not affect the lawfulness of processing based on consent before its withdrawal.\n\nHow to exercise your rights: You can exercise these rights by contacting us at info@moodpic.app. We will process your request in accordance with the GDPR and other applicable laws. We may ask you to prove your identity before we can fulfill your request.\n\nIf you have concerns about our processing of your personal data, you have the right to lodge a complaint with the supervisory authority in your country of residence in the EEA/UK. For the Czech Republic, this is the Office for Personal Data Protection (ÚOOÚ).',
    },
    'gcfp1oc5': {
      'ru': '7. Безопасность данных',
      'cs': '7. Zabezpečení dat',
      'en': '7. Data security',
    },
    'w5lf63rf': {
      'ru':
          'Мы внедрили административные, технические и физические меры безопасности, которые помогают защитить вашу персональную информацию. К ним относятся:\n\nШифрование: Мы используем шифрование данных как в состоянии покоя, так и при передаче (например, SSL/TLS для связи).\n\nПсевдонимизация/Анонимизация: Где это возможно и уместно, мы используем псевдонимизированные или анонимизированные данные для аналитических целей.\n\nКонтроль доступа: Мы ограничиваем доступ к вашим персональным данным только тем сотрудникам или подрядчикам, которым необходимо знать их для выполнения своих обязанностей.\n\nБезопасные серверы: Наши услуги размещены на защищенных облачных платформах, которые соответствуют высоким стандартам безопасности.\n\nРегулярное резервное копирование: Мы регулярно создаем резервные копии данных, чтобы предотвратить их потерю.\n\nХотя мы предприняли разумные меры для защиты предоставленной вами персональной информации, имейте в виду, что никакие меры безопасности не являются совершенными или неприступными.',
      'cs':
          'Zavedli jsme administrativní, technická a fyzická bezpečnostní opatření, která pomáhají chránit vaše osobní údaje. Patří mezi ně:\n\nŠifrování: Používáme šifrování dat v klidu i při přenosu (např. SSL/TLS pro komunikaci).\n\nPseudonymizace/anonymizace: Kde je to možné a vhodné, používáme pseudonymizovaná nebo anonymizovaná data pro analytické účely.\n\nŘízení přístupu: Přístup k vašim osobním údajům omezujeme pouze na ty zaměstnance nebo smluvní partnery, kteří je potřebují znát k výkonu své práce.\n\nZabezpečené servery: Naše služby jsou hostovány na zabezpečených cloudových platformách, které splňují vysoké bezpečnostní standardy.\n\nBěžné zálohování: Pravidelně zálohujeme data, abychom zabránili jejich ztrátě.\n\nI když jsme podnikli přiměřené kroky k ochraně osobních údajů, které nám poskytujete, mějte prosím na paměti, že žádná bezpečnostní opatření nejsou dokonalá ani neproniknutelná.',
      'en':
          'We have implemented administrative, technical and physical security measures to help protect your personal information. These include:\n\nEncryption: We use encryption of data both at rest and in transit (e.g. SSL/TLS for communications).\n\nPseudonymization/Anonymization: Where possible and appropriate, we use pseudonymized or anonymized data for analytical purposes.\n\nAccess Control: We limit access to your personal data to only those employees or contractors who need to know it to perform their jobs.\n\nSecure Servers: Our services are hosted on secure cloud platforms that meet high security standards.\n\nRoutine Backups: We regularly back up data to prevent loss.\n\nWhile we have taken reasonable steps to protect the personal information you provide to us, please be aware that no security measures are perfect or impenetrable.',
    },
    'mmqvn9g2': {
      'ru': '8. Конфиденциальность детей',
      'cs': '8. Soukromí dětí',
      'en': '8. Children\'s privacy',
    },
    'yjck3ij8': {
      'ru':
          'Наш сервис не предназначен для лиц младше 16 лет («Дети»). Мы сознательно не собираем личную идентификационную информацию от детей младше 16 лет. Если вы являетесь родителем или опекуном и вам известно, что ваш ребёнок предоставил нам персональные данные, пожалуйста, свяжитесь с нами. Если мы обнаружим, что собрали персональные данные от детей без подтверждения согласия родителей, мы предпримем шаги для удаления этой информации с наших серверов.',
      'cs':
          'Naše Služba není určena osobám mladším 16 let („Děti“). Vědomě neshromažďujeme osobní identifikační údaje od dětí mladších 16 let. Pokud jste rodič nebo zákonný zástupce a víte, že nám vaše dítě poskytlo osobní údaje, kontaktujte nás prosím. Pokud zjistíme, že jsme shromáždili osobní údaje od dětí bez ověření souhlasu rodičů, podnikneme kroky k odstranění těchto údajů z našich serverů.',
      'en':
          'Our Service is not directed to individuals under the age of 16 (“Children”). We do not knowingly collect personal identification information from children under the age of 16. If you are a parent or guardian and you are aware that your child has provided us with personal information, please contact us. If we discover that we have collected personal information from children without verification of parental consent, we will take steps to remove that information from our servers.',
    },
    'f8iz94m8': {
      'ru': '9. Изменения в настоящей Политике конфиденциальности',
      'cs': '9. Změny těchto Zásad ochrany osobních údajů',
      'en': '9. Changes to this Privacy Policy',
    },
    '2ct4k8j8': {
      'ru':
          'Мы можем время от времени обновлять нашу Политику конфиденциальности. Мы будем уведомлять вас о любых изменениях, публикуя новую Политику конфиденциальности на этой странице и обновляя «Дату вступления в силу» вверху. Рекомендуется периодически просматривать эту Политику конфиденциальности на предмет изменений. Изменения в настоящей Политике конфиденциальности вступают в силу после их публикации на этой странице.',
      'cs':
          'Naše Zásady ochrany osobních údajů můžeme čas od času aktualizovat. O všech změnách vás budeme informovat zveřejněním nových Zásad ochrany osobních údajů na této stránce a aktualizací „Datum účinnosti“ v horní části. Doporučujeme vám, abyste si tyto Zásady ochrany osobních údajů pravidelně prohlíželi, zda nedošlo k jejich změnám. Změny těchto Zásad ochrany osobních údajů nabývají účinnosti okamžikem jejich zveřejnění na této stránce.',
      'en':
          'We may update our Privacy Policy from time to time. We will notify you of any changes by posting the new Privacy Policy on this page and updating the “Effective Date” at the top. You are advised to review this Privacy Policy periodically for changes. Changes to this Privacy Policy are effective when they are posted on this page.',
    },
    'qa8bgsf6': {
      'ru': '10. Свяжитесь с нами',
      'cs': '10. Kontaktujte nás',
      'en': '10. Contact us',
    },
    '97d50b6c': {
      'ru':
          'Если у вас есть какие-либо вопросы относительно настоящей Политики конфиденциальности, пожалуйста, свяжитесь с нами по адресу: info@moodpic.app',
      'cs':
          'Máte-li jakékoli dotazy týkající se těchto Zásad ochrany osobních údajů, kontaktujte nás prosím na adrese: info@moodpic.app',
      'en':
          'If you have any questions regarding this Privacy Policy, please contact us at: info@moodpic.app',
    },
    's9bolfwk': {
      'ru': '©',
      'cs': '©',
      'en': '©',
    },
    'cysmd030': {
      'ru': '2025 ',
      'cs': '2025 ',
      'en': '2025 ',
    },
    'g1r7p9xi': {
      'ru': 'Все права защищены ',
      'cs': 'Všechna práva vyhrazena ',
      'en': 'All rights reserved ',
    },
    '8d8casi4': {
      'ru': 'Moodpic',
      'cs': 'Moodpic',
      'en': 'Moodpic',
    },
    'n7ebvnx3': {
      'ru': '®',
      'cs': '®',
      'en': '®',
    },
    'qi7bo9vl': {
      'ru': 'Home',
      'cs': '',
      'en': '',
    },
  },
  // Terms
  {
    'pp636t22': {
      'ru': 'Главная',
      'cs': 'Domov',
      'en': 'Home',
    },
    'zqn5h44n': {
      'ru': 'Мудборд демо',
      'cs': 'Demoverze moodboardu',
      'en': 'Moodboard demo',
    },
    'kl8flmqe': {
      'ru': 'Скачать',
      'cs': 'Stáhnout',
      'en': 'Download',
    },
    'hlqr1uze': {
      'ru': 'Условия и положения',
      'cs': 'Obchodní podmínky',
      'en': 'Terms and Conditions',
    },
    'c2ds9aw9': {
      'ru': 'Дата вступления в силу: 20.7.2025',
      'cs': 'Datum účinnosti: 20. 7. 2025',
      'en': 'Effective Date: 20.7.2025',
    },
    'akph74ui': {
      'ru':
          'Добро пожаловать в Moodpic.app. Настоящие Условия использования («Условия») регулируют ваш доступ и использование нашего мобильного приложения (далее «Приложение») и нашего веб-сайта (далее «Сайт»), предоставляемых Евгенией Кобзевой («мы», «нас», «наш»). Используя Приложение или Сайт, вы подтверждаете, что прочитали, поняли и соглашаетесь соблюдать настоящие Условия. Если вы не согласны с какой-либо частью настоящих Условий, вы не должны использовать Приложение или Сайт.\n\nМы находимся в Чешской Республике. Эти Условия составлены с учетом европейских стандартов для цифровых услуг.',
      'cs':
          'Vítejte na Moodpic.app. Tyto Podmínky použití („Podmínky“) upravují váš přístup k naší mobilní aplikaci („Aplikace“) a našim webovým stránkám („Stránky“), které poskytuje Evgeniya Kobzeva („my“, „nás“ nebo „naše“), a jejich používání. Používáním Aplikace nebo Stránek berete na vědomí, že jste si tyto Podmínky přečetli, porozuměli jim a souhlasíte s tím, že budete vázáni. Pokud s jakoukoli částí těchto Podmínek nesouhlasíte, neměli byste Aplikaci ani Stránky používat.\n\nNacházíme se v České republice. Tyto Podmínky byly vypracovány v souladu s evropskými standardy pro digitální služby.',
      'en':
          'Welcome to Moodpic.app. These Terms of Use (\"Terms\") govern your access to and use of our mobile application (the \"App\") and our website (the \"Site\"), provided by Evgeniya Kobzeva (\"we,\" \"us,\" or \"our\"). By using the App or the Site, you acknowledge that you have read, understood, and agree to be bound by these Terms. If you disagree with any part of these Terms, you should not use the App or the Site.\n\nWe are located in the Czech Republic. These Terms have been drafted in accordance with European standards for digital services.',
    },
    '1kvqgobw': {
      'ru': '1. Согласие с Условиями',
      'cs': '1. Souhlas s Podmínkami',
      'en': '1. Agreement with the Terms',
    },
    'hnepz5ry': {
      'ru':
          'Получая доступ к Приложению или Сайту и используя их, вы подтверждаете, что прочитали, поняли и соглашаетесь соблюдать настоящие Условия, а также нашу Политику конфиденциальности. Если вы не согласны со всеми настоящими Условиями, вам прямо запрещается использовать Приложение и Сайт, и вы должны немедленно прекратить их использование.',
      'cs':
          'Přístupem k Aplikaci nebo Stránkám a jejich používáním berete na vědomí, že jste si přečetli, porozuměli a souhlasíte s těmito Podmínkami a našimi Zásadami ochrany osobních údajů. Pokud se všemi těmito Podmínkami nesouhlasíte, je vám výslovně zakázáno Aplikaci a Stránky používat a musíte je okamžitě přestat používat.',
      'en':
          'By accessing and using the Application or the Site, you acknowledge that you have read, understood and agree to be bound by these Terms and our Privacy Policy. If you do not agree to all of these Terms, you are expressly prohibited from using the Application and the Site and must stop using them immediately.',
    },
    'mozb9uov': {
      'ru': '2. Изменения Условий',
      'cs': '2. Změny podmínek',
      'en': '2. Changes to the Terms',
    },
    '6szob35j': {
      'ru':
          'Мы оставляем за собой право по нашему усмотрению вносить изменения или модификации в настоящие Условия в любое время и по любой причине. Мы уведомим вас о любых изменениях, обновив дату «Дата вступления в силу» настоящих Условий. Вы отказываетесь от любого права получать конкретное уведомление о каждом таком изменении. Вы обязаны периодически просматривать настоящие Условия, чтобы быть в курсе обновлений. Ваше дальнейшее использование Приложения или Сайта после даты публикации пересмотренных Условий будет означать ваше согласие с такими изменениями.',
      'cs':
          'Vyhrazujeme si právo kdykoli a z jakéhokoli důvodu dle vlastního uvážení změnit nebo upravit tyto Podmínky. O všech změnách vás budeme informovat aktualizací data účinnosti těchto Podmínek. Vzdáváte se jakéhokoli práva na doručení zvláštního oznámení o každé takové změně. Je vaší odpovědností pravidelně kontrolovat tyto Podmínky, abyste byli informováni o aktualizacích. Vaše další používání Aplikace nebo Stránek po datu zveřejnění jakýchkoli revidovaných Podmínek bude představovat váš souhlas s těmito změnami.',
      'en':
          'We reserve the right, in our sole discretion, to change or modify these Terms at any time and for any reason. We will notify you about any changes by updating the “Effective Date” date of these Terms. You waive any right to receive specific notice of each such change. It is your responsibility to review these Terms periodically to stay informed of updates. Your continued use of the Application or the Site after the date any revised Terms are posted will constitute your acceptance of such changes.',
    },
    'qby9ygz4': {
      'ru': '3. Пользователи Приложения и Сайта',
      'cs': '3. Uživatelé Aplikace a Stránky',
      'en': '3. Users of the Application and the Site',
    },
    'q8zzadtc': {
      'ru':
          'Приложение и Сайт предназначены для пользователей, достигших возраста 16 лет. Если вам меньше 16 лет, вы не можете использовать Приложение или Сайт. Если вы являетесь родителем или опекуном несовершеннолетнего, использующего Приложение или Сайт, вы соглашаетесь нести полную ответственность за онлайн-поведение такого несовершеннолетнего, контроль доступа к Приложению или Сайту и его использование, а также за последствия любого неправомерного использования.',
      'cs':
          'Aplikace a Stránky jsou určeny pro uživatele starší 16 let. Pokud je vám méně než 16 let, nesmíte Aplikaci ani Stránky používat. Pokud jste rodičem nebo zákonným zástupcem nezletilé osoby používající Aplikaci nebo Stránky, souhlasíte s tím, že nesete plnou odpovědnost za online chování této nezletilé osoby, za kontrolu přístupu k Aplikaci nebo Stránkám a jejich používání a za důsledky jakéhokoli neoprávněného použití.',
      'en':
          'The Application and the Site are intended for users who are at least 16 years of age. If you are under 16, you may not use the Application or the Site. If you are a parent or guardian of a minor using the Application or the Site, you agree to be fully responsible for such minor\'s online conduct, control of access to and use of the Application or the Site, and the consequences of any unauthorized use.',
    },
    '25vqtfgr': {
      'ru': '4. Интеллектуальная собственность',
      'cs': '4. Duševní vlastnictví',
      'en': '4. Intellectual property',
    },
    '48y2w9oh': {
      'ru':
          'Если не указано иное, Приложение и Сайт, включая весь исходный код, базы данных, функциональность, программное обеспечение, дизайн веб-сайтов, аудио, видео, текст, фотографии и графику (далее «Контент»), а также товарные знаки, знаки обслуживания и логотипы, содержащиеся в них (далее «Знаки»), являются нашей собственностью и контролируются нами или лицензированы нами. Они защищены законами об авторском праве и товарных знаках, а также различными другими правами интеллектуальной собственности.',
      'cs':
          'Není-li uvedeno jinak, Aplikace a Stránky, včetně veškerého zdrojového kódu, databází, funkcí, softwaru, designu webových stránek, zvuku, videa, textu, fotografií a grafiky (souhrnně „Obsah“) a ochranných známek, servisních značek a log v nich obsažených (souhrnně „Značky“), jsou naším vlastnictvím a kontrolou naší společnosti nebo nám byly licencovány. Jsou chráněny autorskými právy a zákony o ochranných známkách a různými dalšími právy duševního vlastnictví.',
      'en':
          'Unless otherwise indicated, the Application and the Site, including all source code, databases, functionality, software, website designs, audio, video, text, photographs and graphics (collectively, the “Content”), and the trademarks, service marks and logos contained therein (collectively, the “Marks”), are owned and controlled by us or licensed to us. They are protected by copyright and trademark laws and various other intellectual property rights.',
    },
    '0abfblzo': {
      'ru':
          'Предоставляется личная, непередаваемая, неисключительная, отзывная лицензия на доступ и использование Приложения/Сайта исключительно для ваших личных, некоммерческих целей. Все права, явно не предоставленные вам в отношении Приложения/Сайта, Контента и Знаков, защищены.',
      'cs':
          'Je vám udělena osobní, nepřenosná, nevýhradní a odvolatelná licence k přístupu a používání Aplikace/Stránek výhradně pro vaše osobní, nekomerční účely. Veškerá práva, která vám nejsou výslovně udělena v souvislosti s Aplikací/Stránkami, Obsahem a Značkami, jsou vyhrazena.',
      'en':
          'You are granted a personal, non-transferable, non-exclusive, revocable license to access and use the Application/Site solely for your personal, non-commercial purposes. All rights not expressly granted to you in the Application/Site, Content, and Marks are reserved.',
    },
    'b0dn4i2j': {
      'ru': '5. Представления пользователя',
      'cs': '5. Názory uživatelů',
      'en': '5. User views',
    },
    'jr2aao4e': {
      'ru':
          'Используя Приложение или Сайт, вы заявляете и гарантируете, что: \na) вся предоставленная вами регистрационная информация будет правдивой, точной, актуальной и полной;\nb) вы будете поддерживать точность такой информации и своевременно обновлять такую регистрационную информацию по мере необходимости; \nc) вы обладаете правоспособностью и соглашаетесь соблюдать настоящие Условия;\nd) вы не будете получать доступ к Приложению или Сайту с помощью автоматизированных или нечеловеческих средств, будь то бот, скрипт или иным образом;\ne) вы не будете использовать Приложение или Сайт для каких-либо незаконных или несанкционированных целей;\nf) ваше использование Приложения или Сайта не нарушит никаких применимых законов или нормативных актов.',
      'cs':
          'Používáním Aplikace nebo Stránek prohlašujete a zaručujete, že:\n\na) veškeré registrační informace, které poskytnete, budou pravdivé, přesné, aktuální a úplné;\nb) budete udržovat přesnost těchto informací a v případě potřeby je neprodleně aktualizovat;\nc) máte způsobilost k právním úkonům a souhlasíte s dodržováním těchto Podmínek;\nd) nebudete přistupovat k Aplikaci ani Stránkám automatizovanými ani nelidskými prostředky, ať už prostřednictvím bota, skriptu nebo jinak;\ne) nebudete Aplikaci ani Stránky používat k žádnému nezákonnému nebo neoprávněnému účelu;\nf) vaše používání Aplikace nebo Stránek nebude porušovat žádné platné zákony ani předpisy.',
      'en':
          'By using the Application or the Site, you represent and warrant that: \na) all registration information you provide will be true, accurate, current and complete; \nb) you will maintain the accuracy of such information and promptly update such registration information as necessary; \nc) you have the legal capacity and agree to comply with these Terms; \nd) you will not access the Application or the Site through automated or non-human means, whether through a bot, script or otherwise; \ne) you will not use the Application or the Site for any illegal or unauthorized purpose; \nf) your use of the Application or the Site will not violate any applicable laws or regulations.',
    },
    'aapkz794': {
      'ru': '6. Пользовательский контент',
      'cs': '6. Uživatelský obsah',
      'en': '6. User Content',
    },
    'e8f08p5q': {
      'ru':
          'Вы понимаете, что весь Пользовательский контент, который вы публикуете, передаете или иным образом делаете доступным в Приложении или на Сайте, является вашей исключительной ответственностью. Вы соглашаетесь, что вы будете единолично ответственны за любые убытки или ущерб, связанные с Пользовательским контентом, который вы сделаете доступным.',
      'cs':
          'Berete na vědomí, že veškerý Uživatelský obsah, který zveřejníte, přenesete nebo jinak zpřístupníte v Aplikaci nebo na Stránkách, je výhradně vaší odpovědností. Souhlasíte s tím, že budete výhradně odpovědní za jakoukoli ztrátu nebo škodu související s Uživatelským obsahem, který zpřístupníte.',
      'en':
          'You understand that all User Content that you post, transmit or otherwise make available on the Application or the Site is your sole responsibility. You agree that you will be solely responsible for any loss or damage related to the User Content that you make available.',
    },
    'llp4tfy1': {
      'ru':
          'Вы подтверждаете и гарантируете, что:\na) вы либо являетесь единственным и исключительным владельцем всего Пользовательского контента, либо у вас есть все права, лицензии, согласия и разрешения, необходимые для использования и разрешения нам использования такого Пользовательского контента любым способом, разрешенным настоящими Условиями;\nb) ни Пользовательский контент, ни ваше размещение, загрузка, публикация, отправка или передача Пользовательского контента, ни использование Пользовательского контента нами (или любой его части) не будут нарушать, незаконно присваивать или нарушать патент, авторское право, товарный знак, коммерческую тайну, моральные права или другие права собственности или интеллектуальной собственности третьих лиц, или права на публичное использование или конфиденциальность, или приводить к нарушению любого применимого закона или нормативного акта.',
      'cs':
          'Prohlašujete a zaručujete, že:\na) buď jste výhradním a výhradním vlastníkem veškerého Uživatelského obsahu, nebo máte veškerá práva, licence, souhlasy a povolení, která jsou nezbytná k jeho použití a opravňují nás k jeho použití jakýmkoli způsobem povoleným těmito Podmínkami;\nb) ani Uživatelský obsah, ani Vaše zveřejnění, nahrání, publikování, odesílání nebo přenos Uživatelského obsahu, ani naše použití Uživatelského obsahu (nebo jakékoli jeho části) neporuší, nezneužije ani nenaruší patent, autorská práva, ochrannou známku, obchodní tajemství, morální práva ani jiná vlastnická práva nebo práva duševního vlastnictví třetích stran, ani práva na publicitu nebo soukromí, ani nepovede k porušení jakýchkoli platných zákonů nebo předpisů.',
      'en':
          'You represent and warrant that:\na) you either are the sole and exclusive owner of all User Content or you have all rights, licenses, consents and releases that are necessary to use and to authorize us to use such User Content in any manner permitted by these Terms;\nb) neither the User Content nor your posting, uploading, publishing, sending or transmitting the User Content nor our use of the User Content (or any portion thereof) will infringe, misappropriate or violate any third party\'s patent, copyright, trademark, trade secret, moral rights or other proprietary or intellectual property rights, or rights of publicity or privacy, or result in the violation of any applicable law or regulation.',
    },
    'yk8njuwg': {
      'ru':
          'Вы предоставляете нам неисключительную, безвозмездную, передаваемую, сублицензируемую, всемирную лицензию на использование, хранение, копирование, изменение, создание производных работ, распространение, публикацию, передачу, трансляцию, публичное исполнение и публичную демонстрацию Пользовательского контента во всех форматах и на всех каналах распространения, известных сейчас или разработанных позже, для целей эксплуатации, продвижения и улучшения Приложения и Сайта.',
      'cs':
          'Udělujete nám nevýhradní, bezplatnou, převoditelnou, sublicencovatelnou, celosvětovou licenci k používání, ukládání, kopírování, úpravám, vytváření odvozených děl, distribuci, publikování, přenosu, vysílání, veřejnému provádění a veřejnému zobrazování Uživatelského obsahu ve všech formátech a prostřednictvím všech distribučních kanálů, které jsou nyní známé nebo později vyvinuté, za účelem provozování, propagace a vylepšování Aplikace a Stránek.',
      'en':
          'You grant us a non-exclusive, royalty-free, transferable, sublicensable, worldwide license to use, store, copy, modify, create derivative works from, distribute, publish, transmit, broadcast, publicly perform and publicly display the User Content in all formats and through all distribution channels now known or later developed for the purpose of operating, promoting and improving the Application and the Site.',
    },
    'irgkxz9k': {
      'ru': '7. Запрещенная деятельность',
      'cs': '7. Zakázané činnosti',
      'en': '7. Prohibited activities',
    },
    'sfzlq3wz': {
      'ru':
          'Вы не можете получать доступ к Приложению или Сайту или использовать их для каких-либо иных целей, кроме тех, для которых мы их предоставляем. Приложение и Сайт не могут использоваться в связи с какими-либо коммерческими проектами, кроме тех, которые специально одобрены или утверждены нами.',
      'cs':
          'K Aplikaci ani k Stránkám nesmíte přistupovat ani je používat k žádnému jinému účelu, než ke kterému je zpřístupňujeme. Aplikace a Stránky nesmí být používány v souvislosti s žádnými komerčními aktivitami, s výjimkou těch, které jsou námi výslovně schváleny.',
      'en':
          'You may not access or use the Application or the Site for any purpose other than that for which we make them available. The Application and the Site may not be used in connection with any commercial endeavors except those that are specifically endorsed or approved by us.',
    },
    'mh0rfdc3': {
      'ru':
          'В качестве пользователя Приложения или Сайта вы соглашаетесь не:\n\nСистематически извлекать данные или другой контент из Приложения или Сайта для создания или компиляции, прямо или косвенно, коллекции, компиляции, базы данных или каталога без письменного разрешения от нас.\n\nОсуществлять несанкционированное использование Приложения или Сайта, включая сбор имен пользователей и/или адресов электронной почты пользователей с помощью электронных или других средств с целью рассылки нежелательной почты.\n\nИспользовать Приложение или Сайт для рекламы или предложения продажи товаров и услуг.\n\nОбходить, отключать или иным образом вмешиваться в функции, связанные с безопасностью Приложения или Сайта, включая функции, которые предотвращают или ограничивают использование или копирование любого Контента или обеспечивают соблюдение ограничений на использование Приложения и/\nили Контента.\n\nУчаствовать в несанкционированном создании фреймов или ссылок на Приложение или Сайт.\n\nВмешиваться, нарушать или создавать чрезмерную нагрузку на Приложение или Сайт, или сети или службы, подключенные к Приложению или Сайту.\n\nКопировать или адаптировать программное обеспечение Приложения или Сайта, включая, помимо прочего, Flash, PHP, HTML, JavaScript или другой код.\n\nДекодировать, декомпилировать, дизассемблировать или вскрывать любую часть программного обеспечения, составляющего Приложение или Сайт.\n\nИспользовать Приложение или Сайт в любой попытке конкурировать с нами или иным образом использовать Контент для любых коммерческих целей.',
      'cs':
          'Jako uživatel Aplikace nebo Stránek souhlasíte s tím, že nebudete:\n\nSystematicky získávat data nebo jiný obsah z Aplikace nebo Stránek za účelem přímého či nepřímého vytváření nebo kompilace kolekce, kompilace, databáze nebo adresáře bez našeho písemného souhlasu.\n\nProvádět jakékoli neoprávněné používání Aplikace nebo Stránek, včetně shromažďování uživatelských jmen a/nebo e-mailových adres uživatelů elektronickými nebo jinými prostředky za účelem odesílání nevyžádaných e-mailů.\n\nPoužívat Aplikaci nebo Stránky k inzerci nebo nabízení k prodeji zboží nebo služeb.\n\nObcházet, deaktivovat nebo jinak zasahovat do bezpečnostních funkcí Aplikace nebo Stránek, včetně funkcí, které brání nebo omezují používání nebo kopírování jakéhokoli Obsahu nebo vynucují omezení používání Aplikace a/nebo Obsahu.\n\nZapojovat se do neoprávněného rámování nebo odkazování na Aplikaci nebo Stránky.\n\nZasahovat do Aplikace nebo Stránek, narušovat je nebo vytvářet nepřiměřenou zátěž, nebo sítě či služby připojené k Aplikaci nebo Stránkám.\n\nKopírovat nebo upravovat software Aplikace nebo Stránek, včetně, ale nikoli výhradně, Flashe, PHP, HTML, JavaScriptu nebo jiného kódu.\n\nDekódovat, dekompilovat, disassemblovat nebo zpětně analyzovat jakýkoli software tvořící Aplikaci nebo Stránky.\n\nPoužívat Aplikaci nebo Stránky v jakémkoli pokusu o konkurenceschopnost s námi nebo jinak využívat Obsah pro jakékoli komerční účely.',
      'en':
          'As a user of the App or the Site, you agree not to:\n\nSystematically retrieve data or other content from the App or the Site to create or compile, directly or indirectly, a collection, compilation, database, or directory without written permission from us.\n\nMake any unauthorized use of the App or the Site, including collecting usernames and/or email addresses of users by electronic or other means for the purpose of sending unsolicited email.\n\nUse the App or the Site to advertise or offer to sell goods or services.\n\nCircumvent, disable, or otherwise interfere with security-related features of the App or the Site, including features that prevent or restrict the use or copying of any Content or enforce limitations on the use of the App and/or the Content.\n\nEngage in unauthorized framing of or linking to the App or the Site.\n\nInterfere with, disrupt, or create an undue burden on the App or the Site, or the networks or services connected to the App or the Site.\n\nCopy or adapt the software of the Application or the Site, including but not limited to Flash, PHP, HTML, JavaScript or other code.\n\nDecode, decompile, disassemble or reverse engineer any of the software comprising the Application or the Site.\n\nUse the Application or the Site in any attempt to compete with us or otherwise exploit the Content for any commercial purposes.',
    },
    't0x4j9tb': {
      'ru': '8. Сторонние веб-сайты и контент',
      'cs': '8. Webové stránky a obsah třetích stran',
      'en': '8. Third Party Websites and Content',
    },
    '3h7ykh2t': {
      'ru':
          'Приложение и Сайт могут содержать ссылки на другие веб-сайты («Сторонние веб-сайты»), а также статьи, фотографии, текст, графику, изображения, дизайн, музыку, звук, видео, информацию, программное обеспечение и другой контент, принадлежащий или исходящий от третьих лиц («Сторонний контент»). Мы не исследуем, не отслеживаем и не проверяем Сторонние веб-сайты и Сторонний контент на точность, полноту или надёжность, и мы не несём ответственности за какие-либо Сторонние веб-сайты, доступ к которым осуществляется через Приложение или Сайт, или за любой Сторонний контент, опубликованный в Приложении, на Сайте, или доступный через них. Вы используете Сторонние веб-сайты и Сторонний контент на свой страх и риск, и вам следует ознакомиться с применимыми условиями и политиками, включая политику конфиденциальности, любого веб-сайта, на который вы переходите из Приложения или Сайта.',
      'cs':
          'Aplikace a Stránky mohou obsahovat odkazy na jiné webové stránky („webové stránky třetích stran“), jakož i články, fotografie, text, grafiku, obrázky, design, hudbu, zvuk, video, informace, software a další obsah patřící třetím stranám nebo pocházející od třetích stran („obsah třetích stran“). Webové stránky třetích stran a obsah třetích stran neprověřujeme, nemonitorujeme ani nekontrolujeme z hlediska přesnosti, úplnosti nebo spolehlivosti a neneseme odpovědnost za žádné webové stránky třetích stran, ke kterým se dostanete prostřednictvím Aplikace nebo Stránek, ani za žádný obsah třetích stran zveřejněný nebo dostupný prostřednictvím Aplikace, Stránek nebo na nich. Používání webových stránek třetích stran a obsahu třetích stran je na vaše vlastní riziko a měli byste si prostudovat příslušné podmínky a zásady, včetně zásad ochrany osobních údajů, všech webových stránek, na které přejdete z Aplikace nebo Stránek.',
      'en':
          'The Application and the Site may contain links to other websites (“Third-Party Websites”) as well as articles, photographs, text, graphics, pictures, designs, music, sound, video, information, software and other content belonging to or originating from third parties (“Third-Party Content”). Third-Party Websites and Third-Party Content are not investigated, monitored or checked for accuracy, completeness or reliability by us, and we are not responsible for any Third-Party Websites accessed through the Application or the Site or for any Third-Party Content posted on or available through the Application, the Site or on them. Your use of Third-Party Websites and Third-Party Content is at your own risk and you should review the applicable terms and policies, including the privacy policy, of any website to which you navigate from the Application or the Site.',
    },
    '5xuk1zqo': {
      'ru': '9. Управление Приложением и Сайтом',
      'cs': '9. Správa aplikací a webů',
      'en': '9. Application and Site Management',
    },
    '3pyjnp0j': {
      'ru':
          'Мы оставляем за собой право, но не обязанность: \na) отслеживать Приложение и Сайт на предмет нарушений настоящих Условий;\nb) предпринимать соответствующие юридические действия против любого, кто по нашему единоличному усмотрению нарушает закон или настоящие Условия, включая, помимо прочего, сообщение о таком пользователе правоохранительным органам;\nc) по нашему единоличному усмотрению и без ограничений отказать, ограничить доступ, ограничить доступность или отключить (в той мере, в какой это технологически осуществимо) любой из ваших вкладов или любую их часть;\nd) по нашему единоличному усмотрению и без ограничений, уведомления или ответственности удалить из Приложения и Сайта или иным образом отключить все файлы и контент, которые имеют чрезмерный размер или каким-либо образом обременительны для наших систем;\ne) иным образом управлять Приложением и Сайтом способом, предназначенным для защиты наших прав и собственности и облегчения надлежащего функционирования Приложения и Сайта.',
      'cs':
          'Vyhrazujeme si právo, nikoli však povinnost:\n\na) monitorovat Aplikaci a Stránky z hlediska porušení těchto Podmínek;\nb) podniknout příslušné právní kroky proti komukoli, kdo dle našeho výhradního uvážení poruší zákon nebo tyto Podmínky, včetně, ale bez omezení, nahlášení takového uživatele orgánům činným v trestním řízení;\nc) dle našeho výhradního uvážení a bez omezení odmítnout, omezit přístup k, omezit dostupnost nebo deaktivovat (v rozsahu technologicky proveditelném) jakýkoli z vašich Příspěvků nebo jakoukoli jejich část;\nd) dle našeho výhradního uvážení a bez omezení, oznámení nebo odpovědnosti odstranit z Aplikace a Stránek nebo jinak deaktivovat všechny soubory a obsah, které jsou nadměrně velké nebo jakýmkoli způsobem zatěžují naše systémy;\ne) jinak spravovat Aplikaci a Stránky způsobem určeným k ochraně našich práv a majetku a k usnadnění řádného fungování Aplikace a Stránek.',
      'en':
          'We reserve the right, but not the obligation, to: \na) monitor the App and the Site for violations of these Terms; \nb) take appropriate legal action against anyone who, in our sole discretion, violates the law or these Terms, including without limitation, reporting such user to law enforcement authorities; \nc) in our sole discretion and without limitation, refuse, restrict access to, limit the availability of, or disable (to the extent technologically feasible) any of your Contributions or any portion thereof; \nd) in our sole discretion and without limitation, notice, or liability, remove from the App and the Site or otherwise disable all files and content that are excessive in size or are in any way burdensome to our systems; \ne) otherwise manage the App and the Site in a manner designed to protect our rights and property and to facilitate the proper functioning of the App and the Site.',
    },
    '558ne17n': {
      'ru': '10. Политика конфиденциальности',
      'cs': '10. Zásady ochrany osobních údajů',
      'en': '10. Privacy Policy',
    },
    'gghs79tc': {
      'ru':
          'Мы заботимся о конфиденциальности данных и безопасности. Пожалуйста, ознакомьтесь с нашей Политикой конфиденциальности. Используя Приложение или Сайт, вы соглашаетесь соблюдать нашу Политику конфиденциальности, которая включена в настоящие Условия посредством ссылки.',
      'cs':
          'Záleží nám na ochraně osobních údajů a jejich zabezpečení. Prostudujte si prosím naše Zásady ochrany osobních údajů. Používáním Aplikace nebo Stránek souhlasíte s tím, že budete vázáni našimi Zásadami ochrany osobních údajů, které jsou odkazem začleněny do těchto Podmínek.',
      'en':
          'We care about data privacy and security. Please review our Privacy Policy. By using the Application or the Site, you agree to be bound by our Privacy Policy, which is incorporated into these Terms by reference.',
    },
    'b6spsts5': {
      'ru': '11. Срок действия и прекращение действия',
      'cs': '11. Doba trvání a ukončení',
      'en': '11. Term and Termination',
    },
    'pfof7ptp': {
      'ru':
          'Настоящие Условия остаются в полной силе до тех пор, пока вы используете Приложение или Сайт. БЕЗ ОГРАНИЧЕНИЯ КАКИХ-ЛИБО ДРУГИХ ПОЛОЖЕНИЙ НАСТОЯЩИХ УСЛОВИЙ, МЫ ОСТАВЛЯЕМ ЗА СОБОЙ ПРАВО ПО НАШЕМУ ЕДИНОЛИЧНОМУ УСМОТРЕНИЮ И БЕЗ УВЕДОМЛЕНИЯ ИЛИ ОТВЕТСТВЕННОСТИ ОТКАЗАТЬ В ДОСТУПЕ И ИСПОЛЬЗОВАНИИ ПРИЛОЖЕНИЯ И САЙТА (ВКЛЮЧАЯ БЛОКИРОВКУ ОПРЕДЕЛЕННЫХ IP-АДРЕСОВ) ЛЮБОМУ ЛИЦУ ПО ЛЮБОЙ ПРИЧИНЕ ИЛИ БЕЗ ПРИЧИНЫ, ВКЛЮЧАЯ, ПОМИМО ПРОЧЕГО, НАРУШЕНИЕ ЛЮБОГО ПОЛОЖЕНИЯ ИЛИ ЗАВЕРЕНИЯ, СОДЕРЖАЩЕГОСЯ В НАСТОЯЩИХ УСЛОВИЯХ ИЛИ В ЛЮБОМ ПРИМЕНИМОМ ЗАКОНЕ ИЛИ НОРМАТИВНОМ АКТЕ. МЫ МОЖЕМ ПРЕКРАТИТЬ ВАШЕ ИСПОЛЬЗОВАНИЕ ИЛИ УЧАСТИЕ В ПРИЛОЖЕНИИ И САЙТЕ ИЛИ УДАЛИТЬ ЛЮБОЙ КОНТЕНТ ИЛИ ИНФОРМАЦИЮ, КОТОРЫЕ ВЫ ОПУБЛИКОВАЛИ, В ЛЮБОЕ ВРЕМЯ, БЕЗ ПРЕДУПРЕЖДЕНИЯ, ПО НАШЕМУ ЕДИНОЛИЧНОМУ УСМОТРЕНИЮ.',
      'cs':
          'Tyto Podmínky zůstávají v plné platnosti a účinnosti po celou dobu vašeho používání Aplikace nebo Stránek. ANIŽ BYLA OMEZENA JAKÁKOLI DALŠÍ USTANOVENÍ TĚCHTO PODMÍNEK, SI VYHRAZUJEME PRÁVO, DLE NAŠEHO VLASTNÍHO UVÁŽENÍ A BEZ UPOZORNĚNÍ NEBO ODPOVĚDNOSTI, ODMÍTNOUT PŘÍSTUP K APLIKACI A STRÁNKÁM A JEJICH POUŽÍVÁNÍ (VČETNĚ BLOKOVÁNÍ URČITÝCH IP ADRES) JAKÉKOLI OSOBE Z JAKÉHOKOLI DŮVODU NEBO BEZ DŮVODU, VČETNĚ, ALE NEJEN, PORUŠENÍ JAKÉHOKOLI USTANOVENÍ NEBO PROHLÁŠENÍ OBSAŽENÉHO V TĚCHTO PODMÍNKÁCH NEBO JAKÉHOKOLI PŘÍSLUŠNÉHO ZÁKONA NEBO PŘEDPISU. MŮŽEME KDYKOLIV UKONČIT VAŠE POUŽÍVÁNÍ NEBO ÚČAST V APLIKACI A STRÁNKÁCH NEBO SMAZAT JAKÝKOLI OBSAH NEBO INFORMACE, KTERÉ JSTE ZVEŘEJNILI, A TO KDYKOLIV, BEZ VAROVÁNÍ, DLE NAŠEHO VLASTNÍHO UVÁŽENÍ.',
      'en':
          'These Terms will remain in full force and effect while you use the Application or the Site. WITHOUT LIMITING ANY OTHER PROVISION OF THESE TERMS, WE RESERVE THE RIGHT TO, IN OUR SOLE DISCRETION AND WITHOUT NOTICE OR LIABILITY, DENY ACCESS TO AND USE OF THE APP AND THE SITE (INCLUDING BLOCKING CERTAIN IP ADDRESSES), TO ANY PERSON FOR ANY REASON OR FOR NO REASON, INCLUDING, BUT NOT LIMITED TO, VIOLATION OF ANY PROVISION OR REPRESENTATION CONTAINED IN THESE TERMS OR ANY APPLICABLE LAW OR REGULATION. WE MAY TERMINATE YOUR USE OR PARTICIPATION IN THE APP AND SITE OR DELETE ANY CONTENT OR INFORMATION THAT YOU POSTED AT ANY TIME, WITHOUT WARNING, IN OUR SOLE DISCRETION.',
    },
    'pzzcdk5e': {
      'ru':
          'Если мы прекратим или приостановим действие вашей учётной записи по какой-либо причине, вам запрещается регистрировать и создавать новую учётную запись под вашим именем, вымышленным именем или именем любой третьей стороны, даже если вы можете действовать от имени третьей стороны. В дополнение к прекращению или приостановлению действия вашей учётной записи, мы оставляем за собой право предпринять соответствующие юридические действия, включая, помимо прочего, гражданские, уголовные и судебные иски.',
      'cs':
          'Pokud z jakéhokoli důvodu ukončíme nebo pozastavíme váš účet, je vám zakázáno registrovat se nebo vytvářet nový účet pod svým jménem, fiktivním jménem nebo jménem jakékoli třetí strany, a to i v případě, že jednáte jménem této třetí strany. Kromě ukončení nebo pozastavení vašeho účtu si vyhrazujeme právo podniknout příslušné právní kroky, včetně mimo jiné občanskoprávního, trestního a soudního zákazu.',
      'en':
          'If we terminate or suspend your account for any reason, you are prohibited from registering or creating a new account under your name, a fictitious name, or the name of any third party, even if you may be acting on behalf of the third party. In addition to terminating or suspending your account, we reserve the right to take appropriate legal action, including without limitation pursuing civil, criminal, and injunctive redress.',
    },
    'k0locne2': {
      'ru': '12. Отказ от гарантий',
      'cs': '12. Vyloučení záruk',
      'en': '12. Disclaimer of warranties',
    },
    '14773qkb': {
      'ru':
          'ПРИЛОЖЕНИЕ И САЙТ ПРЕДОСТАВЛЯЮТСЯ ВАМ НА УСЛОВИЯХ «КАК ЕСТЬ» И «КАК ДОСТУПНО». В МАКСИМАЛЬНОЙ СТЕПЕНИ, РАЗРЕШЕННОЙ ЗАКОНОМ, МЫ ОТКАЗЫВАЕМСЯ ОТ ВСЕХ ГАРАНТИЙ, ЯВНЫХ ИЛИ ПОДРАЗУМЕВАЕМЫХ, В СВЯЗИ С ПРИЛОЖЕНИЕМ И САЙТОМ И ВАШИМ ИСПОЛЬЗОВАНИЕМ, ВКЛЮЧАЯ, ПОМИМО ПРОЧЕГО, ПОДРАЗУМЕВАЕМЫЕ ГАРАНТИИ КОММЕРЧЕСКОЙ ЦЕННОСТИ, ПРИГОДНОСТИ ДЛЯ ОПРЕДЕЛЕННОЙ ЦЕЛИ И ОТСУТСТВИЯ НАРУШЕНИЙ. МЫ НЕ ДАЕМ НИКАКИХ ГАРАНТИЙ ИЛИ ЗАВЕРЕНИЙ ОТНОСИТЕЛЬНО ТОЧНОСТИ ИЛИ ПОЛНОТЫ КОНТЕНТА ПРИЛОЖЕНИЯ ИЛИ САЙТА ИЛИ КОНТЕНТА ЛЮБЫХ ВЕБ-САЙТОВ, СВЯЗАННЫХ С ПРИЛОЖЕНИЕМ ИЛИ САЙТОМ, И МЫ НЕ БУДЕМ НЕСТИ ОТВЕТСТВЕННОСТЬ ЗА ЛЮБЫЕ (1) ОШИБКИ, ОШИБКИ ИЛИ НЕТОЧНОСТИ КОНТЕНТА И МАТЕРИАЛОВ, (2) ЛЮБОЙ ВРЕД ЛИЧНОСТИ ИЛИ ИМУЩЕСТВУ, ЛЮБОГО ХАРАКТЕРА, ВЫЗВАННЫЙ ВАШИМ ДОСТУПОМ К ПРИЛОЖЕНИЮ И САЙТУ И ИСПОЛЬЗОВАНИЕМ, (3) ЛЮБОЙ НЕСАНКЦИОНИРОВАННЫЙ ДОСТУП ИЛИ ИСПОЛЬЗОВАНИЕ НАШИХ ЗАЩИЩЕННЫХ СЕРВЕРОВ И/ИЛИ ЛЮБОЙ И ВСЕЙ ЛИЧНОЙ ИНФОРМАЦИИ И/ИЛИ ФИНАНСОВОЙ ИНФОРМАЦИИ, ХРАНЯЩЕЙСЯ НА НИХ, (4) ЛЮБОЕ ПРЕРЫВАНИЕ ИЛИ ПРЕКРАЩЕНИЕ ПЕРЕДАЧИ НА ПРИЛОЖЕНИЕ ИЛИ С САЙТА, (5) ЛЮБЫЕ ОШИБКИ, ВИРУСЫ, ТРОЯНСКИЕ КОНИ ИЛИ ПОДОБНЫЕ ВЕЩИ, КОТОРЫЕ МОГУТ БЫТЬ ПЕРЕДАНЫ ЧЕРЕЗ ПРИЛОЖЕНИЕ ИЛИ САЙТ ЛЮБОЙ ТРЕТЬЕЙ СТОРОНОЙ, И/ИЛИ (6) ЛЮБЫЕ ОШИБКИ ИЛИ УПУЩЕНИЯ В ЛЮБОМ КОНТЕНТЕ И МАТЕРИАЛАХ ИЛИ ЗА ЛЮБЫЕ УБЫТКИ ИЛИ УЩЕРБ ЛЮБОГО РОДА, ПОНЕСЕННЫЕ В РЕЗУЛЬТАТЕ ИСПОЛЬЗОВАНИЯ ЛЮБОГО КОНТЕНТА, ОПУБЛИКОВАННОГО, ПЕРЕДАННОГО ИЛИ ИНЫМ ОБРАЗОМ ДОСТУПНОГО ЧЕРЕЗ ПРИЛОЖЕНИЕ ИЛИ САЙТ.',
      'cs':
          'APLIKACE A WEBOVÉ STRÁNKY JSOU VÁM POSKYTOVÁNY „TAK, JAK JSOU“ A „JAK JSOU K DISPOZICI“. V MAXIMÁLNÍM ROZSAHU POVOLENÉM ZÁKONEM SE ZŘÍKÁME VEŠKERÝCH ZÁRUK, AŤ UŽ VÝSLOVNÝCH NEBO PŘEDPOKLÁDANÝCH, V SOUVISLOSTI S APLIKACÍ A WEBOVÝMI STRÁNKAMI A JEJICH POUŽÍVÁNÍM, VČETNĚ, MIMO JINÉHO, PŘEDPOKLÁDANÝCH ZÁRUK OBCHODOVATELNOSTI, VHODNOSTI PRO URČITÝ ÚČEL A NEPORUŠENÍ PRÁV. NEPOSKYTUJEME ŽÁDNÉ ZÁRUKY ANI PROHLÁŠENÍ OHLEDNĚ PŘESNOSTI NEBO ÚPLNOSTI OBSAHU APLIKACE NEBO STRÁNEK ANI OBSAHU WEBOVÝCH STRÁNEK ODKAZOVANÝCH S APLIKACÍ NEBO STRÁNKAMI A NEPŘEBEREME ŽÁDNOU ODPOVĚDNOST ZA ŽÁDNÉ (1) CHYBY, OMYLY NEBO NEPŘESNOSTI OBSAHU A MATERIÁLŮ, (2) JAKÉKOLI ÚJMY NA ZRANĚNÍ OSOB NEBO ŠKODY NA MAJETKU JAKÉKOLI POVAHY, KTERÉ VYPLÝVAJÍ Z VAŠEHO PŘÍSTUPU K APLIKACI NEBO STRÁNKÁM A JEJICH POUŽÍVÁNÍ, (3) JAKÝKOLI NEOPRÁVNĚNÝ PŘÍSTUP K NAŠIM BEZPEČNÝM SERVERŮM A/NEBO VŠECH OSOBNÍCH INFORMACÍ A/NEBO FINANČNÍCH INFORMACÍ V NĚCH ULOŽENÝCH, SERVERŮM A/NEBO VŠECH OSOBNÍCH INFORMACÍ A/NEBO FINANČNÍCH INFORMACÍ V NĚCH ULOŽENÝCH, (4) JAKÉKOLI PŘERUŠENÍ NEBO ZASTAVENÍ PŘENOSU DO APLIKACE NEBO STRÁNEK NEBO Z NĚCH, (5) JAKÉKOLI CHYBY, VIRY, TROJSKÉ KONĚ NEBO PODOBNÉ VĚCI, KTERÉ MOHOU BÝT PŘENÁŠENY DO APLIKACE NEBO STRÁNKY NEBO JEJÍM PROSTŘEDNICTVÍM JAKOUKOLI TŘETÍ STRANOU, A/NEBO (6) JAKÉKOLI CHYBY NEBO OPOMENUTÍ V JAKÉMKOLI OBSAHU A MATERIÁLECH NEBO ZA JAKOUKOLI ZTRÁTU NEBO ŠKODU JAKÉHOKOLI DRUHU VZNIKLOU V DŮSLEDKU POUŽITÍ JAKÉHOKOLI OBSAHU NEBO MATERIÁLŮ V NĚM OBSAŽENÝCH, POUŽITÍ JAKÉHOKOLI OBSAHU ZVEŘEJNĚNÉHO, PŘENOSOVANÉHO NEBO JINAK Zpřístupněného PROSTŘEDNICTVÍM APLIKACE NEBO STRÁNEK.',
      'en':
          'THE APPLICATION AND SITE ARE PROVIDED TO YOU ON AN “AS IS” AND “AS AVAILABLE” BASIS. TO THE FULLEST EXTENT PERMITTED BY LAW, WE DISCLAIM ALL WARRANTIES, EXPRESS OR IMPLIED, IN CONNECTION WITH THE APPLICATION AND SITE AND YOUR USE THEREOF, INCLUDING, WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE, AND NON-INFRINGEMENT. WE MAKE NO WARRANTIES OR REPRESENTATIONS ABOUT THE ACCURACY OR COMPLETENESS OF THE APP OR SITE’S CONTENT OR THE CONTENT OF ANY WEBSITES LINKED TO THE APP OR SITE AND WE WILL ASSUME NO LIABILITY OR RESPONSIBILITY FOR ANY (1) ERRORS, MISTAKES, OR INACCURACIES OF CONTENT AND MATERIALS, (2) ANY INJURY TO PERSONAL INJURY OR PROPERTY, OF ANY NATURE WHATSOEVER, RESULTING FROM YOUR ACCESS TO AND USE OF THE APP OR SITE, (3) ANY UNAUTHORIZED ACCESS TO OR USE OF OUR SECURE SERVERS AND/OR ANY AND ALL PERSONAL INFORMATION AND/OR FINANCIAL INFORMATION STORED THEREIN, SERVERS AND/OR ANY AND ALL PERSONAL INFORMATION AND/OR FINANCIAL INFORMATION STORED THEREIN, (4) ANY INTERRUPTION OR CESSATION OF TRANSMISSION TO OR FROM THE APP OR THE SITE, (5) ANY BUGS, VIRUSES, TROJAN HORSES, OR THE SIMILAR THING WHICH MAY BE TRANSMITTED TO OR THROUGH THE APP OR THE SITE BY ANY THIRD PARTY, AND/OR (6) ANY ERRORS OR OMISSIONS IN ANY CONTENT AND MATERIALS OR FOR ANY LOSS OR DAMAGE OF ANY KIND INCURRED AS A RESULT OF THE USE OF ANY CONTENT OR MATERIALS CONTAINED THEREIN, USE OF ANY CONTENT POSTED, TRANSMITTED OR OTHERWISE MADE AVAILABLE THROUGH THE APPLICATION OR SITE.',
    },
    'gzlmf0qo': {
      'ru': '13. Ограничение ответственности',
      'cs': '13. Omezení odpovědnosti',
      'en': '13. Limitation of Liability',
    },
    'syavxkto': {
      'ru':
          'НИ ПРИ КАКИХ ОБСТОЯТЕЛЬСТВАХ МЫ ИЛИ НАШИ ДИРЕКТОРЫ, СОТРУДНИКИ ИЛИ АГЕНТЫ НЕ БУДЕМ НЕСТИ ОТВЕТСТВЕННОСТЬ ПЕРЕД ВАМИ ИЛИ ЛЮБОЙ ТРЕТЬЕЙ СТОРОНОЙ ЗА ЛЮБОЙ ПРЯМОЙ, КОСВЕННЫЙ, КОСВЕННЫЙ, ПОБОЧНЫЙ, СПЕЦИАЛЬНЫЙ ИЛИ КАРАТЕЛЬНЫЙ УЩЕРБ, ВКЛЮЧАЯ УПУЩЕННУЮ ПРИБЫЛЬ, ПОТЕРЮ ДОХОДА, ПОТЕРЮ ДАННЫХ ИЛИ ДРУГИЕ УБЫТКИ, ВОЗНИКАЮЩИЕ ИЗ ВАШЕГО ИСПОЛЬЗОВАНИЯ ПРИЛОЖЕНИЯ И САЙТА, ДАЖЕ ЕСЛИ МЫ БЫЛИ УВЕДОМЛЕНЫ О ВОЗМОЖНОСТИ ТАКОГО УЩЕРБА. НЕСМОТРЯ НА ПРОТИВОПОЛОЖНЫЕ ПОЛОЖЕНИЯ, СОДЕРЖАЩИЕСЯ В НАСТОЯЩЕМ ДОКУМЕНТЕ, НАША ОТВЕТСТВЕННОСТЬ ПЕРЕД ВАМИ ПО ЛЮБОЙ ПРИЧИНЕ И НЕЗАВИСИМО ОТ ФОРМЫ ИСКА ВСЕГДА БУДЕТ ОГРАНИЧЕНА СУММОЙ 25 евро ИЛИ СУММОЙ, КОТОРУЮ ВЫ ЗАПЛАТИЛИ НАМ ЗА УСЛУГИ ЗА ПОСЛЕДНИЕ ШЕСТЬ (6) МЕСЯЦЕВ ДО ЛЮБОГО ПРИЧИНЕНИЯ ВРЕДА, В ЗАВИСИМОСТИ ОТ ТОГО, КАКАЯ СУММА БОЛЬШЕ. НЕКОТОРЫЕ ЗАКОНЫ ШТАТОВ НЕ ДОПУСКАЮТ ОГРАНИЧЕНИЙ ПОДРАЗУМЕВАЕМЫХ ГАРАНТИЙ ИЛИ ИСКЛЮЧЕНИЯ ИЛИ ОГРАНИЧЕНИЯ ОПРЕДЕЛЕННЫХ УБЫТКОВ. ЕСЛИ ЭТИ ЗАКОНЫ ПРИМЕНЯЮТСЯ К ВАМ, НЕКОТОРЫЕ ИЛИ ВСЕ ВЫШЕУКАЗАННЫЕ ОТКАЗЫ ОТ ОТВЕТСТВЕННОСТИ ИЛИ ОГРАНИЧЕНИЯ МОГУТ НЕ ПРИМЕНЯТЬСЯ К ВАМ, И ВЫ МОЖЕТЕ ИМЕТЬ ДОПОЛНИТЕЛЬНЫЕ ПРАВА.',
      'cs':
          'V ŽÁDNÉM PŘÍPADĚ NEBUDEME MY ANI NAŠI ŘEDITELÉ, ZAMĚSTNANCI ANI ZÁSTUPCI ODPOVĚDNI VŮČI VÁM ANI ŽÁDNÉ TŘETÍ STRANĚ ZA ŽÁDNÉ PŘÍMÉ, NEPŘÍMÉ, NÁSLEDNÉ, NÁHODNÉ, ZVLÁŠTNÍ NEBO TRESTNÍ ŠKODY, VČETNĚ UŠLÉHO ZISKŮ, UŠLÝCH PŘÍJMŮ, ZTRÁTY DAT NEBO JINÝCH ŠKOD VZNIKLÝCH V DŮSLEDKU VAŠEHO POUŽÍVÁNÍ APLIKACE A STRÁNEK, ATO I V PŘÍPADĚ, ŽE JSME BYLI NA MOŽNOST TAKOVÝCH ŠKOD UPOZORNĚNI. BEZ OHLEDU NA COKOLIV USTANOVENÍ, KTERÁ SOUDĚJÍ V PROTICHU TOMUTO OBSAŽENÁ, BUDE NAŠE ODPOVĚDNOST VŮČI VÁM Z JAKÉKOLI PŘÍČINY A BEZ OHLEDU NA FORMU ŽALOBY VŽDY OMEZENA NA VYŠŠÍ ČÁSTKU Z ČÁSTKY 25 EUR NEBO ČÁSTKU, KTEROU JSTE NÁM ZAPLATILI ZA SLUŽBU V POSLEDNÍCH ŠESTÍCH (6) MĚSÍCÍCH PŘED VZNIKEM ŠKODY. ZÁKONY NĚKTERÝCH STÁTŮ NEPOVOLUJÍ OMEZENÍ PŘEDPOKLÁDANÝCH ZÁRUK ANI VYLOUČENÍ ČI OMEZENÍ URČITÝCH ŠKOD. POKUD SE NA VÁS TYTO ZÁKONY VZTAHUJÍ, NĚKTERÁ NEBO VŠECHNA VÝŠE UVEDENÁ PROHLÁŠENÍ NEBO OMEZENÍ SE NA VÁS NEMUSEJÍ VZTAHOVAT A MŮŽETE MÍT DALŠÍ PRÁVA.',
      'en':
          'IN NO EVENT WILL WE OR OUR DIRECTORS, EMPLOYEES OR AGENTS BE LIABLE TO YOU OR ANY THIRD PARTY FOR ANY DIRECT, INDIRECT, CONSEQUENTIAL, INCIDENTAL, SPECIAL OR PUNITIVE DAMAGES, INCLUDING LOST PROFITS, LOST REVENUE, LOSS OF DATA OR OTHER DAMAGES ARISING FROM YOUR USE OF THE APPLICATION AND SITE, EVEN IF WE HAVE BEEN ADVISED OF THE POSSIBILITY OF SUCH DAMAGES. NOTWITHSTANDING ANYTHING TO THE CONTRARY CONTAINED HEREIN, OUR LIABILITY TO YOU FOR ANY CAUSE WHATSOEVER AND REGARDLESS OF THE FORM OF THE ACTION, WILL AT ALL TIMES BE LIMITED TO THE GREATER OF EUR 25 OR THE AMOUNT YOU PAID US FOR THE SERVICE IN THE PAST SIX (6) MONTHS PRIOR TO ANY DAMAGE ARISING. CERTAIN STATE LAWS DO NOT ALLOW LIMITATIONS ON IMPLIED WARRANTIES OR THE EXCLUSION OR LIMITATION OF CERTAIN DAMAGES. IF THESE LAWS APPLY TO YOU, SOME OR ALL OF THE ABOVE DISCLAIMERS OR LIMITATIONS MAY NOT APPLY TO YOU, AND YOU MAY HAVE ADDITIONAL RIGHTS.',
    },
    'pvobr3e2': {
      'ru': '14. Возмещение ущерба',
      'cs': '14. Náhrada škody',
      'en': '14. Compensation for damages',
    },
    'ijnuo997': {
      'ru':
          'Вы соглашаетесь защищать, возмещать ущерб и ограждать нас, включая наших дочерних компаний, аффилированных лиц и всех наших соответствующих должностных лиц, агентов, партнеров и сотрудников, от любых потерь, ущерба, ответственности, претензий или требований, включая разумные гонорары адвокатов и расходы, предъявленные любой третьей стороной в связи с:\na) использованием вами Приложения и Сайта;\nb) нарушением настоящих Условий;\nc) любым нарушением ваших заявлений и гарантий, изложенных в настоящих Условиях;\nd) вашим нарушением прав третьей стороны, включая, помимо прочего, права интеллектуальной собственности; или\ne) любым явно вредоносным действием в отношении любого другого пользователя Приложения или Сайта, с которым вы связались через Приложение или Сайт. \n\nНесмотря на вышеизложенное, мы оставляем за собой право за ваш счет взять на себя исключительную защиту и контроль над любым вопросом, по которому вы обязаны возместить нам ущерб, и вы соглашаетесь сотрудничать с нашей защитой таких претензий. Мы приложим разумные усилия, чтобы уведомить вас о любой такой претензии, действии или разбирательстве, на которое распространяется это возмещение, как только узнаем о нем.',
      'cs':
          'Souhlasíte s tím, že nás, včetně našich dceřiných společností, přidružených společností a všech našich příslušných vedoucích pracovníků, zástupců, partnerů a zaměstnanců, budete bránit, odškodňovat a chránit před jakoukoli ztrátou, škodou, odpovědností, nárokem nebo požadavkem, včetně přiměřených poplatků a výdajů za právní zastoupení, které uplatní jakákoli třetí strana v důsledku nebo vyplývající z:\n\na) vašeho používání Aplikace a Stránek;\nb) vašeho porušení těchto Podmínek;\nc) jakéhokoli porušení vašich prohlášení a záruk v těchto Podmínkách;\nd) vašeho porušení práv třetí strany, včetně, ale nikoli výhradně, práv duševního vlastnictví; nebo\ne) jakéhokoli zjevně škodlivého jednání vůči jakémukoli jinému uživateli Aplikace nebo Stránek, se kterým jste se spojili prostřednictvím Aplikace nebo Stránek.\n\nBez ohledu na výše uvedené si vyhrazujeme právo na vaše náklady převzít výhradní obhajobu a kontrolu nad jakoukoli záležitostí, za kterou jste povinni nás odškodnit, a souhlasíte se spoluprací na naší obhajobě takových nároků. Vynaložíme přiměřené úsilí, abychom vás o jakémkoli takovém nároku, žalobě nebo řízení, na které se vztahuje toto odškodnění, informovali, jakmile se o něm dozvíme.',
      'en':
          'You agree to defend, indemnify, and hold us harmless, including our subsidiaries, affiliates, and all of our respective officers, agents, partners, and employees, from and against any loss, damage, liability, claim, or demand, including reasonable attorneys\' fees and expenses, made by any third party due to or arising out of:\na) your use of the App and the Site;\nb) your breach of these Terms;\nc) any breach of your representations and warranties in these Terms;\nd) your violation of the rights of a third party, including but not limited to intellectual property rights; or\ne) any patently harmful act towards any other user of the App or the Site with whom you have connected through the App or the Site.\n\nNotwithstanding the foregoing, we reserve the right, at your expense, to assume the exclusive defense and control of any matter for which you are required to indemnify us, and you agree to cooperate with our defense of such claims. We will use reasonable efforts to notify you of any such claim, action, or proceeding which is subject to this indemnification upon becoming aware of it.',
    },
    '5rscxcbl': {
      'ru': '15. Регулирующее законодательство и разрешение споров',
      'cs': '15. Rozhodné právo a řešení sporů',
      'en': '15. Governing Law and Dispute Resolution',
    },
    'q91l7bxh': {
      'ru':
          'Настоящие Условия регулируются и толкуются в соответствии с законодательством Чешской Республики, без учета её коллизионных норм. Любой спор, возникающий из или в связи с настоящими Условиями, будет рассматриваться в судах Чешской Республики.',
      'cs':
          'Tyto Podmínky se řídí a vykládají v souladu s právními předpisy České republiky, bez ohledu na ustanovení o kolizi právních norem. Veškeré spory vyplývající z těchto Podmínek nebo v souvislosti s nimi budou projednávány u soudů České republiky.',
      'en':
          'These Terms shall be governed by and construed in accordance with the laws of the Czech Republic, without regard to its conflict of law provisions. Any dispute arising out of or in connection with these Terms shall be heard in the courts of the Czech Republic.',
    },
    '2lh3l1x6': {
      'ru': '16. Специальные условия для пользователей Apple App Store',
      'cs': '16. Zvláštní podmínky pro uživatele Apple App Storu',
      'en': '16. Special terms for Apple App Store users',
    },
    'lgxzs9mg': {
      'ru':
          'Если вы загрузили Приложение из Apple App Store, применяются следующие дополнительные условия:',
      'cs':
          'Pokud jste si aplikaci stáhli z Apple App Storu, platí následující dodatečné podmínky:',
      'en':
          'If you downloaded the Application from the Apple App Store, the following additional terms apply:',
    },
    '2wed791t': {
      'ru': '16.1. Подтверждение',
      'cs': '16.1. Potvrzení',
      'en': '16.1. Confirmation',
    },
    'v9ifxq66': {
      'ru':
          'Вы подтверждаете, что настоящие Условия заключены между вами и владельцем приложения Ievgeniia Kobzeva (Moodpic.app), а не с Apple Inc. («Apple»). Ievgeniia Kobzeva, а не Apple, несёт единоличную ответственность за Приложение и его содержимое.',
      'cs':
          'Berete na vědomí, že tyto Podmínky jsou uzavřeny mezi vámi a vlastníkem aplikace Ievgeniia Kobzeva (Moodpic.app), a nikoli se společností Apple Inc. („Apple“). Za Aplikaci a její obsah nese výhradní odpovědnost Ievgeniia Kobzeva, nikoli Apple.',
      'en':
          'You acknowledge that these Terms are concluded between you and the owner of the Ievgeniia Kobzeva app (Moodpic.app), and not with Apple Inc. (\"Apple\"). Ievgeniia Kobzeva, not Apple, is solely responsible for the App and its content.',
    },
    '39tjpvyw': {
      'ru': '16.2. Объём лицензии',
      'cs': '16.2. Rozsah licence',
      'en': '16.2. Scope of the license',
    },
    'g68s1tre': {
      'ru':
          'Лицензия, предоставленная вам для использования Приложения, ограничена непередаваемой лицензией на использование Приложения на любых устройствах с брендом Apple, которыми вы владеете или управляете, и в соответствии с Правилами использования, изложенными в Условиях предоставления услуг Apple Media Services. Такое Приложение не может быть доступно и не может  использоваться другими учётными записями, связанными с покупателем через Семейный доступ или корпоративные закупки.',
      'cs':
          'Licence, která vám byla udělena k používání Aplikace, je omezena na nepřenosnou licenci k používání Aplikace na jakýchkoli zařízeních značky Apple, která vlastníte nebo ovládáte, a v souladu s Pravidly používání stanovenými v Podmínkách služby Apple Media Services. K této Aplikaci nelze přistupovat ani ji nelze používat z jiných účtů spojených s kupujícím prostřednictvím Sdílení pro rodinu nebo hromadných nákupů.',
      'en':
          'The license granted to you to use the App is limited to a non-transferable license to use the App on any Apple-branded devices you own or control, and in accordance with the Usage Rules set forth in the Apple Media Services Terms of Service. This App may not be accessed or used by other accounts associated with the purchaser through Family Sharing or volume purchasing.',
    },
    'xmefr3zt': {
      'ru': '16.3. Техническое обслуживание и поддержка',
      'cs': '16.3. Údržba a podpora',
      'en': '16.3. Maintenance and Support',
    },
    '4tipxor2': {
      'ru':
          'Мы несём единоличную ответственность за предоставление любых услуг по техническому обслуживанию и поддержке в отношении Приложения, как указано в настоящих Условиях или как требуется применимым законодательством. Вы подтверждаете, что Apple не имеет никаких обязательств по предоставлению каких-либо услуг по техническому обслуживанию и поддержке в отношении Приложения.',
      'cs':
          'Neseme výhradní odpovědnost za poskytování veškerých služeb údržby a podpory týkajících se Aplikace, jak je uvedeno v těchto Podmínkách nebo jak to vyžadují platné právní předpisy. Berete na vědomí, že společnost Apple nemá žádnou povinnost poskytovat jakékoli služby údržby a podpory týkající se Aplikace.',
      'en':
          'We are solely responsible for providing any maintenance and support services with respect to the App as specified in these Terms or as required by applicable law. You acknowledge that Apple has no obligation whatsoever to provide any maintenance and support services with respect to the App.',
    },
    'd44a73vb': {
      'ru': '16.4. Гарантии',
      'cs': '16.4. Záruky',
      'en': '16.4. Guarantees',
    },
    'p37xgibp': {
      'ru':
          'Мы несём единоличную ответственность за любые гарантии на продукт, будь то явные или подразумеваемые законом, в той степени, в которой они не были эффективно отклонены. В случае, если Приложение не соответствует какой-либо применимой гарантии, вы можете уведомить Apple, и Apple вернёт вам покупную цену Приложения. В максимальной степени, разрешенной применимым законодательством, Apple не будет иметь никаких других гарантийных обязательств в отношении Приложения, и любые другие претензии, убытки, обязательства, ущерб, расходы или издержки, связанные с любым несоблюдением какой-либо гарантии, будут нашей единоличной ответственностью.',
      'cs':
          'Neseme výhradní odpovědnost za jakékoli záruky na produkt, ať už výslovné nebo implicitní ze zákona, v rozsahu, v jakém nejsou účinně vyloučeny. Pokud Aplikace nesplňuje žádnou příslušnou záruku, můžete o tom informovat společnost Apple a společnost Apple vám vrátí kupní cenu Aplikace. V maximálním rozsahu povoleném platnými právními předpisy nebude mít společnost Apple žádné další záruční povinnosti týkající se Aplikace a jakékoli další nároky, ztráty, závazky, škody, náklady nebo výdaje související s jakýmkoli nedodržením jakékoli záruky budou naší výhradní odpovědností.',
      'en':
          'We are solely responsible for any product warranties, whether express or implied by law, to the extent they are not effectively disclaimed. If the App fails to conform to any applicable warranty, you may notify Apple, and Apple will refund the purchase price of the App to you. To the maximum extent permitted by applicable law, Apple will have no other warranty obligation with respect to the App, and any other claims, losses, liabilities, damages, costs, or expenses related to any failure to conform to any warranty will be our sole responsibility.',
    },
    'auekacsa': {
      'ru': '16.5. Претензии по продукту',
      'cs': '16.5. Prohlášení o produktech',
      'en': '16.5. Product Claims',
    },
    'zgyci1k5': {
      'ru':
          'Вы и мы подтверждаем, что мы, а не Apple, несём ответственность за рассмотрение любых претензий с вашей стороны или любой третьей стороны, касающихся Приложения или вашего владения и/или использования Приложения, включая, но не ограничиваясь: (i) претензиями об ответственности за качество продукции; (ii) любыми претензиями о том, что Приложение не соответствует каким-либо применимым юридическим или нормативным требованиям; и (iii) претензиями, возникающими в соответствии с законодательством о защите прав потребителей, конфиденциальности или аналогичным законодательством.',
      'cs':
          'Vy i my bereme na vědomí, že my, a nikoli společnost Apple, jsme zodpovědní za řešení jakýchkoli nároků vznesených vámi nebo jakoukoli třetí stranou týkajících se Aplikace nebo vašeho držení a/nebo používání Aplikace, včetně, ale nikoli výhradně: (i) nároků z odpovědnosti za škodu způsobenou vadou výrobku; (ii) jakéhokoli nároku, že Aplikace nesplňuje žádné platné právní nebo regulační požadavky; a (iii) nároků vyplývajících z právních předpisů na ochranu spotřebitele, soukromí nebo podobných právních předpisů.',
      'en':
          'You and we acknowledge that we, and not Apple, are responsible for addressing any claims by you or any third party relating to the App or your possession and/or use of the App, including, but not limited to: (i) product liability claims; (ii) any claim that the App fails to conform to any applicable legal or regulatory requirement; and (iii) claims arising under consumer protection, privacy, or similar legislation.',
    },
    'mqb6oprj': {
      'ru': '16.6. Права интеллектуальной собственности',
      'cs': '16.6. Práva duševního vlastnictví',
      'en': '16.6. Intellectual Property Rights',
    },
    'nw931b5x': {
      'ru':
          'Вы и мы подтверждаем, что в случае любой претензии третьей стороны о том, что Приложение или ваше владение и использование Приложения нарушает права интеллектуальной собственности этой третьей стороны, мы, а не Apple, будем нести единоличную ответственность за расследование, защиту, урегулирование и выполнение любой такой претензии о нарушении прав интеллектуальной собственности.',
      'cs':
          'Vy i my bereme na vědomí, že v případě jakéhokoli nároku třetí strany, že Aplikace nebo vaše držení a používání Aplikace porušuje práva duševního vlastnictví této třetí strany, budeme za vyšetřování, obhajobu, urovnání a vyřízení jakéhokoli takového nároku na porušení duševního vlastnictví výhradně odpovědní my, a nikoli společnost Apple.',
      'en':
          'You and we acknowledge that in the event of any third party claim that the Application or your possession and use of the Application infringes that third party\'s intellectual property rights, we, and not Apple, will be solely responsible for the investigation, defense, settlement and discharge of any such intellectual property infringement claim.',
    },
    '9454r4dk': {
      'ru': '16.7. Юридическое соответствие',
      'cs': '16.7. Dodržování právních předpisů',
      'en': '16.7. Legal Compliance',
    },
    'meaky1fl': {
      'ru':
          'Вы заявляете и гарантируете, что: (i) вы не находитесь в стране, на которую распространяется эмбарго правительства США или которая была обозначена правительством США как страна, «поддерживающая терроризм»; и (ii) вы не включены ни в какой список запрещённых или ограниченных сторон правительства США.',
      'cs':
          'Prohlašujete a zaručujete, že: (i) se nenacházíte v zemi, na kterou se vztahuje embargo vlády USA, nebo která byla vládou USA označena za zemi „podporující terorismus“; a (ii) nejste uvedeni na žádném seznamu zakázaných nebo omezených stran vedeném vládou USA.',
      'en':
          'You represent and warrant that: (i) you are not located in a country that is subject to a U.S. government embargo, or that has been designated by the U.S. government as a “terrorist supporting” country; and (ii) you are not listed on any U.S. government list of prohibited or restricted parties.',
    },
    '83s0x1k2': {
      'ru': '16.8. Условия соглашения третьих сторон',
      'cs': '16.8. Podmínky smlouvy s třetí stranou',
      'en': '16.8. Third-party agreement terms',
    },
    'k22f98p1': {
      'ru':
          'Вы должны соблюдать применимые условия соглашений третьих сторон при использовании Приложения, например, если у вас есть приложение VoIP, вы не должны нарушать условия вашего соглашения о беспроводной передаче данных при использовании Приложения.',
      'cs':
          'Při používání Aplikace musíte dodržovat příslušné smluvní podmínky třetích stran, například pokud máte aplikaci VoIP, nesmíte při používání Aplikace porušovat podmínky vaší smlouvy o bezdrátových datech.',
      'en':
          'You must comply with applicable third party terms of agreement when using the Application, for example, if you have a VoIP application, you must not violate the terms of your wireless data agreement when using the Application.',
    },
    'k8tmxnqh': {
      'ru': '16.9. Выгодоприобретатель третьей стороны',
      'cs': '16.9. Třetí příjemce',
      'en': '16.9. Third-party beneficiary',
    },
    'c0d6a3mu': {
      'ru':
          'Вы и мы признаём и соглашаемся, что Apple и дочерние компании Apple являются сторонними выгодоприобретателями настоящих Условий, и что после вашего принятия условий настоящих Условий Apple будет иметь право (и будет считаться, что она приняла это право) обеспечивать соблюдение настоящих Условий в отношении вас в качестве стороннего выгодоприобретателя.',
      'cs':
          'Vy i my bereme na vědomí a souhlasíme s tím, že společnost Apple a dceřiné společnosti Apple jsou třetími stranami, které jsou oprávněnou třetí stranou těchto Podmínek, a že po vašem přijetí těchto Podmínek bude mít společnost Apple právo (a bude se mít za to, že toto právo přijala) vymáhat tyto Podmínky vůči vám jako oprávněné třetí straně.',
      'en':
          'You and we acknowledge and agree that Apple and Apple\'s subsidiaries are third-party beneficiaries of these Terms, and that, upon your acceptance of these Terms, Apple will have the right (and will be deemed to have accepted the right) to enforce these Terms against you as a third-party beneficiary.',
    },
    'aps73mmq': {
      'ru': '17. Разное',
      'cs': '17. Různé',
      'en': '17. Miscellaneous',
    },
    'unazumxo': {
      'ru':
          'Настоящие Условия и любые политики или операционные правила, опубликованные нами в Приложении или на Сайте, составляют полное соглашение и взаимопонимание между вами и нами. Наша неспособность реализовать или принудить к строгому соблюдению любого права или положения настоящих Условий не означает отказ от такого права или положения. Настоящие Условия действуют в максимально допустимой степени, разрешенной законом. Мы можем передать любые или все наши права и обязанности любому третьему лицу в любое время. Мы не несем ответственности за любые убытки, ущерб, задержки или бездействие, вызванные какой-либо причиной, находящейся вне нашего разумного контроля. Если какое-либо положение или часть положения настоящих Условий будет признано незаконным, недействительным или неисполнимым, это положение или часть положения считается отделимым от настоящих Условий и не влияет на действительность и применимость любых остальных положений. В результате использования Приложения или Сайта между вами и нами не возникают отношения совместного предприятия, партнерства, трудоустройства или агентства. Вы соглашаетесь, что настоящие Условия не будут толковаться против нас на основании их составления. Вы настоящим отказываетесь от любых и всех возражений, которые могут возникнуть у вас в связи с электронной формой настоящих Условий и отсутствием подписи сторон для выполнения настоящих Условий.',
      'cs':
          'Tyto Podmínky a jakékoli zásady nebo provozní pravidla zveřejněné námi v Aplikaci nebo na Stránkách představují úplnou dohodu a porozumění mezi vámi a námi. Naše neuplatnění nebo nevymáhání striktního plnění jakéhokoli práva nebo ustanovení těchto Podmínek nepředstavuje zřeknutí se takového práva nebo ustanovení. Tyto Podmínky platí v maximálním rozsahu povoleném zákonem. Kdykoli můžeme postoupit kterákoli nebo všechna naše práva a povinnosti jakékoli třetí straně. Neneseme odpovědnost za žádné ztráty, škody, zpoždění nebo nečinnost způsobené jakoukoli příčinou mimo naši přiměřenou kontrolu. Pokud se jakékoli ustanovení nebo část ustanovení těchto Podmínek ukáže jako nezákonné, neplatné nebo nevymahatelné, toto ustanovení nebo část ustanovení se považuje za oddělitelné od těchto Podmínek a neovlivňuje platnost a vymahatelnost zbývajících ustanovení. V důsledku vašeho používání Aplikace nebo Stránek mezi vámi a námi neexistuje žádný společný podnik, partnerství, pracovní poměr ani zastoupení. Souhlasíte s tím, že tyto Podmínky nebudou vykládány v našem neprospěch z důvodu jejich formulace. Tímto se vzdáváte veškerých nároků na obranu, které můžete mít na základě elektronické formy těchto Podmínek a absence podpisu těchto Podmínek ze strany smluvních stran.',
      'en':
          'These Terms and any policies or operating rules posted by us on the App or the Site constitute the entire agreement and understanding between you and us. Our failure to exercise or enforce strict performance of any right or provision of these Terms shall not constitute a waiver of such right or provision. These Terms operate to the maximum extent permitted by law. We may assign any or all of our rights and obligations to any third party at any time. We will not be liable for any loss, damage, delay, or failure to act caused by any cause beyond our reasonable control. If any provision or part of a provision of these Terms is determined to be unlawful, void, or unenforceable, that provision or part of the provision is deemed severable from these Terms and does not affect the validity and enforceability of any remaining provisions. No joint venture, partnership, employment, or agency relationship exists between you and us as a result of your use of the App or the Site. You agree that these Terms will not be construed against us by reason of their drafting. You hereby waive any and all defenses you may have based on the electronic form of these Terms and the lack of signing by the parties hereto to execute these Terms.',
    },
    'mlk962ku': {
      'ru': '18. Свяжитесь с нами',
      'cs': '18. Kontaktujte nás',
      'en': '18. Contact us',
    },
    'jby04ad1': {
      'ru':
          'Если у вас есть вопросы или комментарии относительно настоящих Условий, пожалуйста, свяжитесь с нами по адресу: info@moodpic.app',
      'cs':
          'Máte-li jakékoli dotazy nebo připomínky týkající se těchto Podmínek, kontaktujte nás prosím na adrese: info@moodpic.app',
      'en':
          'If you have any questions or comments regarding these Terms, please contact us at: info@moodpic.app',
    },
    'x5mgsegr': {
      'ru': '©',
      'cs': '©',
      'en': '©',
    },
    '4mt0d3fo': {
      'ru': '2025 ',
      'cs': '2025 ',
      'en': '2025 ',
    },
    'qndvf4zs': {
      'ru': 'Все права защищены ',
      'cs': 'Všechna práva vyhrazena ',
      'en': 'All rights reserved ',
    },
    'ek4yzcji': {
      'ru': 'Moodpic',
      'cs': 'Moodpic',
      'en': 'Moodpic',
    },
    'stftidz3': {
      'ru': '®',
      'cs': '®',
      'en': '®',
    },
    'rodhv7g5': {
      'ru': 'Home',
      'cs': '',
      'en': '',
    },
  },
  // Reset
  {
    'mjl4il8v': {
      'ru': 'Возможности',
      'cs': 'Funkce',
      'en': 'Features',
    },
    'hcv1a46d': {
      'ru': 'Мудборд демо',
      'cs': 'Demoverze moodboardu',
      'en': 'Moodboard demo',
    },
    'mvtd7t9v': {
      'ru': 'Контакты',
      'cs': 'Kontakty',
      'en': 'Contacts',
    },
    'zc1tj143': {
      'ru': 'Скачать',
      'cs': 'Stáhnout',
      'en': 'Download',
    },
    '0lk4g9pd': {
      'ru': 'Сброс пароля',
      'cs': 'Obnovení hesla',
      'en': 'Password reset',
    },
    'xekr8yhw': {
      'ru':
          'Чтобы завершить сброс пароля, пожалуйста, введите и подтвердите ваш новый пароль, затем нажмите Отправить.',
      'cs':
          'Pro dokončení obnovení hesla zadejte a potvrďte své nové heslo a poté klepněte na Odeslat.',
      'en':
          'To complete your password reset, please enter and confirm your new password, then tap Submit.',
    },
    'sm4n11i4': {
      'ru': 'Новый пароль',
      'cs': 'Nové heslo',
      'en': 'New password',
    },
    'fb24ab13': {
      'ru': 'Подтвердите пароль',
      'cs': 'Potvrdit heslo',
      'en': 'Confirm password',
    },
    'ivn1pkbj': {
      'ru': 'Отправить',
      'cs': 'Odeslat',
      'en': 'Submit',
    },
    '3jjhk80e': {
      'ru': 'Новый пароль обязателен',
      'cs': 'Nové heslo je povinné',
      'en': 'New password is required',
    },
    'y9utirh5': {
      'ru': 'Максимум 30 символов',
      'cs': 'Maximálně 30 znaků',
      'en': 'Maximum 30 characters allowed',
    },
    'vu3auzne': {
      'ru': 'Please choose an option from the dropdown',
      'cs': '',
      'en': '',
    },
    '90tb8tq2': {
      'ru': 'Подтвердите пароль обязателен',
      'cs': 'Potvrzení hesla je povinné',
      'en': 'Confirm password is required',
    },
    '0isw0ngp': {
      'ru': 'Максимум 30 символов',
      'cs': 'Maximálně 30 znaků',
      'en': 'Max allowed 30 symbols',
    },
    'qnz6atem': {
      'ru': 'Please choose an option from the dropdown',
      'cs': '',
      'en': '',
    },
    '2u2id0a3': {
      'ru': '©',
      'cs': '©',
      'en': '©',
    },
    'bingmogy': {
      'ru': '2025 ',
      'cs': '2025 ',
      'en': '2025 ',
    },
    'xq74f7q4': {
      'ru': 'Все права защищены ',
      'cs': 'Všechna práva vyhrazena ',
      'en': 'All rights reserved ',
    },
    'pro1rzyd': {
      'ru': 'Moodpic',
      'cs': 'Moodpic',
      'en': 'Moodpic',
    },
    '6jl5a538': {
      'ru': '®',
      'cs': '®',
      'en': '®',
    },
    'lf8elocx': {
      'ru': 'Политика конфиденциальности',
      'cs': 'Zásady ochrany osobních údajů',
      'en': 'Privacy Policy',
    },
    'q5p3iu1d': {
      'ru': 'Условия использования',
      'cs': 'Obchodní podmínky',
      'en': 'Terms and Conditions',
    },
    '59uxrpwi': {
      'ru': 'Home',
      'cs': '',
      'en': '',
    },
  },
  // Success
  {
    '8vct948a': {
      'ru': 'Возможности',
      'cs': 'Funkce',
      'en': 'Features',
    },
    'cpc8vams': {
      'ru': 'Мудборд демо',
      'cs': 'Demoverze moodboardu',
      'en': 'Moodboard demo',
    },
    'hkaxslsg': {
      'ru': 'Контакты',
      'cs': 'Kontakty',
      'en': 'Contacts',
    },
    'ksay4oxs': {
      'ru': 'Скачать',
      'cs': 'Stáhnout',
      'en': 'Download',
    },
    'o4tt6cj4': {
      'ru': 'Успешно!',
      'cs': 'Úspěšně!',
      'en': 'Success!',
    },
    '6gq7z690': {
      'ru': 'Ваш пароль успешно обновлен.',
      'cs': 'Vaše heslo bylo úspěšně aktualizováno.',
      'en': 'Your password has been successfully updated.',
    },
    'u0zxvrx3': {
      'ru':
          'Теперь вы можете вернуться в приложение и использовать свой новый пароль.',
      'cs': 'Nyní se můžete vrátit do aplikace a použít své nové heslo.',
      'en': 'You can now return to the app and use your new password.',
    },
    'h4yirou4': {
      'ru': '©',
      'cs': '©',
      'en': '©',
    },
    'r2wem5if': {
      'ru': '2025 ',
      'cs': '2025 ',
      'en': '2025 ',
    },
    'jqm4npvp': {
      'ru': 'Все права защищены ',
      'cs': 'Všechna práva vyhrazena ',
      'en': 'All rights reserved ',
    },
    'erha4wwz': {
      'ru': 'Moodpic',
      'cs': 'Moodpic',
      'en': 'Moodpic',
    },
    'gxuf280i': {
      'ru': '®',
      'cs': '®',
      'en': '®',
    },
    'jl3msyks': {
      'ru': 'Политика конфиденциальности',
      'cs': 'Zásady ochrany osobních údajů',
      'en': 'Privacy Policy',
    },
    '7vpssxye': {
      'ru': 'Условия использования',
      'cs': 'Obchodní podmínky',
      'en': 'Terms and Conditions',
    },
    'sgwjyu2j': {
      'ru': 'Home',
      'cs': '',
      'en': '',
    },
  },
  // BlogPage1
  {
    'izo24rwe': {
      'ru': 'Page Title',
      'cs': '',
      'en': '',
    },
    'gkrdubcn': {
      'ru': 'Home',
      'cs': '',
      'en': '',
    },
  },
  // Contacts
  {
    'pm7njq0h': {
      'ru': 'Главная',
      'cs': 'Domov',
      'en': 'Home',
    },
    'ki4ur197': {
      'ru': 'Мудборд демо',
      'cs': 'Demoverze moodboardu',
      'en': 'Moodboard demo',
    },
    'qci8b6xn': {
      'ru': 'Скачать',
      'cs': 'Stáhnout',
      'en': 'Download',
    },
    'qkfepud2': {
      'ru': 'Свяжитесь с нами',
      'cs': 'Kontaktujte nás',
      'en': 'Contact us',
    },
    'p7hjzkly': {
      'ru':
          'Мы будем рады услышать от вас! Если у вас есть вопросы, отзывы или нужна поддержка, пожалуйста, свяжитесь с нами, используя контактные данные ниже.',
      'cs':
          'Rádi bychom od vás slyšeli! Pokud máte jakékoli dotazy, zpětnou vazbu nebo potřebujete podporu, kontaktujte nás prosím pomocí níže uvedených možností.',
      'en':
          'We\'d love to hear from you! If you have any questions, feedback, or need support, please reach out using the contact options below.',
    },
    'o94lf755': {
      'ru': 'Напишите нам',
      'cs': 'Napište nám',
      'en': 'Email us',
    },
    '6wa8u45j': {
      'ru': 'info@moodpic.app',
      'cs': 'info@moodpic.app',
      'en': 'info@moodpic.app',
    },
    'phu2indf': {
      'ru': 'Подпишитесь на нас',
      'cs': 'Sledujte nás',
      'en': 'Follow us',
    },
    '7zwcnsqy': {
      'ru': '@evakobz',
      'cs': '@evakobz',
      'en': '@evakobz',
    },
    'vu4idyxf': {
      'ru': '©',
      'cs': '©',
      'en': '©',
    },
    'bex9zr0z': {
      'ru': '2025 ',
      'cs': '2025 ',
      'en': '2025 ',
    },
    'zisyhrvx': {
      'ru': 'Все права защищены ',
      'cs': 'Všechna práva vyhrazena ',
      'en': 'All rights reserved ',
    },
    'r09kkpd2': {
      'ru': 'Moodpic',
      'cs': 'Moodpic',
      'en': 'Moodpic',
    },
    'cx10s6p7': {
      'ru': '®',
      'cs': '®',
      'en': '®',
    },
    '0xfpqiul': {
      'ru': 'Home',
      'cs': '',
      'en': '',
    },
  },
  // MDBDEV
  {
    'ev9zaw4n': {
      'ru': 'DEVELOPMENT',
      'cs': 'DEVELOPMENT',
      'en': 'DEVELOPMENT',
    },
    'dei5gazz': {
      'ru': '©',
      'cs': '©',
      'en': '©',
    },
    'x2vyhw2u': {
      'ru': '2025 ',
      'cs': '2025 ',
      'en': '2025 ',
    },
    'gtncrbgm': {
      'ru': 'Все права защищены ',
      'cs': 'Všechna práva vyhrazena',
      'en': 'All rights reserved',
    },
    'rt3cacih': {
      'ru': 'Moodpic',
      'cs': 'Moodpic',
      'en': 'Moodpic',
    },
    '3btl0zco': {
      'ru': '®',
      'cs': '®',
      'en': '®',
    },
    'ozdvdlow': {
      'ru': 'Политика конфиденциальности',
      'cs': 'Zásady ochrany osobních údajů',
      'en': 'Privacy Policy',
    },
    '3z2s833e': {
      'ru': 'Условия использования',
      'cs': 'Obchodní podmínky',
      'en': 'Terms and Conditions',
    },
    'f2wtid13': {
      'ru': 'Home',
      'cs': '',
      'en': '',
    },
  },
  // DataRemoval
  {
    'jwn0xdm8': {
      'ru': 'Главная',
      'cs': 'Domov',
      'en': 'Home',
    },
    'sw0tmkrx': {
      'ru': 'Мудборд демо',
      'cs': 'Demoverze moodboardu',
      'en': 'Moodboard demo',
    },
    't8lgv1qo': {
      'ru': 'Скачать',
      'cs': 'Stáhnout',
      'en': 'Download',
    },
    'syn2c35r': {
      'ru': 'Удаление данных',
      'cs': 'Smazání dat',
      'en': 'Data removal',
    },
    '47jzil4a': {
      'ru': 'Как удалить аккаунт Moodpic ?',
      'cs': 'Jak smazat účet Moodpic ?',
      'en': 'How to delete your Moodpic account ?',
    },
    '3xq4klxk': {
      'ru':
          'Если вы хотите удалить свой аккаунт Moodpic и связанные с ним данные, вы можете воспользоваться одним из вариантов:',
      'cs':
          'Pokud si přejete smazat svůj účet Moodpic a s ním související data, můžete použít jednu z následujících možností:',
      'en':
          'If you want to delete your Moodpic account and associated data, you can use one of the following options:',
    },
    '8hwp6trl': {
      'ru': '1) Через мобильное приложение (рекомендуется)',
      'cs': 'V mobilní aplikaci (doporučeno)',
      'en': '1) From the mobile app (recommended)',
    },
    '5vuxv42o': {
      'ru':
          '- Откройте Moodpic → Мой профиль → Редактировать профиль → Удалить аккаунт.\n- Подтвердите действие в приложении — после подтверждения мы начнём обработку запроса.',
      'cs':
          '- Otevřete Moodpic → Můj profil → Upravit profil → Smazat účet.\n- Potvrďte akci v aplikaci. Po potvrzení zahájíme zpracování vašeho požadavku.',
      'en':
          '- Open Moodpic → My profile → Edit profile → Delete account.\n- Follow the on-screen instructions to confirm deletion. After you confirm, we will begin processing your request.',
    },
    'm1iyafvx': {
      'ru': '2) По электронной почте',
      'cs': '2) E-mailem',
      'en': '2) By email',
    },
    'mtf2pzua': {
      'ru':
          '- Отправьте письмо на info@moodipic.app с темой: «Удалить мой аккаунт Moodpic».\n- Укажите email, привязанный к аккаунту. Мы можем запросить дополнительное подтверждение личности для безопасности.',
      'cs':
          '- Pošlete e-mail na info@moodipic.app s předmětem: „Smazat můj účet Moodpic“.\n- Uveďte e-mailovou adresu spojenou s účtem. Pro ověření požadavku si můžeme vyžádat doplňující potvrzení.',
      'en':
          '- Send an email to info@moodipic.app with the subject: \"Delete my Moodpic account\".\n- In the message include the email address associated with your account. We may ask for a short confirmation to verify the request.',
    },
    'gex7lxph': {
      'ru': 'Что будет удалено',
      'cs': 'Co bude smazáno',
      'en': 'What will be removed',
    },
    'ygop3y98': {
      'ru':
          '- Профиль аккаунта (имя, отображаемое имя, адрес электронной почты).\n- Контент, созданный пользователем: фотографии, видео, галереи, мудборды, подписи и теги.\n- Метаданные аккаунта: настройки, избранное, история поиска и прочие данные, привязанные к аккаунту.\n- Поля профиля и аватар, хранящиеся в Moodpic.',
      'cs':
          '- Informace o účtu (jméno, zobrazované jméno, e-mailová adresa).\n- Obsah vytvořený uživatelem: fotografie, videa, galerie, moodboardy, popisky a štítky.\n- Metadata účtu: uložená nastavení, oblíbené položky, historie vyhledávání a další data spojená s účtem.\n- Položky profilu a profilové fotografie uložené v Moodpic.',
      'en':
          '- Account profile information (name, display name, email address).\n- User-created content: photos, videos, galleries, moodboards, captions and tags.\n- Account metadata: saved preferences, favorites, search history tied to your account.\n- Any personal profile fields and profile pictures stored by Moodpic.',
    },
    '7smbv3hr': {
      'ru': 'Что будет сохранено (и почему)',
      'cs': 'Co bude ponecháno (a proč)',
      'en': 'What will be kept (and why)',
    },
    'ys0g5hn6': {
      'ru':
          '- Записи о покупках и финансовые данные, необходимые для бухгалтерии и соответствия требованиям закона (хранятся до 24 месяцев).\n- Агрегированные и обезличенные аналитические данные, которые нельзя использовать для идентификации пользователя.\n- Информация, которую мы обязаны хранить по закону.',
      'cs':
          '- Záznamy o nákupech a fakturační údaje nezbytné pro účetnictví a právní požadavky (uchovávány až 24 měsíců).\n- Agregovaná anonymizovaná analytická data, která nelze použít k identifikaci uživatele.\n- Informace, které musíme zákonně uchovávat.',
      'en':
          '- Purchase and billing records necessary for legal and accounting purposes (we retain these for up to 24 months).\n- Aggregated, anonymized analytics data that cannot be used to identify you.\n- Any information we are legally required to retain (for example, to comply with financial, tax, or other laws).',
    },
    'kuhq6x9d': {
      'ru': 'Сроки обработки и хранения',
      'cs': 'Doba zpracování a uchovávání',
      'en': 'Processing & retention times',
    },
    'wo0csl3b': {
      'ru':
          '- Мы подтвердим получение запроса по электронной почте в течение 3 рабочих дней.\n- Полное удаление аккаунта и основных данных будет завершено в течение 30 дней после подтверждения.\n- Финансовые/платёжные записи сохраняются до 24 месяцев в соответствии с требованиями учета.',
      'cs':
          '- Potvrdíme přijetí žádosti e-mailem do 3 pracovních dnů.\n- Smazání účtu a většiny souvisejících dat dokončíme do 30 dnů od potvrzení.\n- Záznamy o platbách jsou uchovávány až 24 měsíců z důvodu účetnictví a souladu s předpisy.',
      'en':
          '- We will acknowledge receipt of an email deletion request within 3 business days.\n- We will complete deletion of your account and most associated data within 30 days of confirmation.\n- Purchase/billing records are retained for up to 24 months as required for accounting and compliance.',
    },
    'dkwhgh7z': {
      'ru': 'Частичное удаление',
      'cs': 'Částečné smazání',
      'en': 'Partial deletions',
    },
    'qhw0biar': {
      'ru':
          '- Если вы хотите удалить только часть данных (например, конкретные фотографии или галерею), удалите их в приложении (откройте элемент → Удалить) или отправьте запрос на info@moodipic.app с темой «Удалить мои медиа» и укажите, какие именно данные удалить.',
      'cs':
          '- Pokud chcete odstranit pouze určité položky (např. sadu fotografií) bez smazání účtu, smažte je přímo v aplikaci (otevřete položku → Smazat) nebo napište na info@moodipic.app s předmětem „Smazat moje média“ a uveďte, co přesně smazat.',
      'en':
          '- If you only want to delete certain content (for example, a set of photos or a gallery) without deleting your account, remove them inside the app (open the item and choose Delete) or contact info@moodipic.app and specify “Delete my media” with details.',
    },
    'utayxybu': {
      'ru': 'Проверка и вопросы',
      'cs': 'Ověření a dotazy',
      'en': 'Verification & questions',
    },
    'gupke7ri': {
      'ru':
          '- После удаления мы отправим подтверждение на ваш email (если он указан в аккаунте).\n- По вопросам обращайтесь на info@moodipic.app.',
      'cs':
          '- Po dokončení smazání obdržíte potvrzovací e-mail, pokud máte v účtu uvedenou e-mailovou adresu.\n- Pro další dotazy pište na info@moodipic.app.',
      'en':
          '- After deletion we will send a confirmation email (if an email address is on file).\n- For questions, contact info@moodipic.app.',
    },
    'dvr37ybw': {
      'ru': '©',
      'cs': '©',
      'en': '©',
    },
    'r4vieg8s': {
      'ru': '2025 ',
      'cs': '2025 ',
      'en': '2025 ',
    },
    'nykell9u': {
      'ru': 'Все права защищены ',
      'cs': 'Všechna práva vyhrazena ',
      'en': 'All rights reserved ',
    },
    'ww2geytb': {
      'ru': 'Moodpic',
      'cs': 'Moodpic',
      'en': 'Moodpic',
    },
    'j4zpnjfq': {
      'ru': '®',
      'cs': '®',
      'en': '®',
    },
    '29smuf5z': {
      'ru': 'Home',
      'cs': '',
      'en': '',
    },
  },
  // Miscellaneous
  {
    '7wjydo97': {
      'ru': '',
      'cs': '',
      'en': '',
    },
    'bez371f2': {
      'ru': '',
      'cs': '',
      'en': '',
    },
    'joweck9c': {
      'ru': '',
      'cs': '',
      'en': '',
    },
    'jqvoa8fa': {
      'ru': '',
      'cs': '',
      'en': '',
    },
    '2pig1fcn': {
      'ru': '',
      'cs': '',
      'en': '',
    },
    'g8xuv96l': {
      'ru': '',
      'cs': '',
      'en': '',
    },
    '80gumyou': {
      'ru': '',
      'cs': '',
      'en': '',
    },
    'p8v36wuj': {
      'ru': '',
      'cs': '',
      'en': '',
    },
    't88pvwno': {
      'ru': '',
      'cs': '',
      'en': '',
    },
    '00kb00a8': {
      'ru': '',
      'cs': '',
      'en': '',
    },
    'sjkfcs6x': {
      'ru': '',
      'cs': '',
      'en': '',
    },
    'itzb1inl': {
      'ru': '',
      'cs': '',
      'en': '',
    },
    '8kc6lfe6': {
      'ru': '',
      'cs': '',
      'en': '',
    },
    'w48qu09k': {
      'ru': '',
      'cs': '',
      'en': '',
    },
    'vf2g2mat': {
      'ru': '',
      'cs': '',
      'en': '',
    },
    'frm7rbjt': {
      'ru': '',
      'cs': '',
      'en': '',
    },
    '6d41iy4z': {
      'ru': '',
      'cs': '',
      'en': '',
    },
    '46ih5yzu': {
      'ru': '',
      'cs': '',
      'en': '',
    },
    'vf6yrqaf': {
      'ru': '',
      'cs': '',
      'en': '',
    },
    'eltq6irm': {
      'ru': '',
      'cs': '',
      'en': '',
    },
    '7e6hcigf': {
      'ru': '',
      'cs': '',
      'en': '',
    },
    'ffjwcy7u': {
      'ru': '',
      'cs': '',
      'en': '',
    },
    'x8yp768u': {
      'ru': '',
      'cs': '',
      'en': '',
    },
    'facbxz5g': {
      'ru': '',
      'cs': '',
      'en': '',
    },
    'il194hfp': {
      'ru': '',
      'cs': '',
      'en': '',
    },
  },
].reduce((a, b) => a..addAll(b));
