cmake_minimum_required(VERSION 3.25)


# =============================================
# Project Configuration
# =============================================

include("${CMAKE_CURRENT_SOURCE_DIR}/ProjectConfig.cmake")

project(${PROJECT_NAME}
    VERSION ${PROJECT_VERSION}
    LANGUAGES CXX
)


# =============================================
# Language Configuration
# =============================================

# Default is C++20, override with -DCMAKE_CXX_STANDARD=23
if(NOT DEFINED CMAKE_CXX_STANDARD)
    set(CMAKE_CXX_STANDARD 20)
endif()
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

set(CMAKE_EXPORT_COMPILE_COMMANDS ON)


# =============================================
# Project
# =============================================

add_executable(${PROJECT_NAME}
    src/main.cpp
)


# =============================================
# Dependencies
# =============================================

include(Dependencies.cmake)


# =============================================
# Compiler Options
# =============================================

# MSVC is checked first so clang-cl gets /W4, not -Wall
if(MSVC)
    target_compile_options(${PROJECT_NAME} PRIVATE
        /W4
    )
elseif(CMAKE_CXX_COMPILER_ID MATCHES "Clang|GNU")
    target_compile_options(${PROJECT_NAME} PRIVATE
        -Wall
        -Wextra
        -Wpedantic
    )
endif()
