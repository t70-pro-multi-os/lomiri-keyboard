qt_add_executable(lomiri-keyboard-benchmark
    main.cpp
)

target_include_directories(lomiri-keyboard-benchmark PRIVATE
    ../src/lib
)

target_link_libraries(lomiri-keyboard-benchmark PRIVATE
    lomiri-keyboard
    Qt::Core
    Qt::Gui
    Qt::Quick
)

install(TARGETS lomiri-keyboard-benchmark
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
