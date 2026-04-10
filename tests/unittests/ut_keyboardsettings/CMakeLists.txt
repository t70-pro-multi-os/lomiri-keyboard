qt_add_executable(ut_keyboardsettings
    fake_qgsettings.cpp
    qgsettings.h
    ut_keyboardsettings.cpp
    ${CMAKE_SOURCE_DIR}/src/plugin/keyboardsettings.cpp
)

target_include_directories(ut_keyboardsettings PRIVATE
    ${CMAKE_CURRENT_SOURCE_DIR}
    ${CMAKE_SOURCE_DIR}/src
)

target_link_libraries(ut_keyboardsettings PRIVATE
    Qt::Core
    Qt::Test
)

add_test(NAME ut_keyboardsettings COMMAND ut_keyboardsettings)
