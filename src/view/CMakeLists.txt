qt_add_library(lomiri-keyboard-view STATIC
    abstracttexteditor.cpp abstracttexteditor.h
    setup.cpp setup.h
)
set_target_properties(lomiri-keyboard-view PROPERTIES POSITION_INDEPENDENT_CODE ON)

target_include_directories(languageplugin PUBLIC
  $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}>
)

target_link_libraries(lomiri-keyboard-view PUBLIC
    lomiri-keyboard
    Qt::Core
    Qt::Gui
    Qt::Widgets
)
