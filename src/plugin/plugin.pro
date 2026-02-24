include(../config.pri)
include(../config-plugin.pri)

TOP_BUILDDIR = $${OUT_PWD}/../../
TARGET = $${LOMIRI_KEYBOARD_PLUGIN_TARGET}
TEMPLATE = lib
LIBS += \
    $${TOP_BUILDDIR}/$${LOMIRI_KEYBOARD_VIEW_LIB} \
    $${TOP_BUILDDIR}/$${LOMIRI_KEYBOARD_LIB} \
    -lgsettings-qt
PRE_TARGETDEPS += $${TOP_BUILDDIR}/$${LOMIRI_KEYBOARD_VIEW_LIB} $${TOP_BUILDDIR}/$${LOMIRI_KEYBOARD_LIB}
INCLUDEPATH += ../lib ../view
DEFINES += MALIIT_DEFAULT_PROFILE=\\\"$$MALIIT_DEFAULT_PROFILE\\\"

emoji_data.target = emojidata.xml
emoji_data.commands = guile --no-auto-compile ../../tools/gen-emoji.scm
QMAKE_EXTRA_TARGETS += emoji_data
QMAKE_CLEAN += emojidata.xml

emoji_autogen.target = emojidata.h
emoji_autogen.commands = xml2ag emojidata.xml
emoji_autogen.depends = emoji_data
QMAKE_EXTRA_TARGETS += emoji_autogen
QMAKE_CLEAN += emojidata.h

contains(QT_MAJOR_VERSION, 4) {
    QT = core gui dbus
} else {
    QT = core gui widgets quick qml dbus
}

CONFIG += \
    plugin \

HEADERS += \
    plugin.h \
    inputmethod.h \
    inputmethod_p.h \
    editor.h \
    greeterstatus.h \
    keyboardgeometry.h \
    keyboardsettings.h \
    emojidata.h \
    emojimodel.h \
#    updatenotifier.h \

SOURCES += \
    plugin.cpp \
    inputmethod.cpp \
    editor.cpp \
    greeterstatus.cpp \
    keyboardgeometry.cpp \
    keyboardsettings.cpp \
    emojimodel.cpp \
#    updatenotifier.cpp \

target.depends = emoji_autogen
target.path += $${MALIIT_PLUGINS_DIR}
INSTALLS += target

include(../word-prediction.pri)
