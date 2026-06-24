qt_add_executable(ut_editor
    ut_editor.cpp
    wordengineprobe.cpp wordengineprobe.h
    ${CMAKE_SOURCE_DIR}/src/plugin/editor.cpp
)

target_link_libraries(ut_editor PRIVATE
    tests-common
    Qt::Core
    Qt::Gui
    Qt::Test
    PkgConfig::GSETTINGS_QT6
)

add_test(NAME ut_editor COMMAND ut_editor)
