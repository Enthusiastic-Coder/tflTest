cmake_minimum_required(VERSION 3.21)
project(TFLTest LANGUAGES CXX)

if(ANDROID)
    message(FATAL_ERROR "This CMake project builds the desktop downloader.")
endif()

foreach(required_file IN ITEMS sdk/include/jibbs/math/MathSupport.h qtstomp/qstomp.cpp qtstomp/qstomp.h qtstomp/qstomp_global.h qtstomp/qstomp_p.h)
    if(NOT EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/${required_file}")
        message(FATAL_ERROR
            "Missing ${required_file}. Use the full TFLTest checkout and run "
            "'git submodule update --init --recursive' from the repository root.")
    endif()
endforeach()

find_package(Qt6 REQUIRED COMPONENTS Core Gui Widgets Network Concurrent Xml)

set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTOUIC ON)

add_executable(TFLTest WIN32
    main.cpp
    Widget.cpp
    Widget.h
    Widget.ui
    NetworkRailScheduleJSON.cpp
    NetworkRailScheduleJSON.h
    NetworkRailStnsCSV.cpp
    NetworkRailStnsCSV.h
    OSMData.cpp
    OSMData.h
    OSMRenderer.cpp
    OSMRenderer.h
    OSMRendererBase.cpp
    OSMRendererBase.h
    OSMTileDownloader.cpp
    OSMTileDownloader.h
    OSMTileGenerator.cpp
    OSMTileGenerator.h
    OSMWorker.cpp
    OSMWorker.h
    RawScaleOSMRenderer.cpp
    RawScaleOSMRenderer.h
    TFLRouteCompression.cpp
    TFLRouteCompression.h
    TFLRouteWorker.cpp
    TFLRouteWorker.h
    TileHelpers.h
    TocLoader.cpp
    TocLoader.h
    csvfileload.h
    qtstomp/qstomp.cpp
    qtstomp/qstomp.h
    qtstomp/qstomp_global.h
    qtstomp/qstomp_p.h
)
target_compile_features(TFLTest PRIVATE cxx_std_17)
target_include_directories(TFLTest PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}" sdk/include qtstomp)
target_link_libraries(TFLTest PRIVATE
    Qt6::Core Qt6::Gui Qt6::Widgets Qt6::Network Qt6::Concurrent Qt6::Xml
)

if(WIN32)
    target_link_libraries(TFLTest PRIVATE shell32)
    set_target_properties(TFLTest PROPERTIES
        RUNTIME_OUTPUT_DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}/$<CONFIG>"
    )
endif()

install(TARGETS TFLTest RUNTIME DESTINATION .)
install(DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/data" DESTINATION . OPTIONAL)
if(WIN32)
    add_custom_command(TARGET TFLTest POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_if_different
            "${CMAKE_CURRENT_SOURCE_DIR}/Refresh-TfL-Routes.bat" "$<TARGET_FILE_DIR:TFLTest>"
        VERBATIM)
    install(FILES Refresh-TfL-Routes.bat DESTINATION .)
    install(DIRECTORY "${CMAKE_CURRENT_SOURCE_DIR}/openssl/win64/" DESTINATION . OPTIONAL)

    option(TFLTEST_DEPLOY_QT "Deploy the selected Qt runtime during installation" ON)
    if(TFLTEST_DEPLOY_QT)
        install(CODE "
            if(CMAKE_INSTALL_CONFIG_NAME STREQUAL \"Debug\")
                set(deploy_configuration --debug)
            else()
                set(deploy_configuration --release)
            endif()
            execute_process(
                COMMAND \"$<TARGET_FILE:Qt6::windeployqt>\" \${deploy_configuration}
                    \"\$ENV{DESTDIR}\${CMAKE_INSTALL_PREFIX}/TFLTest.exe\"
                COMMAND_ERROR_IS_FATAL ANY
            )
        ")
    endif()
endif()
