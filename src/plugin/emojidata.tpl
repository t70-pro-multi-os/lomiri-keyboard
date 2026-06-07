[+ AutoGen5 template h +]
/*
 * Copyright (C) 2026 UBports Foundation.
 *
 * SPDX-License-Identifier: Unicode-DFS-2016
 *
 * This file was generated from Unicode CLDR data.
 */

#ifndef EMOJIDATA_H
#define EMOJIDATA_H

#include <QStringList>
#include <QMap>

namespace GeneratedData {

inline QStringList emojiBasesList()
{
    return {[+ FOR variants "," +]"[+ base[0] . text +]"[+ ENDFOR base +]};
}

inline QMap<QString, QStringList> emojiVariantsList()
{
    return {
#if defined(__aarch64__) || defined(__x86_64__)
	[+ FOR variants +][+
        IF (< 1 (count "variant")) +]
        {"[+ base[0] . text +]", {[+
            FOR variant "," +]"[+ text +]"[+
            ENDFOR variant +]}}[+
            IF (not (last-for?)) +],[+ ENDIF +][+
        ENDIF +][+
    ENDFOR variants +]
#endif
	};
}

inline QMap<QString, int> emojiCategories()
{
	return {[+ FOR category ","+]
		{"[+ name +]", [+ start +]}[+
	ENDFOR category +]};
}

}

#endif // EMOJIDATA_H
