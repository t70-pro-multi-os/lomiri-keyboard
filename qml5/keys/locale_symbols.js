/*
 * Copyright 2026 lexia lim
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU Lesser General Public License as published by
 * the Free Software Foundation; version 3.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU Lesser General Public License for more details.
 *
 * You should have received a copy of the GNU Lesser General Public License
 * along with this program.  If not, see <http://www.gnu.org/licenses/>.
 */

.pragma library

// What the symbols pages and the digits row show for each keyboard
// language, as Android's keyboard does: the local currency first, the
// script's own punctuation in place of the Latin one (the Latin one on a
// long press), the script's own digits on the digits' long press.

var currencies = {
    "en": "$", "en-colemak": "$", "en@dv": "$", "ar": "$",
    "ko": "₩", "ja": "¥", "zh-hans": "¥", "zh-hant": "¥",
    "ru": "₽", "uk": "₴", "be": "Br", "bg": "лв", "mk": "ден", "sr": "дин",
    "tr": "₺", "az": "₼", "he": "₪", "fa": "﷼", "ka": "₾", "th": "฿", "vi": "₫",
    "bn": "₹", "bn-avro": "₹", "bn-probhat": "₹",
    "gd": "£", "cs": "Kč", "pl": "zł", "hu": "Ft", "ro": "lei", "bs": "KM",
    "da": "kr", "nb": "kr", "sv": "kr", "is": "kr", "fr-ch": "CHF",
    // The euro area.
    "de": "€", "fr": "€", "es": "€", "it": "€", "nl": "€", "pt": "€", "fi": "€",
    "el": "€", "sl": "€", "lt": "€", "lv": "€", "ca": "€", "eo": "€", "hr": "€"
};

function currency(language)
{
    return currencies[language] !== undefined ? currencies[language] : "$";
}

// The other common currencies, for the currency key's long press.
function otherCurrencies(language)
{
    var own = currency(language);
    var all = ["$", "€", "£", "¥", "₩", "₹", "¢"];
    var out = [];
    for (var i = 0; i < all.length; i++)
        if (all[i] !== own)
            out.push(all[i]);
    return out;
}

var arabicPunctuation = { ",": "،", "?": "؟", ";": "؛", "%": "٪" };
var fullWidthPunctuation = { ",": "，", ".": "。", "?": "？", "!": "！", ":": "：", ";": "；",
                             "(": "（", ")": "）", "~": "～" };
var punctuations = {
    "ar": arabicPunctuation, "fa": arabicPunctuation,
    "bn": { ".": "।" }, "bn-avro": { ".": "।" }, "bn-probhat": { ".": "।" },
    "ja": fullWidthPunctuation, "zh-hans": fullWidthPunctuation, "zh-hant": fullWidthPunctuation
};

// The script's own punctuation for a Latin mark ("?" is "؟" in Arabic and
// Persian, "？" in Chinese and Japanese), or the mark itself.
function mark(language, c)
{
    var p = punctuations[language];
    return p && p[c] !== undefined ? p[c] : c;
}

// More marks of the script, on the long press of the Latin one's key.
var cjkMore = { ",": ["、"], "\"": ["「", "」", "『", "』"], ".": ["・", "…"], "(": ["【", "〔", "《"], ")": ["】", "〕", "》"] };
var moreMarks = {
    "ja": cjkMore, "zh-hans": cjkMore, "zh-hant": cjkMore,
    "he": { "'": ["׳"], "\"": ["״"], "-": ["־"] },
    "ar": { "*": ["٭"] }, "fa": { "*": ["٭"], "\"": ["«", "»"] },
    "bn": { ".": ["॥"] }, "bn-avro": { ".": ["॥"] }, "bn-probhat": { ".": ["॥"] }
};

// The long press of a mark's key: the Latin mark first when the script has
// its own in its place, then the script's other marks, then list.
function markVariants(language, c, list)
{
    var out = [];
    if (mark(language, c) !== c)
        out.push(c);
    var more = moreMarks[language];
    if (more && more[c] !== undefined)
        out = out.concat(more[c]);
    out = out.concat(list || []);
    return out.length > 0 ? out : undefined;
}

var arabicIndic = ["٠", "١", "٢", "٣", "٤", "٥", "٦", "٧", "٨", "٩"];
var persian = ["۰", "۱", "۲", "۳", "۴", "۵", "۶", "۷", "۸", "۹"];
var bengali = ["০", "১", "২", "৩", "৪", "৫", "৬", "৭", "৮", "৯"];
var thai = ["๐", "๑", "๒", "๓", "๔", "๕", "๖", "๗", "๘", "๙"];
var digitSets = { "ar": arabicIndic, "fa": persian, "bn": bengali, "bn-avro": bengali,
                  "bn-probhat": bengali, "th": thai };

// The script's own digit for 0 to 9, or "".
function nativeDigit(language, n)
{
    var d = digitSets[language];
    return d ? d[n] : "";
}

// A digit key's long press: the script's own digit first, then list.
function digitVariants(language, n, list)
{
    var out = [];
    if (nativeDigit(language, n) !== "")
        out.push(nativeDigit(language, n));
    out = out.concat(list || []);
    return out.length > 0 ? out : undefined;
}

// Languages written in Latin letters (Chinese Pinyin among them, which
// uses ' between syllables).
var latin = ["az", "bs", "ca", "cs", "da", "de", "en", "en-colemak", "en@dv", "eo", "es", "fi",
             "fr", "fr-ch", "gd", "hr", "hu", "is", "it", "lt", "lv", "nb", "nl", "pl", "pt",
             "ro", "sl", "sv", "tr", "vi", "zh-hans"];

function isLatin(language)
{
    return latin.indexOf(language) >= 0;
}

// The symbols pages' key back to the letters, in the script's letters.
var lettersLabels = {
    "ko": "가나다", "ru": "АБВ", "uk": "АБВ", "be": "АБВ", "bg": "АБВ", "mk": "АБВ", "sr": "АБВ",
    "el": "ΑΒΓ", "he": "אבג", "ar": "أبت", "fa": "اب‌پ", "bn": "কখগ", "bn-avro": "কখগ",
    "bn-probhat": "কখগ", "ka": "აბგ", "th": "กขค", "ja": "あいう", "zh-hans": "拼音", "zh-hant": "注音"
};

function lettersLabel(language)
{
    return lettersLabels[language] !== undefined ? lettersLabels[language] : "ABC";
}
