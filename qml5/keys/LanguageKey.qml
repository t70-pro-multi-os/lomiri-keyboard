/*
 * Copyright 2013 Canonical Ltd.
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

import QtQuick 2.4

import "languages.js" as Languages

// The language key, as on Android's keyboards: a tap switches at once, to
// the language used before if it is still enabled, otherwise to the next
// enabled one (the first tap too: nothing was used before then); a long
// press opens the language menu. With two languages it shows the switch
// ("한/영", or the language it switches to), with more the globe. Emoji has
// its own ways in (the enter key's long press, the toolbar) and is left
// out of the switching.
ActionKey {
    iconNormal: "language-chooser";
    iconShifted: "language-chooser";
    iconCapsLock: "language-chooser";

    property bool held: false;

    readonly property var typingLanguages: {
        var enabled = maliit_input_method.enabledLanguages || [];
        var languages = [];
        for (var i = 0; i < enabled.length; i++) {
            if (enabled[i] !== "emoji" && languages.indexOf(enabled[i]) < 0)
                languages.push(enabled[i]);
        }
        return languages;
    }
    readonly property string switchTarget: {
        var active = maliit_input_method.activeLanguage;
        var previous = maliit_input_method.previousLanguage;
        if (previous && previous !== active && typingLanguages.indexOf(previous) >= 0)
            return previous;
        if (typingLanguages.length === 0)
            return active;
        // From emoji (not in the list) this is the first language.
        return typingLanguages[(typingLanguages.indexOf(active) + 1) % typingLanguages.length];
    }

    label: typingLanguages.length === 2 ? Languages.switchLabel(typingLanguages, switchTarget) : ""
    shifted: label

    padding: 0

    width: panel.keyWidth
    overridePressArea: true

    action: "language"

    onPressed: {
        if (maliit_input_method.useAudioFeedback)
            audioFeedback.play();

        if (maliit_input_method.useHapticFeedback)
            pressEffect.start();

        held = false;
    }

    onReleased: {
        panel.switchBack = false;
        if (held) {
            return;
        }

        if (switchTarget !== maliit_input_method.activeLanguage) {
            maliit_input_method.activeLanguage = switchTarget;
        } else {
            // One language only: nothing to switch to.
            canvas.languageMenuShown = true;
        }
    }

    onPressAndHold: {
        if (maliit_input_method.useAudioFeedback)
            audioFeedback.play();

        if (maliit_input_method.useHapticFeedback)
            pressEffect.start();

        canvas.languageMenuShown = true
        held = true;
    }
}
