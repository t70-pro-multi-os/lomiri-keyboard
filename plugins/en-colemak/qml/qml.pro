TOP_BUILDDIR = $$OUT_PWD/../../..
TOP_SRCDIR = $$PWD/../../..

include($${TOP_SRCDIR}/config.pri)

TARGET = dummy
TEMPLATE = lib

lang_en-colemak.path = "$$LOMIRI_KEYBOARD_PLUGIN_DIR/en-colemak/"
lang_en-colemak.files = *.qml *.js

INSTALLS += lang_en-colemak

# for QtCreator
OTHER_FILES += \
    Keyboard_en-colemak.qml \
    Keyboard_en-colemak_email.qml \
    Keyboard_en-colemak_url.qml \
    Keyboard_en-colemak_url_search.qml

