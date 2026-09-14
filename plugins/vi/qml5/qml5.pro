TOP_BUILDDIR = $$OUT_PWD/../../..
TOP_SRCDIR = $$PWD/../../..

include($${TOP_SRCDIR}/config.pri)

TARGET = dummy
TEMPLATE = lib

lang_vi.path = "$$LOMIRI_KEYBOARD_PLUGIN_DIR/vi/"
lang_vi.files = *.qml *.js

lang_vi_keys.path = "$$LOMIRI_KEYBOARD_PLUGIN_DIR/vi/keys"
lang_vi_keys.files = keys/*.qml keys/*.js

INSTALLS += lang_vi lang_vi_keys

# for QtCreator
OTHER_FILES += \
    Keyboard_vi.qml \
    Keyboard_vi_email.qml \
    Keyboard_vi_url.qml \
    Keyboard_vi_url_search.qml
