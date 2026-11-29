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
import QtQuick.Window 2.0
import "languages/"
import "keys/"
import LomiriKeyboard 1.0

Item {
    id: panel

    property int keyWidth: 0
    property int keyHeight: 0

    property bool autoCapsTriggered: false
    property bool delayedAutoCaps: false

    property string activeKeypadState: "NORMAL"
    property alias popoverEnabled: extendedKeysSelector.enabled
    property bool switchBack: false // Switch back to the previous layout when changing fields
    property bool hideKeyLabels: false // Hide key labels when in cursor movement mode

    property Item lastKeyPressed // Used for determining double click validity in PressArea

    // The digits row above the letters (setting number-row): every letter
    // layout whose keypad allows it (KeyPad.numberRowAllowed; not the
    // Japanese kana pad or Zhuyin, whose first row is the digits' keys, nor
    // the emoji grid). The layout has it (the keyboard is that much taller,
    // the symbols pages too, so that its height stays when switching to
    // them) ...
    readonly property bool numberRowEnabled: maliit_input_method.numberRow
        && (canvas.layoutId === "freetext" || canvas.layoutId === "email" || canvas.layoutId === "url")
        && internal.activeKeypad !== null && internal.activeKeypad.numberRowAllowed === true
    // ... and it is shown, above the letters.
    readonly property bool numberRowShown: numberRowEnabled && state === "CHARACTERS"

    // The layout may be split (KeyPad.splitAllowed).
    readonly property bool splitAllowed: internal.activeKeypad === null || internal.activeKeypad.splitAllowed !== false

    // Android's keyboard arrangement for tablets (setting tablet-layout):
    // every letter layout (KeyPad.arrangeForTablet, which leaves a layout of
    // another shape as it is) and the symbols pages
    // (Keyboard_symbols_tablet.qml). Switching it reloads the keys.
    readonly property bool tabletArrangement: maliit_input_method.tabletLayout && fullScreenItem.tablet
        && (canvas.layoutId === "freetext" || canvas.layoutId === "email" || canvas.layoutId === "url")
        && maliit_input_method.activeLanguage !== "emoji"
    onTabletArrangementChanged: {
        characterKeypadLoader.active = false;
        characterKeypadLoader.active = true;
    }

    state: "CHARACTERS"

    function closeExtendedKeys()
    {
        extendedKeysSelector.closePopover();
    }

    Loader {
        id: symbolKeypadLoader
        anchors.fill: parent
        asynchronous: false
        visible: panel.state !== "CHARACTERS"
        source: internal.symbolKeypadSource
        onVisibleChanged: internal.afterKeypadLoaded(symbolKeypadLoader)
    }

    NumberRow {
        id: numberRow
        objectName: "numberRow"
        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        height: panel.keyHeight
        visible: panel.numberRowShown
    }

    Loader {
        id: characterKeypadLoader
        objectName: "characterKeyPadLoader"
        anchors.top: panel.numberRowShown ? numberRow.bottom : parent.top
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        asynchronous: false
        visible: panel.state === "CHARACTERS"
        source: internal.characterKeypadSource
        onVisibleChanged: internal.afterKeypadLoaded(characterKeypadLoader)
    }

    ExtendedKeysSelector {
        id: extendedKeysSelector
        objectName: "extendedKeysSelector"
        anchors.fill: parent
    }

    Magnifier {
        id: magnifier
        shown: false
    }

    states: [
        State {
            name: "CHARACTERS"
        },
        State {
            name: "SYMBOLS"
        }
    ]

    onStateChanged: {
        maliit_input_method.keyboardState = state
    }

    QtObject {
        id: internal

        property Item activeKeypad: characterKeypadLoader.item
        property string characterKeypadSource: loadLayout(maliit_input_method.contentType,
                                                          maliit_input_method.activeLanguage)
        property string symbolKeypadSource: {
            var symbols = activeKeypad ? activeKeypad.symbols : "";
            if (panel.tabletArrangement && symbols === "languages/Keyboard_symbols.qml")
                return "languages/Keyboard_symbols_tablet.qml";
            return symbols;
        }

        onCharacterKeypadSourceChanged: {
            panel.state = "CHARACTERS";
        }

        function loadLayout(contentType, activeLanguage)
        {
            var language = activeLanguage.toLowerCase();
            if (!maliit_input_method.languageIsSupported(language)) {
                // If we don't have a layout for this specific locale
                // check more generic locale
                language = language.slice(0,2);
            }

            if (!maliit_input_method.languageIsSupported(language)) {
                console.log("Language '" + language + "' not supported - using 'en' instead");
                maliit_input_method.activeLanguage = "en";
                language = "en";
            }

            // NumberContentType
            if (contentType === 1) {
                canvas.layoutId = "number";
                return "languages/Keyboard_numbers.qml";
            }

            // PhoneNumberContentType
            if (contentType === 2) {
                canvas.layoutId = "telephone";
                return "languages/Keyboard_telephone.qml";
            }

            // EmailContentType
            if (contentType === 3) {
                canvas.layoutId = "email";
                return maliit_input_method.currentPluginPath + "/Keyboard_" + language + "_email.qml";
            }

            // UrlContentType
            if (contentType === 4) {
                canvas.layoutId = "url";
                return maliit_input_method.currentPluginPath + "/Keyboard_" + language + "_url_search.qml";
            }

            // FreeTextContentType used as fallback
            canvas.layoutId = "freetext";
            return maliit_input_method.currentPluginPath + "/Keyboard_" + language + ".qml";
        }

        function afterKeypadLoaded(keypad) {
            if (!keypad.visible) {
                return;
            }
            // The symbols pages use the shift state for their page: they
            // always open on page 1, and a pending capital stays for the
            // letters.
            if (keypad === symbolKeypadLoader) {
                panel.activeKeypadState = "NORMAL";
                return;
            }
            if (panel.delayedAutoCaps) {
                panel.activeKeypadState = "SHIFTED";
                panel.delayedAutoCaps = false;
            } else {
                panel.activeKeypadState = "NORMAL";
            }
        }
    }
}
