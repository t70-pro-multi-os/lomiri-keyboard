qt_add_executable(ut_wordengine
    ut_wordengine.cpp
)

target_link_libraries(ut_wordengine PRIVATE
    tests-common
    Qt::Core
    Qt::Gui
    Qt::Qml
    Qt::Test
)

add_test(NAME ut_wordengine COMMAND ut_wordengine)
