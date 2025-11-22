cmake_minimum_required(VERSION 3.28.0)
project(CLib
    VERSION 1.0
    LANGUAGES CXX)

set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
set(CMAKE_CXX_STANDARD 17)

find_package(pxr REQUIRED)
find_package(OpenGL REQUIRED)

add_library(lib SHARED Lib.cpp)

# Use a more robust path to the Swift build directory
target_include_directories(lib PUBLIC ${CMAKE_SOURCE_DIR}/../.build/arm64-apple-macosx/debug)

target_link_libraries(lib PRIVATE ${CMAKE_SOURCE_DIR}/../.build/arm64-apple-macosx/debug/libMath.dylib)
target_link_libraries(lib PRIVATE ${PXR_LIBRARIES})

# set(CMAKE_CXX_STANDARD 17)

# find_package(pxr REQUIRED)
# find_package(OpenGL REQUIRED)

# add_library(lib SHARED Lib.cpp Lib.hpp) # declare a library target of type SHARED / dynamic lib
# set_target_properties(lib PROPERTIES VERSION ${PROJECT_VERSION}) # set version property of library target // not req
# set_target_properties(lib PROPERTIES PUBLIC_HEADER "Lib.hpp") # set public header property of library target - better practice to place inside include/ folder // not req
# target_include_directories(lib PUBLIC ../.build/arm64-apple-macosx/debug) 
# target_link_libraries(lib PRIVATE ../.build/arm64-apple-macosx/debug/libMath.dylib) # link OpenGL framework
# # target_include_directories(lib PRIVATE $privatedirs) # set any private include dirs if needed
# target_link_libraries(lib PRIVATE ${PXR_LIBRARIES})