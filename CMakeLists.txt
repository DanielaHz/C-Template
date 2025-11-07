cmake_minimum_required(VERSION 3.16) # cmake version 

# Initial configuration 
if(NOT DEFINED CMAKE_TOOLCHAIN_FILE AND DEFINED ENV{CMAKE_TOOLCHAIN_FILE})
    set(CMAKE_TOOLCHAIN_FILE $ENV{CMAKE_TOOLCHAIN_FILE})
endif()

project(cppTemplate) # project name
set(TargetName cppTemplate) # executable name

# C++ settings
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS ON)

# set the name of the execuatable 
add_executable(${TargetName})

# Target sources
target_sources(${TargetName} PRIVATE 
            ${PROJECT_SOURCE_DIR}/src/main.cpp
            )  