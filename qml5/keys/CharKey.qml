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
import QtMultimedia 5.0
import Lomiri.Components 1.3
import Lomiri.Components.Popups 1.3

import "key_constants.js" as UI

Item {
    id: key

    property int padding: 0

    width: leftSide || rightSide ? panel.keyWidth * 2 : panel.keyWidth
    height: panel.keyHeight

    transform: Translate {
        x: {
            var gap = fullScreenItem.splitGap;
            var row = key.parent;
            // key.x: evaluated again once the row has laid the keys out.
            if (gap <= 0 || !row || key.x < -1e9)
                return 0;
            // Rows of keys (a Row: layoutDirection, no columns) split by the
            // key's place in the row, the first half (rounded up) to the
            // left. Keys anchored in an Item (the bottom row) stay where they
            // are; the space bar there leaves the gap itself (SpaceKey).
            if (typeof row.layoutDirection === "undefined" || typeof row.columns !== "undefined"
                    || !row.parent)
                return 0;
            var keys = [];
            for (var i = 0; i < row.children.length; i++) {
                var child = row.children[i];
                if (child.visible && child.width > 0)
                    keys.push(child);
            }
            var index = keys.indexOf(key);
            if (index < 0)
                return 0;
            // Each half moves up to the gap's edge: a row with an odd number
            // of keys has its middle key across the centre, and moving both
            // halves by half the gap left that key half inside it. The keys
            // at the ends of a row are twice as wide to the outside (leftSide,
            // rightSide), which is not part of what is drawn. A row whose
            // keys have splitSide set (the tablet arrangement) splits there.
            var half = key.splitHalf(keys);
            var center = row.parent.width / 2;
            if (index < half) {
                var last = keys[half - 1];
                var lastRight = row.x + last.x + last.width - (last.rightSide ? panel.keyWidth : 0);
                return center - gap / 2 - lastRight;
            }
            var first = keys[half];
            var firstLeft = row.x + first.x + (first.leftSide ? panel.keyWidth : 0);
            return center + gap / 2 - firstLeft;
        }
    }

    // Split layout: the half of its row the key goes to, -1 left, 1 right;
    // 0 (all keys of the row) for the first half rounded up to the left.
    property int splitSide: 0
    function splitHalf(keys) {
        var marked = false, left = 0;
        for (var i = 0; i < keys.length; i++) {
            if (keys[i].splitSide) {
                marked = true;
                if (keys[i].splitSide < 0)
                    left++;
            }
        }
        return marked ? left : Math.ceil(keys.length / 2);
    }

    /* to be set in keyboard layouts */
    property string label: ""
    property string shifted: ""
    property var extended; // list of extended keys
    property var extendedShifted; // list of extended keys in shifted state
    property var currentExtendedKey; // The currently highlighted extended key
    property bool highlight: false;
    property double textCenterOffset: units.gu(-0.15)

    property string valueToSubmit: keyLabel.text

    property alias acceptDoubleClick: keyMouseArea.acceptDoubleClick
    property alias horizontalSwipe: keyMouseArea.horizontalSwipe
    property alias enabled: keyMouseArea.enabled
    property alias pressTimeout: pressTimer.interval
    // Where the finger is on the key while it is down.
    property alias touchX: keyMouseArea.mouseX
    // The finger slid down out of the key (to swipe the keyboard away).
    property alias swipedOut: keyMouseArea.swipedOut
    property int annotationXOffset: 0
    property int annotationYOffset: 0

    property string action
    property bool noMagnifier: false
    property bool skipAutoCaps: false
    property bool switchBackFromSymbols: false

    property bool leftSide: false
    property bool rightSide: false

    property double rowMargin: fullScreenItem.tablet ? units.gu(UI.tabletRowMargin)
                                                     : (fullScreenItem.landscape ? units.dp(UI.phoneRowMarginLandscape)
                                                                                 : units.dp(UI.phoneRowMarginPortrait))
    property double keyMargin: fullScreenItem.tablet ? units.gu(UI.tabletKeyMargins)
                                                     : units.gu(UI.phoneKeyMargins)

    // These properties are used by autopilot to determine the visible
    // portion of the key to press
    readonly property double leftOffset: buttonRect.anchors.leftMargin
    readonly property double rightOffset: buttonRect.anchors.rightMargin

    /* design */
    property string normalColor: fullScreenItem.theme.charKeyColor
    property string pressedColor: fullScreenItem.theme.charKeyPressedColor
    property bool borderEnabled: fullScreenItem.theme.keyBorderEnabled
    property string borderColor: borderEnabled ? fullScreenItem.theme.charKeyBorderColor : "transparent"

    // Scale the font so the label fits if a long word is set
    property int fontSize: (fullScreenItem.landscape ? (height / 2) : (height / 2.8))
                           * (4 / (label.length >= 2 ? (label.length <= 6 ? label.length + 2.5 : 8) : 4));

    /// annotation shows a small label in the upper right corner
    // if the annotiation property is set, it will be used. If not, the first position in extended[] list or extendedShifted[] list will
    // be used, depending on the state. If no extended/extendedShifted arrays exist, no annotation is shown
    property string annotation: ""

    /*! indicates if the key is currently pressed/down*/
    property alias currentlyPressed: keyMouseArea.pressed

    /* internal */
    property string __annotationLabelNormal: annotation || (extended ? extended[0] : "")
    property string __annotationLabelShifted: annotation || (extendedShifted ? extendedShifted[0]: "")

    /**
     * this property specifies if the key can submit its value or not (e.g. when the popover is shown, it does not commit its value)
     */

    property bool extendedKeysShown: extendedKeysSelector.enabled

    /*
     * label changes when keyboard is in shifted mode
     * extended keys change as well when shifting keyboard, typically lower-uppercase: ê vs Ê
     */

    property string oskState: panel.activeKeypadState
    property var activeExtendedModel: (panel.activeKeypadState === "NORMAL") ? extended : extendedShifted

    // Allow action keys to override the standard key behaviour
    property bool overridePressArea: false

    // Allow to manipulate preedit if it need.
    // if allowPreeditHandler is enabled should be assigned preeditHandler.
    property bool allowPreeditHandler: false
    property var preeditHandler: null

    // Don't detect swipe changes until the swipeTimer has expired to prevent
    // accidentally selecting something other than the default extended key
    property bool swipeReady: false

    signal pressed()
    signal released()
    signal pressAndHold()
    signal doubleClicked()
    signal keySent(string key)

    // Make it possible for the visible area of the key to differ from the
    // actual key size. This allows us to extend the touch area of the bottom
    // row of keys all the way to the bottom of the keyboard, whilst
    // maintaining the same visual appearance.
    Item {
        anchors.top: parent.top
        height: panel.keyHeight
        width: parent.width

        Rectangle {
            id: buttonRect
            color: key.currentlyPressed || key.highlight ? pressedColor : normalColor
            anchors.fill: parent
            anchors.leftMargin: key.leftSide ? (parent.width - panel.keyWidth) + key.keyMargin : key.keyMargin
            anchors.rightMargin: key.rightSide ? (parent.width - panel.keyWidth) + key.keyMargin : key.keyMargin
            anchors.bottomMargin: key.rowMargin
            border{
                width: borderEnabled ? units.gu(0.1) : 0
                color: borderColor
            }
            radius: units.dp(4)

            /// label of the key
            //  the label is also the value subitted to the app

            Text {
                id: keyLabel
                text: (panel.activeKeypadState === "NORMAL") ? label : shifted;
                font.family: UI.fontFamily
                font.pixelSize: fontSize
                font.weight: Font.Light
                color: fullScreenItem.theme.fontColor
                anchors.right: parent.right
                anchors.left: parent.left
                anchors.leftMargin: units.gu(0.2)
                anchors.rightMargin: units.gu(0.2)
                anchors.verticalCenter: parent.verticalCenter
                anchors.verticalCenterOffset: key.textCenterOffset
                horizontalAlignment: Text.AlignHCenter
                // Avoid eliding characters that are slightly too wide (e.g. some emoji and chinese characters)
                elide: text.length <= 4 ? Text.ElideNone : Text.ElideRight
                visible: !panel.hideKeyLabels
            }

            /// shows an annotation
            // used e.g. for indicating the existence of extended keys

            Text {
                id: annotationLabel
                text: (panel.activeKeypadState != "NORMAL") ? __annotationLabelShifted : __annotationLabelNormal

                anchors.right: parent.right
                anchors.top: parent.top
                anchors.topMargin: units.gu(UI.annotationTopMargin)
                anchors.rightMargin: units.gu(UI.annotationRightMargin)
                transform: Translate {
                    x: annotationXOffset
                    y: annotationYOffset
                }
                font.family: UI.annotationFont
                font.pixelSize: fontSize / 3
                font.weight: Font.Light
                color: fullScreenItem.theme.annotationFontColor
                // With the digits row shown, the letters' long-press digits
                // (q 1, w 2, ...) are not hinted twice.
                visible: !panel.hideKeyLabels && !(panel.numberRowShown && /^[0-9]$/.test(text))
            }

        }
    }

    PressArea {
        id: keyMouseArea
        anchors.fill: parent

        onEnabledChanged: keyMouseArea.cancelPress()

        onPressAndHold: {
            if (overridePressArea) {
                key.pressAndHold();
                return;
            }
            if (activeExtendedModel != undefined) {
                if (maliit_input_method.useHapticFeedback)
                    pressEffect.start();

                swipeReady = false;
                swipeTimer.restart();
                magnifier.shown = false
                extendedKeysSelector.enabled = true
                extendedKeysSelector.extendedKeysModel = activeExtendedModel
                extendedKeysSelector.currentlyAssignedKey = key
                var extendedKeys = extendedKeysSelector.keys;
                var middleKey = extendedKeys.length > 1 ? Math.floor(extendedKeys.length / 2) - 1 : 0;
                extendedKeys[middleKey].highlight = true;
                currentExtendedKey = extendedKeys[middleKey];
            }
        }

        onMouseXChanged: {
            evaluateSelectorSwipe();
        }

        onMouseYChanged: {
            evaluateSelectorSwipe();
        }

        onReleased: {
            if (!swipedOut && pressTimer.running) {
                pressTimer.stop();
                evaluatePress();
            }
            key.released();
            releaseTimer.start();
        }

        onSwipedOutChanged: {
            if(swipedOut && magnifier.currentlyAssignedKey == key) {
                magnifier.shown = false;
            }
        }

        onPressed: {
            key.pressed();
            if (overridePressArea) {
                return;
            }

            pressTimer.restart()
        }

        onDoubleClicked: {
            key.doubleClicked();
            if (overridePressArea) {
                return;
            }
        }

        // Determine which extended key we're underneath when swiping,
        // highlight it and set it as the currentExtendedKey (to be committed
        // when press is released)
        function evaluateSelectorSwipe() {
            if (extendedKeysSelector.enabled && swipeReady) {
                var extendedKeys = extendedKeysSelector.keys;
                currentExtendedKey = null;
                var keyMapping = extendedKeysSelector.mapToItem(key, extendedKeysSelector.rowX, extendedKeysSelector.rowY);
                var mx = mouseX - keyMapping.x;
                var my = mouseY - keyMapping.y;
                for(var i = 0; i < extendedKeys.length; i++) {
                    var posX = extendedKeys[i].x;
                    var posY = extendedKeys[i].y;
                    if(mx > posX && mx < (posX + extendedKeys[i].width)
                       && my > posY && my < (posY + extendedKeys[i].height * 2.5)) {
                        if(!extendedKeys[i].highlight && maliit_input_method.useHapticFeedback) {
                            pressEffect.start();
                        }
                        extendedKeys[i].highlight = true;
                        currentExtendedKey = extendedKeys[i];
                    } else if('highlight' in extendedKeys[i]) {
                        extendedKeys[i].highlight = false;
                    }
                }
            }
        }

        function evaluatePress() {
            if (!key.enabled) {
                return;
            }

            magnifier.currentlyAssignedKey = key;
            magnifier.shown = !noMagnifier && maliit_input_method.enableMagnifier

            if (maliit_input_method.useAudioFeedback) {
                audioFeedback.play();
            }

            if (maliit_input_method.useHapticFeedback) {
                pressEffect.start();
            }

            // Quick workaround to fix initial autocaps - not beautiful, but works
            if (action !== "backspace") {
                panel.autoCapsTriggered = false;
            }

            event_handler.onKeyPressed(valueToSubmit, action);
        }

        function evaluateRelease() {
            if (overridePressArea) {
                return;
            }

            if (extendedKeysShown) {
                if (currentExtendedKey) {
                    keySent(currentExtendedKey.commitStr);
                    currentExtendedKey.commit();
                    currentExtendedKey = null;
                } else {
                    extendedKeysSelector.closePopover();
                }
            } else if(!keyMouseArea.swipedOut) {
                // Read this prior to altering autocaps
                const keyToSend = valueToSubmit;

                // Ctrl or Alt held on the command keys row: the key goes out
                // as a shortcut (Ctrl+C), not as text.
                if (fullScreenItem.modifierHeld && (action === "" || action === "space")) {
                    const name = fullScreenItem.commandKeyForCharacter(action === "space" ? " " : keyToSend);
                    if (name !== "") {
                        if (magnifier.currentlyAssignedKey == key)
                            magnifier.shown = false;
                        fullScreenItem.sendCommandKey(name);
                        return;
                    }
                }
                if (magnifier.currentlyAssignedKey == key) {
                    magnifier.shown = false;
                }

                if (panel.autoCapsTriggered && action != "backspace") {
                    panel.autoCapsTriggered = false;
                }
                else if (!skipAutoCaps) {
                    if (panel.activeKeypadState === "SHIFTED" && panel.state === "CHARACTERS")
                        panel.activeKeypadState = "NORMAL";
                }
                if (switchBackFromSymbols && panel.state === "SYMBOLS") {
                    panel.state = "CHARACTERS";
                }

                if (allowPreeditHandler && preeditHandler) {
                    preeditHandler.onKeyReleased(keyToSend, action);
                    return;
                }

                event_handler.onKeyReleased(keyToSend, action);
                keySent(keyToSend);
            } else if (action == "backspace") {
                // Send release from backspace if we're swiped out since
                // backspace activates on press and deactivates on release
                // to allow for repeated backspaces, unlike normal keys
                // which activate on release.
                event_handler.onKeyReleased(valueToSubmit, action);
                keySent(valueToSubmit);
            }
        }
    }

    Timer {
        id: swipeTimer
        interval: 750
        onTriggered: {
            swipeReady = true;
            keyMouseArea.evaluateSelectorSwipe();
        }
    }

    Timer {
        id: pressTimer
        interval: 0
        onTriggered: keyMouseArea.evaluatePress()
    }

    Timer {
        id: releaseTimer
        interval: pressTimer.interval
        onTriggered: keyMouseArea.evaluateRelease();
    }

    Connections {
        target: swipeArea.drag
        function onActiveChanged() {
            if (swipeArea.drag.active)
                keyMouseArea.cancelPress();
        }
    }
}
