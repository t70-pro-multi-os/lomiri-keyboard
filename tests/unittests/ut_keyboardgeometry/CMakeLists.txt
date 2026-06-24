qt_add_executable(ut_keyboardgeometry
    ut_keyboardgeometry.cpp
    ${CMAKE_SOURCE_DIR}/src/plugin/keyboardgeometry.cpp
)

target_include_directories(ut_keyboardgeometry PRIVATE
    ${CMAKE_SOURCE_DIR}/src
)

target_link_libraries(ut_keyboardgeometry PRIVATE
    Qt::Core
    Qt::Test
)

add_test(NAME ut_keyboardgeometry COMMAND ut_keyboardgeometry)
