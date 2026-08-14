/*
 * Copyright 2026 Tu Anh Vu <yu.development@gmail.com>
 * Copyright 2026 UBports Foundation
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

const VOWEL_TABLE = {
    'a': ['a', 'á', 'à', 'ả', 'ã', 'ạ'],
    'â': ['â', 'ấ', 'ầ', 'ẩ', 'ẫ', 'ậ'],
    'ă': ['ă', 'ắ', 'ằ', 'ẳ', 'ẵ', 'ặ'],
    'e': ['e', 'é', 'è', 'ẻ', 'ẽ', 'ẹ'],
    'ê': ['ê', 'ế', 'ề', 'ể', 'ễ', 'ệ'],
    'i': ['i', 'í', 'ì', 'ỉ', 'ĩ', 'ị'],
    'o': ['o', 'ó', 'ò', 'ỏ', 'õ', 'ọ'],
    'ô': ['ô', 'ố', 'ồ', 'ổ', 'ỗ', 'ộ'],
    'ơ': ['ơ', 'ớ', 'ờ', 'ở', 'ỡ', 'ợ'],
    'u': ['u', 'ú', 'ù', 'ủ', 'ũ', 'ụ'],
    'ư': ['ư', 'ứ', 'ừ', 'ử', 'ữ', 'ự'],
    'y': ['y', 'ý', 'ỳ', 'ỷ', 'ỹ', 'ỵ'],

    'A': ['A', 'Á', 'À', 'Ả', 'Ã', 'Ạ'],
    'Â': ['Â', 'Ấ', 'Ầ', 'Ẩ', 'Ẫ', 'Ậ'],
    'Ă': ['Ă', 'Ắ', 'Ằ', 'Ẳ', 'Ẵ', 'Ặ'],
    'E': ['E', 'É', 'È', 'Ẻ', 'ẽ', 'Ẹ'],
    'Ê': ['Ê', 'Ế', 'Ề', 'Ể', 'Ễ', 'Ệ'],
    'I': ['I', 'Í', 'Ì', 'Ỉ', 'Ĩ', 'Ị'],
    'O': ['O', 'Ó', 'Ò', 'Ỏ', 'Õ', 'Ọ'],
    'Ô': ['Ô', 'Ố', 'Ồ', 'Ổ', 'Ỗ', 'Ộ'],
    'Ơ': ['Ơ', 'Ớ', 'Ờ', 'Ở', 'Ỡ', 'Ợ'],
    'U': ['U', 'Ú', 'Ù', 'Ủ', 'Ũ', 'Ụ'],
    'Ư': ['Ư', 'Ứ', 'Ừ', 'Ử', 'Ữ', 'Ự'],
    'Y': ['Y', 'Ý', 'Ỳ', 'Ỷ', 'Ỹ', 'Ỵ']
};

const MODIFIED_MAIN_VOWELS = ['ê', 'ô', 'â', 'ơ', 'ư', 'ă'];

const VOWELS = /[aáàảãạâấầẩẫậăắằẳẵặeéèẻẽẹêếềểễệiíìỉĩịoóòỏõọôốồổỗộơớờởỡợuúùủũụưứừửữựyýỳỷỹỵ]/i;

const D_CHECK = /[dđ]/i;

const D_REPLACEMENTS = {
    'd': ['đ', ''],
    'D': ['Đ', ''],
    'đ': ['d', 'd'],
    'Đ': ['D', 'd']
};

const KEY_TO_VOWEL_CHECK = {
    'w': /[aăâoơôuư]/i,
    'a': /[aâ]/i,
    'e': /[eê]/i,
    'o': /[oô]/i
};

const KEY_NEWBASE_REPLACEMENTS = {
    'a': {
        'a': ['â', ''],
        'â': ['a', 'a']
    },
    'w': {
        'a': ['ă', ''],
        'â': ['ă', ''],
        'ă': ['a', 'w'],
        'o': ['ơ', ''],
        'ô': ['ơ', ''],
        'ơ': ['o', 'w'],
        'u': ['ư', ''],
        'ư': ['u', 'w']
    },
    'e': {
        'e': ['ê', ''],
        'ê': ['e', 'e']
    },
    'o': {
        'o': ['ô', ''],
        'ô': ['o', 'o']
    }
};

function getCharBase(char) {
    if (!char) {
        return "";
    }
    for (const base in VOWEL_TABLE) {
        if (VOWEL_TABLE[base].includes(char)) {
            return base;
        }
    }
    return "";
}

function getCharTone(char) {
    if (!char) {
        return 0;
    }
    for (const base in VOWEL_TABLE) {
        const idx = VOWEL_TABLE[base].indexOf(char);
        if (idx !== -1) {
            return idx;
        }
    }
    return 0;
}

function setCharTone(char, toneIdx) {
    const base = getCharBase(char);
    if (!base) {
        return char;
    }
    return VOWEL_TABLE[base][toneIdx];
}

function toneKeyToIndex(key) {
    return ['z', 's', 'f', 'r', 'x', 'j'].indexOf(key.toLowerCase());
}

function findVowels(word) {
    if (!word) {
        return [];
    }

    const firstChar = word[0].toLowerCase();
    const indices = [];
    // In Vietnamese orthography, 'qu' is an initial consonant cluster where 'u' acts as part of the consonant, not a main vowel.
    const isQu = word.length >= 2 && firstChar === 'q' && getCharBase(word[1]).toLowerCase() === 'u';
    for (let i = 0; i < word.length; i++) {
        if (i === 1 && isQu) {
            continue;
        }
        if (getCharBase(word[i])) {
            indices.push(i);
        }
    }
    return indices;
}

function getWordTone(word) {
    for (let i = 0; i < word.length; i++) {
        if (getCharTone(word[i]) !== 0) {
            return getCharTone(word[i]);
        }
    }
    return 0;
}

function cleanWordTones(word) {
    let res = "";
    for (let i = 0; i < word.length; i++) {
        res += setCharTone(word[i], 0);
    }
    return res;
}

function applyToneToWord(word, toneIdx) {
    const clean = cleanWordTones(word);
    if (toneIdx === 0) {
        return clean;
    }

    const vIndices = findVowels(clean);
    const targetIdx = getTargetVowelIndex(clean, vIndices);
    if (targetIdx === -1) {
        return word;
    }

    const newTargetChar = setCharTone(clean[targetIdx], toneIdx);
    return clean.substring(0, targetIdx) + newTargetChar + clean.substring(targetIdx + 1);
}

function getTargetVowelIndex(word, vowelIndices) {
    if (vowelIndices.length === 0) {
        return -1;
    }
    if (vowelIndices.length === 1) {
        return vowelIndices[0];
    }

    // Priority 1: Check for modified main vowels (ê, ô, â, ơ, ư, ă).
    // In Vietnamese phonetics, modified vowels ALWAYS take precedence for tone placement.
    const modifiedIndices = [];
    for (let i = 0; i < vowelIndices.length; i++) {
        const charBase = getCharBase(word[vowelIndices[i]]);
        if (MODIFIED_MAIN_VOWELS.includes(charBase.toLowerCase())) {
            modifiedIndices.push(vowelIndices[i]);
        }
    }

    if (modifiedIndices.length > 0) {
        // e.g. 'ươ' -> tone goes on the last modified vowel ('ơ')
        return modifiedIndices[modifiedIndices.length - 1];
    }

    // Priority 2: Unmodified vowels (oa, oe, oo, uy, ia, ua)
    const lastIdx = vowelIndices[vowelIndices.length - 1];
    let vStr = "";
    for (let i = 0; i < vowelIndices.length; i++) {
        const b = getCharBase(word[vowelIndices[i]]);
        if (b) {
            vStr += b.toLowerCase();
        }
    }

    const hasFinalConsonant = lastIdx < word.length - 1;
    const isQu = word.length >= 2 && word[0].toLowerCase() === 'q' && getCharBase(word[1]).toLowerCase() === 'u';

    if (!hasFinalConsonant && !isQu && (vStr === "oa" || vStr === "oe" || vStr === "oo" || vStr === "uy")) {
        return vowelIndices[0];
    }

    if (hasFinalConsonant) {
        return vowelIndices[vowelIndices.length - 1];
    } else {
        if (vowelIndices.length === 2) {
            if ((word[0].toLowerCase() === 'q' && vStr[0] === 'u') ||
                (word[0].toLowerCase() === 'g' && vStr[0] === 'i')) {
                return vowelIndices[1];
            }
            return vowelIndices[0];
        }
        return vowelIndices[Math.floor(vowelIndices.length / 2)];
    }
}

function transformWord(word, key) {
    // Check explicitly for null/undefined so that empty string "" (falsy) can be transformed (e.g. standalone 'w' -> 'ư')
    if (word === null || word === undefined) {
        return null;
    }
    if (word.length === 0) {
        if (key.toLowerCase() === 'w') {
            return key === 'w' ? 'ư' : 'Ư';
        }
        return word + key;
    }

    const lowerKey = key.toLowerCase();
    const lastChar = word.slice(-1);
    const existingTone = getWordTone(word);

    // 1. Modifier d + d -> đ, đ + d -> dd, di + d -> đi
    if (lowerKey === 'd') {
        const dIdx = word.search(D_CHECK);
        if (dIdx !== -1) {
            const replacements = D_REPLACEMENTS[word[dIdx]];
            return word.slice(0, dIdx) + replacements[0] + word.slice(dIdx + 1) + replacements[1];
        }
    }

    // 2. Tone keys: s, f, r, x, j, z
    const toneIdx = toneKeyToIndex(lowerKey);
    if (toneIdx !== -1) {
        const vIndices = findVowels(word);
        if (vIndices.length > 0) {
            const targetIdx = getTargetVowelIndex(word, vIndices);
            const targetChar = word[targetIdx];

            // Toggle off if pressing same tone twice
            if (getCharTone(targetChar) === toneIdx && toneIdx !== 0) {
                const cleanChar = setCharTone(targetChar, 0);
                return word.substring(0, targetIdx) + cleanChar + word.substring(targetIdx + 1) + key;
            }

            return applyToneToWord(word, toneIdx);
        }
    }

    // 3. Vowel Modifiers: a+a->â, a+w->ă, e+e->ê, o+o->ô, o+w->ơ, u+w->ư, uo+w->ươ, ư+o->ươ, w/hw->ư/hư
    if (lowerKey === 'a' || lowerKey === 'e' || lowerKey === 'o' || lowerKey === 'w') {
        const vIndices = findVowels(word);
        let rawRes = null;

        if (vIndices.length === 0) {
            if (lowerKey === 'w') {
                const hasAnyVowel = VOWELS.test(word);
                if (!hasAnyVowel) {
                    rawRes = word + (key === 'w' ? 'ư' : 'Ư');
                }
            }
        } else {
            // Special handling for 'o': in Vietnamese orthography, plain 'u' + 'o' remains 'uo' (e.g. 'duo', 'thuoc').
            // Only horned 'ư'/'Ư' + 'o' transforms into 'ươ'/'ƯƠ' (e.g. 'hư' + 'o' -> 'hươ').
            const lastBase = getCharBase(lastChar);
            if (lowerKey === 'o' && lastBase && lastBase.toLowerCase() === 'ư') {
                const oNew = key === 'o' ? 'ơ' : 'Ơ';
                const cleanLastChar = setCharTone(lastChar, 0);
                rawRes = word.substring(0, word.length - 1) + cleanLastChar + oNew;
            }

            // Special handling for 'w': check for 'uo' pair FIRST before single vowel 'o' or 'u'
            if (rawRes === null && lowerKey === 'w' && vIndices.length >= 2) {
                for (let k = 0; k < vIndices.length - 1; k++) {
                    const uIdx = vIndices[k];
                    const oIdx = vIndices[k + 1];

                    if (oIdx === uIdx + 1) {
                        const uBase = getCharBase(word[uIdx]);
                        const oBase = getCharBase(word[oIdx]);

                        if (uBase && oBase) {
                            const lowerOBase = oBase.toLowerCase();
                            if (uBase.toLowerCase() === 'u' && (lowerOBase === 'o' || lowerOBase === 'ô')) {
                                const uNew = uBase === 'u' ? 'ư' : 'Ư';
                                const oNew = (oBase === 'o' || oBase === 'ô') ? 'ơ' : 'Ơ';
                                rawRes = word.slice(0, uIdx) + uNew + oNew + word.slice(oIdx + 1);
                            } else if (uBase.toLowerCase() === 'ư' && lowerOBase === 'ơ') {
                                const uNew = uBase === 'ư' ? 'u' : 'U';
                                const oNew = oBase === 'ơ' ? 'o' : 'O';
                                rawRes = word.slice(0, uIdx) + uNew + oNew + word.slice(oIdx + 1) + 'w';
                            } else if (uBase.toLowerCase() === 'u' && lowerOBase === 'u') {
                                // Handle 'uu' + 'w' -> 'ưu' (e.g. 'cừu', 'ngưu', 'mưu')
                                const uNew = uBase === 'u' ? 'ư' : 'Ư';
                                rawRes = word.slice(0, uIdx) + uNew + word.slice(oIdx);
                            } else if (uBase.toLowerCase() === 'ư' && lowerOBase === 'u') {
                                const uNew = uBase === 'ư' ? 'u' : 'U';
                                rawRes = word.slice(0, uIdx) + uNew + word.slice(oIdx) + 'w';
                            }
                        }
                    }
                }
            }

            if (rawRes === null) {
                let targetIdx = -1;
                for (let idx = vIndices.length - 1; idx >= 0; idx--) {
                    const charBase = getCharBase(word[vIndices[idx]]);
                    if (KEY_TO_VOWEL_CHECK[lowerKey].test(charBase)) {
                        targetIdx = vIndices[idx];
                        break;
                    }
                }
                if (targetIdx === -1) {
                    targetIdx = vIndices[vIndices.length - 1];
                }

                const baseC = getCharBase(word[targetIdx]);
                if (baseC) {
                    const lowerBaseC = baseC.toLowerCase();
                    const replacements = KEY_NEWBASE_REPLACEMENTS[lowerKey][lowerBaseC];
                    if (replacements) {
                        const isLower = lowerBaseC === baseC;
                        const newBase = isLower ? replacements[0] : replacements[0].toUpperCase();
                        rawRes = word.slice(0, targetIdx) + newBase + word.slice(targetIdx + 1) + replacements[1];
                    }
                }
            }
        }

        if (rawRes !== null) {
            return applyToneToWord(rawRes, existingTone);
        }
    }

    // 4. Reposition tone when adding any new character to a word that already has tone
    if (existingTone > 0) {
        const cleanWord = cleanWordTones(word) + key;
        const retoned = applyToneToWord(cleanWord, existingTone);
        if (retoned !== cleanWord) {
            return retoned;
        }
    }

    return word + key;
}

function transform(preedit, keyString) {
    const words = preedit.split(" ");
    const currentWord = words.slice(-1)[0];
    return [...words.slice(0, -1), transformWord(currentWord, keyString)].join(" ");
}

function normalizeWord(word) {
    if (!word) {
        return word;
    }
    const tone = getWordTone(word);
    if (tone > 0) {
        const clean = cleanWordTones(word);
        const retoned = applyToneToWord(clean, tone);
        if (retoned !== clean) {
            return retoned;
        }
    }
    return word;
}

function handleBackspace(preedit) {
    if (!preedit || preedit.length < 2) {
        return "";
    }
    const newPreedit = preedit.slice(0, -1);
    const words = newPreedit.split(" ");
    const currentWord = words.slice(-1)[0];
    return [...words.slice(0, -1), normalizeWord(currentWord)].join(" ");
}
