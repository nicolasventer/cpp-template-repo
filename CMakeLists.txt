cmake_minimum_required(VERSION 3.14)
project(MathTemplate LANGUAGES CXX C)

# Use C++20
set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
set(CMAKE_POSITION_INDEPENDENT_CODE ON)

# -------------------------------
# Warning flags (GCC/Clang)
# -------------------------------
add_library(project_warnings INTERFACE)

target_compile_options(project_warnings INTERFACE
  -Wall
  -Wextra
  -Wpedantic
  -Wconversion
  -Wshadow
  -Wsign-conversion
  -Wswitch-enum
  -Wnull-dereference
  -Wno-gnu-zero-variadic-macro-arguments
  -Wno-c2y-extensions
)

# -------------------------------
# Source variables
# -------------------------------


# Executable-only sources
set(APP_SOURCES
  src/main.cpp
)

# -------------------------------
# Executable
# -------------------------------
add_executable(MyProject)
set_target_properties(MyProject PROPERTIES OUTPUT_NAME prj)

# Executable sources
target_sources(MyProject
  PRIVATE
  src/main.cpp
)

# Executable include directories
target_include_directories(MyProject
  PUBLIC
  src
)

# Link executable to warning flags
target_link_libraries(MyProject PRIVATE project_warnings)

# -------------------------------
# Installation
# -------------------------------

# Install binary
install(TARGETS MyProject
  RUNTIME DESTINATION bin
)

# Install headers
install(DIRECTORY include/ DESTINATION include FILES_MATCHING PATTERN "*.hpp")
