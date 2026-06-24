qt_add_executable(ut_repeat-backspace
    ut_repeat-backspace.cpp
    wordengineprobe.cpp wordengineprobe.h
    ${CMAKE_SOURCE_DIR}/src/plugin/editor.cpp
)

target_link_libraries(ut_repeat-backspace PRIVATE
    tests-common
    Qt::Core
    Qt::Gui
    Qt::Test
    PkgConfig::GSETTINGS_QT6
)

add_test(NAME ut_repeat-backspace COMMAND ut_repeat-backspace)
