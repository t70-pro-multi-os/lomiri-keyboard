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
import Lomiri.Components 1.3

import "key_constants.js" as UI
import "languages.js" as Languages

ActionKey {
    id: spaceBar
    label: " ";
    shifted: " ";

    normalColor: fullScreenItem.theme.charKeyColor
    pressedColor: fullScreenItem.theme.charKeyPressedColor

    action: "space"
    switchBackFromSymbols: true

    overridePressArea: true

    // Split layout: the gap in the middle of the screen, in this key's
    // coordinates (x of its centre and its width).
    readonly property real splitGap: fullScreenItem.splitGap
    readonly property real gapCenter: splitGap > 0 && panel ? panel.width / 2 - x : -1

    Rectangle {
        visible: parent.splitGap > 0
        x: parent.gapCenter - parent.splitGap / 2
        width: parent.splitGap
        y: 0
        height: parent.height
        color: fullScreenItem.theme.backgroundColor
        z: 1
    }

    Label {
        anchors.centerIn: parent
        anchors.horizontalCenterOffset: parent.splitGap > 0
            ? (parent.gapCenter - parent.splitGap / 2) / 2 - parent.width / 2 : 0
        anchors.verticalCenterOffset: -parent.rowMargin / 2 - units.gu(0.15)
        font.family: UI.fontFamily
        font.weight: Font.Light
        font.pixelSize: parent.fontSize * 0.6
        opacity: UI.spaceOpacity
        // The active language in its own name, faintly (한국어, English);
        // arrows while a slide moves the cursor.
        text: spaceBar.sliding ? "‹   ›" : Languages.languageIdToNativeName(maliit_input_method.activeLanguage)
        horizontalAlignment: Text.AlignHCenter
        visible: !panel.hideKeyLabels
    }

    // Sliding along the space bar moves the cursor a character for each
    // step, as on Android's keyboards (setting space-swipe-cursor); the key
    // then types no space. Holding it without moving turns the keyboard into
    // the cursor pad, as before.
    property bool sliding: false
    property real slideX: 0
    readonly property real slideStart: units.gu(1.5)
    readonly property real slideStep: units.gu(1.2)

    function slideTo(x) {
        if (!sliding) {
            if (!maliit_input_method.spaceSwipeCursor || Math.abs(x - slideX) < slideStart)
                return;
            sliding = true;
            fullScreenItem.commitPreedit();
            slideX += x > slideX ? slideStart - slideStep : slideStep - slideStart;
        }
        while (x <= slideX - slideStep) {
            fullScreenItem.sendLeftKey();
            slideX -= slideStep;
            stepFeedback();
        }
        while (x >= slideX + slideStep) {
            fullScreenItem.sendRightKey();
            slideX += slideStep;
            stepFeedback();
        }
    }

    // A light tick for each character the cursor moves (vibration setting).
    function stepFeedback() {
        if (maliit_input_method.useHapticFeedback)
            pressEffect.start();
    }

    MouseArea {
        id: swipeArea
        anchors.fill: parent

        onPressAndHold: {
            if (spaceBar.sliding)
                return;
            fullScreenItem.prevSwipePositionX = mouseX
            fullScreenItem.prevSwipePositionY = mouseY
            fullScreenItem.cursorSwipe = true
            spaceKey.currentlyPressed = false
        }

        onPressed: {
            fullScreenItem.keyFeedback();
            spaceKey.currentlyPressed = true
            spaceBar.sliding = false
            spaceBar.slideX = mouseX
            fullScreenItem.timerSwipe.stop()
        }
        onReleased: {
            if (fullScreenItem.cursorSwipe) {
                fullScreenItem.timerSwipe.restart()
            } else if (spaceBar.sliding) {
                spaceBar.sliding = false
                spaceBar.currentlyPressed = false
            } else {
                spaceKey.currentlyPressed = false
                if (fullScreenItem.modifierHeld) {
                    // Ctrl or Alt held on the command keys row: Ctrl+Space.
                    fullScreenItem.sendCommandKey("Space")
                    return
                }
                event_handler.onKeyReleased("", "space")
                if (switchBackFromSymbols && panel.state === "SYMBOLS") {
                    panel.state = "CHARACTERS"
                }
            }
        }
        onCanceled: {
            spaceBar.sliding = false
            spaceBar.currentlyPressed = false
        }

        onMouseXChanged: {
            if (fullScreenItem.cursorSwipe) {
                fullScreenItem.processSwipe(mouseX, mouseY);
            } else if (pressed) {
                spaceBar.slideTo(mouseX);
            }
        }
    }

}
