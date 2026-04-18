local ls = require("luasnip")
local s = ls.snippet
local i = ls.insert_node
local fmt = require("luasnip.extras.fmt").fmt

ls.add_snippets("cmake", {
    s(
        "cmake-basic",
        fmt(
            [[
cmake_minimum_required(VERSION [cmake_version])

project([project_name])

set(PROJECT_DIR "${CMAKE_CURRENT_SOURCE_DIR}")
set(PROJECT_SOURCE_DIR "${PROJECT_DIR}/src")
set(PROJECT_BINARY_DIR "${PROJECT_DIR}/bin/${CMAKE_BUILD_TYPE}")

add_executable(${PROJECT_NAME}
    [sources]
)

set_target_properties(${PROJECT_NAME} PROPERTIES
        ARCHIVE_OUTPUT_DIRECTORY ${PROJECT_BINARY_DIR}
        LIBRARY_OUTPUT_DIRECTORY ${PROJECT_BINARY_DIR}
        RUNTIME_OUTPUT_DIRECTORY ${PROJECT_BINARY_DIR}
)

target_include_directories(${PROJECT_NAME} PUBLIC ${PROJECT_SOURCE_DIR})

target_compile_features(${PROJECT_NAME} PUBLIC [cxx_standard])
    ]],
            {
                cmake_version = i(1, "3.20"),
                cxx_standard = i(2, "cxx_std_23"),
                project_name = i(3),
                sources = i(4, "src/main.cpp"),
            },
            { delimiters = "[]" }
        )
    ),
    s(
        "cmake-multiple",
        fmt(
            [[
cmake_minimum_required(VERSION [cmake_version])
set(CMAKE_CXX_STANDARD [cxx_standard])

set(WORKSPACE_NAME "[workspace_name]")
project(${WORKSPACE_NAME})

set(WORKSPACE_DIR ${CMAKE_CURRENT_SOURCE_DIR})
set(WORKSPACE_DEPS_DIR "${WORKSPACE_DIR}/deps/")
set(WORKSPACE_ARTIFACT_DIR "${WORKSPACE_DIR}/bin-int/")
set(WORKSPACE_BINARY_DIR "${WORKSPACE_DIR}/bin/")

# prevent installing to system directories.
set(CMAKE_INSTALL_PREFIX "${WORKSPACE_BINARY_DIR}" CACHE INTERNAL "")

add_subdirectory([sub_project])
    ]],
            {
                cmake_version = i(1, "3.20"),
                cxx_standard = i(2, "23"),
                workspace_name = i(3),
                sub_project = i(4),
            },
            { delimiters = "[]" }
        )
    ),
    s(
        "cmake-subproject",
        fmt(
            [[
project([project_name])

set(PROJECT_DIR "${CMAKE_CURRENT_SOURCE_DIR}")
# set(PROJECT_RESOURCE_DIR "${PROJECT_DIR}/rsc")
set(PROJECT_SOURCE_DIR "${PROJECT_DIR}/src")
set(PROJECT_ARTIFACT_DIR "${WORKSPACE_ARTIFACT_DIR}/${CMAKE_BUILD_TYPE}/${PROJECT_NAME}")
set(PROJECT_BINARY_DIR "${WORKSPACE_BINARY_DIR}/${CMAKE_BUILD_TYPE}/${PROJECT_NAME}")

add_executable(${PROJECT_NAME}
    [sources]
)

set_target_properties(${PROJECT_NAME} PROPERTIES
    ARCHIVE_OUTPUT_DIRECTORY ${PROJECT_ARTIFACT_DIR}
    LIBRARY_OUTPUT_DIRECTORY ${PROJECT_BINARY_DIR}
    RUNTIME_OUTPUT_DIRECTORY ${PROJECT_BINARY_DIR}
)
target_compile_features(${PROJECT_NAME} PUBLIC [cxx_standard])

target_include_directories(${PROJECT_NAME} PUBLIC ${PROJECT_SOURCE_DIR})

target_compile_features(${PROJECT_NAME} PUBLIC [cxx_standard])

# add_dependencies(${PROJECT_NAME} other_subproject)

# uncomment to copy resource-dir to output-dir
# broken: does not copy if only resources changed
# if (IS_DIRECTORY ${PROJECT_RESOURCE_DIR})
#     add_custom_command(TARGET ${PROJECT_NAME} PRE_BUILD
#             COMMAND ${CMAKE_COMMAND} -E copy_directory ${PROJECT_RESOURCE_DIR} $<TARGET_FILE_DIR:${PROJECT_NAME}>/rsc
#             COMMENT "Copying sandbox resource files ..."
#     )
# endif()

        ]],
            {
                project_name = i(1),
                sources = i(2, "src/main.cpp"),
            },
            { delimiters = "[]" }
        )
    ),
})
