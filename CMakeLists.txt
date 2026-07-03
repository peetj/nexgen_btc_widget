cmake_minimum_required(VERSION 3.21)
project(nexgen_btc_widget VERSION 0.1.0 LANGUAGES CXX)

set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_AUTOUIC ON)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Find Qt6 components
find_package(Qt6 REQUIRED COMPONENTS Core Widgets Network)

# Add subdirectories for dependencies
add_subdirectory(external/nexgen_qt_sys)
add_subdirectory(external/nexgen_qt_themeset)

# Create the executable
add_executable(nexgen_btc_widget
    src/main.cpp
    src/BtcWidget.h
    src/BtcWidget.cpp
    src/BtcPriceFetcher.h
    src/BtcPriceFetcher.cpp
    src/AssetManager.h
    src/AssetManager.cpp
)

# Link libraries
target_link_libraries(nexgen_btc_widget 
    PRIVATE 
        Qt6::Core 
        Qt6::Widgets 
        Qt6::Network
        nexgen::qt_sys
        nexgen::qt_themeset
)

# Include directories
target_include_directories(nexgen_btc_widget PRIVATE src)

# Platform-specific settings for Windows
if (WIN32)
    # Set executable properties for Windows
    set_target_properties(nexgen_btc_widget PROPERTIES
        WIN32_EXECUTABLE TRUE
    )
    
    # Add Windows-specific definitions
    target_compile_definitions(nexgen_btc_widget PRIVATE NXG_WIN=1)
endif()