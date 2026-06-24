TEMPLATE = subdirs
SUBDIRS = \
    common \
    ut_editor \
    ut_keyboardgeometry \
    ut_keyboardsettings \
    ut_languagefeatures \
    ut_preedit-string \
    ut_repeat-backspace \
    ut_text \
    ut_word-candidates \
    ut_wordengine \

ut_editor.depends = common
ut_keyboardgeometry.depends = common
ut_keyboardsettings.depends = common
ut_languagefeatures.depends = common
ut_preedit-string.depends = common
ut_repeat-backspace.depends = common
ut_text.depends = common
ut_word-candidates.depends = common
ut_wordengine.depends = common

QMAKE_EXTRA_TARGETS += check
check.target = check
check.CONFIG = recursive
