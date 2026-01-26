qt_add_library(lomiri-keyboard-view STATIC
    abstracttexteditor.cpp abstracttexteditor.h
    setup.cpp setup.h
)

target_include_directories(lomiri-keyboard-view PUBLIC
    ../lib
)

target_link_libraries(lomiri-keyboard-view PUBLIC
    lomiri-keyboard
    Qt::Core
    Qt::Gui
    Qt::Widgets
)
