/*
 * Copyright 2016 Canonical Ltd.
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; version 3.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <http://www.gnu.org/licenses/>.
 */

function languageIdToName(languageId)
{
    if (languageId == "ar")         return i18n.tr("Arabic");
    if (languageId == "az")         return i18n.tr("Azerbaijani");
    if (languageId == "be")         return i18n.tr("Belarusian");
    if (languageId == "bg")         return i18n.tr("Bulgarian");
    if (languageId == "bn")         return i18n.tr("Bengali");
    if (languageId == "bn-avro")    return i18n.tr("Bengali\n(Avro)");
    if (languageId == "bn-probhat") return i18n.tr("Bengali\n(Probhat)");
    if (languageId == "bs")         return i18n.tr("Bosnian");
    if (languageId == "ca")         return i18n.tr("Catalan");
    if (languageId == "cs")         return i18n.tr("Czech");
    if (languageId == "da")         return i18n.tr("Danish");
    if (languageId == "ka")         return i18n.tr("Georgian");
    if (languageId == "de")         return i18n.tr("German");
    if (languageId == "emoji")      return i18n.tr("Emoji");
    if (languageId == "el")         return i18n.tr("Greek");
    if (languageId == "en")         return i18n.tr("English");
    if (languageId == "en@dv")      return i18n.tr("English\n(Dvorak)");
    if (languageId == "en-colemak") return i18n.tr("English\n(Colemak)");
    if (languageId == "eo")         return i18n.tr("Esperanto");
    if (languageId == "es")         return i18n.tr("Spanish");
    if (languageId == "fa")         return i18n.tr("Persian");
    if (languageId == "fi")         return i18n.tr("Finnish");
    if (languageId == "fr")         return i18n.tr("French");
    if (languageId == "fr-ch")      return i18n.tr("French\n(Swiss)");
    if (languageId == "gd")         return i18n.tr("Scottish Gaelic");
    if (languageId == "he")         return i18n.tr("Hebrew");
    if (languageId == "hr")         return i18n.tr("Croatian");
    if (languageId == "hu")         return i18n.tr("Hungarian");
    if (languageId == "is")         return i18n.tr("Icelandic");
    if (languageId == "it")         return i18n.tr("Italian");
    if (languageId == "ja")         return i18n.tr("Japanese");
    if (languageId == "lt")         return i18n.tr("Lithuanian");
    if (languageId == "lv")         return i18n.tr("Latvian");
    if (languageId == "mk")         return i18n.tr("Macedonian");
    if (languageId == "ko")         return i18n.tr("Korean");
    if (languageId == "nl")         return i18n.tr("Dutch");
    if (languageId == "nb")         return i18n.tr("Norwegian");
    if (languageId == "pl")         return i18n.tr("Polish");
    if (languageId == "pt")         return i18n.tr("Portuguese");
    if (languageId == "ro")         return i18n.tr("Romanian");
    if (languageId == "ru")         return i18n.tr("Russian");
    if (languageId == "sl")         return i18n.tr("Slovenian");
    if (languageId == "sr")         return i18n.tr("Serbian");
    if (languageId == "sv")         return i18n.tr("Swedish");
    if (languageId == "th")         return i18n.tr("Thai");
    if (languageId == "tr")         return i18n.tr("Turkish");
    if (languageId == "uk")             return i18n.tr("Ukrainian");
    if (languageId == "vi")             return i18n.tr("Vietnamese");
    if (languageId == "zh-hans")         return i18n.tr("Chinese\n(Pinyin)");
    if (languageId == "zh-hant")         return i18n.tr("Chinese\n(Chewing)");

    // fallback
    return languageId.charAt(0).toUpperCase() + languageId.slice(1);
}

// A language's name in itself, for the space bar (as Android's keyboards
// show it): "한국어", "English", "Deutsch". Languages not listed get their
// name as languageIdToName() gives it.
function languageIdToNativeName(languageId)
{
    var names = {
        "az": "Azərbaycan", "be": "Беларуская", "bg": "Български", "bn": "বাংলা", "bs": "Bosanski",
        "ca": "Català", "cs": "Čeština", "da": "Dansk", "de": "Deutsch", "el": "Ελληνικά",
        "en": "English", "en@dv": "English (Dvorak)", "en-colemak": "English (Colemak)",
        "eo": "Esperanto", "es": "Español", "fa": "فارسی", "fi": "Suomi", "fr": "Français",
        "fr-ch": "Français (Suisse)", "gd": "Gàidhlig", "he": "עברית", "hr": "Hrvatski",
        "hu": "Magyar", "is": "Íslenska", "it": "Italiano", "ja": "日本語", "ka": "ქართული",
        "ko": "한국어", "lt": "Lietuvių", "lv": "Latviešu", "mk": "Македонски", "nb": "Norsk bokmål",
        "nl": "Nederlands", "pl": "Polski", "pt": "Português", "ro": "Română", "ru": "Русский",
        "sl": "Slovenščina", "sr": "Српски", "sv": "Svenska", "th": "ไทย", "tr": "Türkçe",
        "uk": "Українська", "vi": "Tiếng Việt", "zh-hans": "中文 (拼音)", "zh-hant": "中文 (注音)"
    };
    if (names[languageId] !== undefined)
        return names[languageId];
    return languageIdToName(languageId);
}

// A language's short name for the language key: "한", "EN", "DE", ...
function languageIdToShortName(languageId)
{
    var names = { "ko": "한", "ja": "あ", "zh-hans": "拼", "zh-hant": "注", "ru": "РУ", "uk": "УК",
                  "be": "БЕ", "bg": "БГ", "mk": "МК", "sr": "СР", "el": "ΕΛ", "he": "עב", "ar": "ع",
                  "fa": "فا", "th": "ไท", "ka": "ქა" };
    if (names[languageId] !== undefined)
        return names[languageId];
    return languageId.slice(0, 2).toUpperCase();
}

// The language key's label with two languages: "한/영" for Korean and
// English (the name Korean keyboards give that key), otherwise the short
// name of the language a tap switches to.
function switchLabel(languages, target)
{
    if (languages.length === 2 && languages.indexOf("ko") >= 0 && languages.indexOf("en") >= 0)
        return "한/영";
    return languageIdToShortName(target);
}
