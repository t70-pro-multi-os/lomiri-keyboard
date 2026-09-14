/*
 * Copyright 2026 Tu Anh Vu <yu.development@gmail.com>
 * Copyright 2026 UBports Foundation
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU Lesser General Public License as published by
 * the Free Software Foundation; version 3.
 */

import QtQuick 2.4
import keys 1.0
import "vitelex.js" as Telex

BackspaceKey {
    property string preedit: maliit_input_method.preedit
    property bool isPreedit: preedit !== ""

    overridePressArea: true

    onReleased: {
        if (isPreedit) {
            maliit_input_method.preedit = Telex.handleBackspace(preedit);
        } else {
            event_handler.onKeyReleased("", action);
        }
    }

    onPressed: {
        if (maliit_input_method.useAudioFeedback) {
            audioFeedback.play();
        }

        if (maliit_input_method.useHapticFeedback) {
            pressEffect.start();
        }

        if (!isPreedit) {
            event_handler.onKeyPressed("", action);
        }
    }
}
