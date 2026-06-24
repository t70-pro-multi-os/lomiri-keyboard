qt_add_executable(ut_text
    ut_text.cpp
)

target_link_libraries(ut_text PRIVATE
    lomiri-keyboard
    Qt::Core
    Qt::Test
)

add_test(NAME ut_text COMMAND ut_text)
