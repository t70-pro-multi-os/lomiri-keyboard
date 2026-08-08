set(PLUGIN_NAME en@dv)
# We can't use an @ symbol in a CMake target name
# https://cmake.org/cmake/help/latest/policy/CMP0037.html
set(PLUGIN_TARGET en-dvplugin)

add_subdirectory(src)
add_subdirectory(qml6)
