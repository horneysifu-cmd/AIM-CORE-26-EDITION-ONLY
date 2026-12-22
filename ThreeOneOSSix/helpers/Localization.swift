import SwiftUI

enum AppLanguage: String, CaseIterable, Identifiable {
    static let storageKey = "appLanguage"

    case english = "en"
    case portuguese = "pt"
    case arabic = "ar"
    case bengali = "bn"
    case spanish = "es"
    case turkish = "tr"

    var id: String { rawValue }
    var locale: Locale { Locale(identifier: rawValue) }

    var displayName: String {
        switch self {
        case .english: return "English"
        case .portuguese: return "Português"
        case .arabic: return "العربية"
        case .bengali: return "বাংলা"
        case .spanish: return "Español"
        case .turkish: return "Türkçe"
        }
    }

    func text(_ key: String) -> String {
        Self.translations[rawValue]?[key] ?? Self.translations["en"]?[key] ?? key
    }

    private static let translations: [String: [String: String]] = [
        "en": [
            "support.next_attempt": "One more invalid key will open a Telegram draft for @SIFU_IOS. Nothing is sent automatically.",
            "support.simulate": "Simulate an invalid key",
            "license.whats_new": "What's New",
            "notes.sample": "Offline preview",
            "notes.logo": "The app icon and account logo now match.",
            "notes.notice": "The login announcement is off.",
            "common.app": "App",
            "common.back": "Back",
            "common.device": "Device",
            "common.model": "Model",
            "common.name": "Name",
            "common.play_beyond_limits": "Play Beyond Limits",
            "common.settings": "Settings",
            "common.version": "Version",
            "license.activate": "Activate",
            "license.key_placeholder": "Enter license key",
            "license.key_title": "LICENSE KEY",
            "license.streamer_mode": "Streamer Mode",
            "preview.offline": "Demo only. Tap twice to open the Telegram draft. No key is collected.",
            "preview.secured": "Secured Access",
            "profile.developer": "Developer",
            "profile.developer_name": "Developer Name",
            "settings.ios_version": "iOS Version",
            "settings.language": "Language",
            "settings.save": "Save Settings",
            "settings.saved": "Settings Saved",
            "settings.streamer_mode": "Streamer Mode",
            "settings.streamer_off": "OFF",
            "settings.streamer_on": "ON",
            "settings.subtitle": "Customize your app",
            "tab.account": "Account",
        ],
        "pt": [
            "support.next_attempt": "Mais uma chave inválida abrirá um rascunho no Telegram para @SIFU_IOS. Nada será enviado automaticamente.",
            "support.simulate": "Simular chave inválida",
            "license.whats_new": "Novidades",
            "notes.sample": "Prévia offline",
            "notes.logo": "O ícone do app e o logotipo da conta agora são iguais.",
            "notes.notice": "O aviso de login está desativado.",
            "common.app": "Aplicativo",
            "common.back": "Voltar",
            "common.device": "Dispositivo",
            "common.model": "Modelo",
            "common.name": "Nome",
            "common.play_beyond_limits": "Jogue sem limites",
            "common.settings": "Configurações",
            "common.version": "Versão",
            "license.activate": "Ativar",
            "license.key_placeholder": "Digite a chave de licença",
            "license.key_title": "CHAVE DE LICENÇA",
            "license.streamer_mode": "Modo Streamer",
            "preview.offline": "Demonstração. Toque duas vezes para abrir o rascunho no Telegram. Nenhuma chave é coletada.",
            "preview.secured": "Acesso seguro",
            "profile.developer": "Desenvolvedor",
            "profile.developer_name": "Nome do desenvolvedor",
            "settings.ios_version": "Versão do iOS",
            "settings.language": "Idioma",
            "settings.save": "Salvar configurações",
            "settings.saved": "Configurações salvas",
            "settings.streamer_mode": "Modo Streamer",
            "settings.streamer_off": "DESATIVADO",
            "settings.streamer_on": "ATIVADO",
            "settings.subtitle": "Personalize o aplicativo",
            "tab.account": "Conta",
        ],
        "ar": [
            "support.next_attempt": "إدخال مفتاح غير صالح مرة أخرى سيفتح مسودة في تيليجرام إلى ‎@SIFU_IOS. لن تُرسل الرسالة تلقائيًا.",
            "support.simulate": "محاكاة مفتاح غير صالح",
            "license.whats_new": "ما الجديد",
            "notes.sample": "معاينة دون اتصال",
            "notes.logo": "أصبحت أيقونة التطبيق وشعار الحساب متطابقين.",
            "notes.notice": "تم إيقاف إشعار تسجيل الدخول.",
            "common.app": "التطبيق",
            "common.back": "رجوع",
            "common.device": "الجهاز",
            "common.model": "الطراز",
            "common.name": "الاسم",
            "common.play_beyond_limits": "العب بلا حدود",
            "common.settings": "الإعدادات",
            "common.version": "الإصدار",
            "license.activate": "تفعيل",
            "license.key_placeholder": "أدخل مفتاح الترخيص",
            "license.key_title": "مفتاح الترخيص",
            "license.streamer_mode": "وضع البث",
            "preview.offline": "عرض تجريبي. اضغط مرتين لفتح مسودة في تيليجرام. لا يتم جمع أي مفتاح.",
            "preview.secured": "وصول آمن",
            "profile.developer": "المطوّر",
            "profile.developer_name": "اسم المطوّر",
            "settings.ios_version": "إصدار iOS",
            "settings.language": "اللغة",
            "settings.save": "حفظ الإعدادات",
            "settings.saved": "تم حفظ الإعدادات",
            "settings.streamer_mode": "وضع البث",
            "settings.streamer_off": "متوقف",
            "settings.streamer_on": "مفعل",
            "settings.subtitle": "تخصيص التطبيق",
            "tab.account": "الحساب",
        ],
        "bn": [
            "support.next_attempt": "আর একবার ভুল কী দিলে Telegram-এ @SIFU_IOS-এর চ্যাটে খসড়া খুলবে। মেসেজ নিজে থেকে যাবে না।",
            "support.simulate": "ভুল কী দিয়ে চেষ্টা দেখুন",
            "license.whats_new": "নতুন কী",
            "notes.sample": "অফলাইন নমুনা",
            "notes.logo": "অ্যাপ আইকন ও অ্যাকাউন্টে একই লোগো ব্যবহার করা হয়েছে।",
            "notes.notice": "লগইনের নোটিস বন্ধ করা হয়েছে।",
            "common.app": "অ্যাপ",
            "common.back": "ফিরে যান",
            "common.device": "ডিভাইস",
            "common.model": "মডেল",
            "common.name": "নাম",
            "common.play_beyond_limits": "সীমার বাইরে খেলুন",
            "common.settings": "সেটিংস",
            "common.version": "ভার্সন",
            "license.activate": "সক্রিয় করুন",
            "license.key_placeholder": "লাইসেন্স কী লিখুন",
            "license.key_title": "লাইসেন্স কী",
            "license.streamer_mode": "স্ট্রিমার মোড",
            "preview.offline": "ডেমোতে কোনো কী নেওয়া হয় না। দুবার চাপলে Telegram-এ খসড়া খুলবে।",
            "preview.secured": "সুরক্ষিত প্রবেশ",
            "profile.developer": "ডেভেলপার",
            "profile.developer_name": "ডেভেলপারের নাম",
            "settings.ios_version": "iOS সংস্করণ",
            "settings.language": "ভাষা",
            "settings.save": "সেটিংস সংরক্ষণ করুন",
            "settings.saved": "সেটিংস সংরক্ষিত",
            "settings.streamer_mode": "স্ট্রিমার মোড",
            "settings.streamer_off": "বন্ধ",
            "settings.streamer_on": "চালু",
            "settings.subtitle": "অ্যাপটি কাস্টমাইজ করুন",
            "tab.account": "অ্যাকাউন্ট",
        ],
        "es": [
            "support.next_attempt": "Otra clave incorrecta abrirá un borrador en Telegram para @SIFU_IOS. No se enviará automáticamente.",
            "support.simulate": "Simular clave incorrecta",
            "license.whats_new": "Novedades",
            "notes.sample": "Vista previa sin conexión",
            "notes.logo": "El icono de la app y el logotipo de la cuenta ahora coinciden.",
            "notes.notice": "Se desactivó el aviso de inicio de sesión.",
            "common.app": "App",
            "common.back": "Atrás",
            "common.device": "Dispositivo",
            "common.model": "Modelo",
            "common.name": "Nombre",
            "common.play_beyond_limits": "Juega sin límites",
            "common.settings": "Ajustes",
            "common.version": "Versión",
            "license.activate": "Activar",
            "license.key_placeholder": "Introduce la clave de licencia",
            "license.key_title": "CLAVE DE LICENCIA",
            "license.streamer_mode": "Modo streamer",
            "preview.offline": "Demostración. Toca dos veces para abrir el borrador en Telegram. No se recopila ninguna clave.",
            "preview.secured": "Acceso seguro",
            "profile.developer": "Desarrollador",
            "profile.developer_name": "Nombre del desarrollador",
            "settings.ios_version": "Versión de iOS",
            "settings.language": "Idioma",
            "settings.save": "Guardar configuración",
            "settings.saved": "Configuración guardada",
            "settings.streamer_mode": "Modo streamer",
            "settings.streamer_off": "DESACTIVADO",
            "settings.streamer_on": "ACTIVADO",
            "settings.subtitle": "Personaliza la aplicación",
            "tab.account": "Cuenta",
        ],
        "tr": [
            "support.next_attempt": "Bir yanlış anahtar daha girerseniz Telegram’da @SIFU_IOS için taslak açılır. Mesaj otomatik gönderilmez.",
            "support.simulate": "Geçersiz anahtarı dene",
            "license.whats_new": "Yenilikler",
            "notes.sample": "Çevrimdışı önizleme",
            "notes.logo": "Uygulama simgesi ile hesap logosu artık aynı.",
            "notes.notice": "Giriş bildirimi kapatıldı.",
            "common.app": "Uygulama",
            "common.back": "Geri",
            "common.device": "Cihaz",
            "common.model": "Model",
            "common.name": "Ad",
            "common.play_beyond_limits": "Sınırların ötesinde oyna",
            "common.settings": "Ayarlar",
            "common.version": "Sürüm",
            "license.activate": "Etkinleştir",
            "license.key_placeholder": "Lisans anahtarını girin",
            "license.key_title": "LİSANS ANAHTARI",
            "license.streamer_mode": "Yayıncı Modu",
            "preview.offline": "Demo. Telegram taslağını açmak için iki kez dokunun. Anahtar alınmaz.",
            "preview.secured": "Güvenli erişim",
            "profile.developer": "Geliştirici",
            "profile.developer_name": "Geliştirici adı",
            "settings.ios_version": "iOS Sürümü",
            "settings.language": "Dil",
            "settings.save": "Ayarları Kaydet",
            "settings.saved": "Ayarlar kaydedildi",
            "settings.streamer_mode": "Yayıncı Modu",
            "settings.streamer_off": "KAPALI",
            "settings.streamer_on": "AÇIK",
            "settings.subtitle": "Uygulamayı özelleştir",
            "tab.account": "Hesap",
        ],
    ]
}

private struct AppLanguageEnvironmentKey: EnvironmentKey {
    static let defaultValue = AppLanguage.english
}

extension EnvironmentValues {
    var appLanguage: AppLanguage {
        get { self[AppLanguageEnvironmentKey.self] }
        set { self[AppLanguageEnvironmentKey.self] = newValue }
    }
}
