qt_add_library(tests-common STATIC
    utils.cpp utils.h
    utils-gui.cpp
    inputmethodhostprobe.cpp inputmethodhostprobe.h
    mockscreen.cpp mockscreen.h
)

target_include_directories(tests-common PUBLIC
    ${CMAKE_CURRENT_SOURCE_DIR}
    ${CMAKE_SOURCE_DIR}/src
)

target_link_libraries(tests-common PUBLIC
    lomiri-keyboard
    lomiri-keyboard-view
    Qt::Core
    Qt::Gui
    Qt::Widgets
)
