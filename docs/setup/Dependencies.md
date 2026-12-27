# Dependencies

External libraries are managed using CMake FetchContent.

Dependency configuration is maintained in:

`Dependencies.cmake`

Downloaded dependency source code is stored inside `external/`.

## Adding a Dependency

Use `FetchContent_Declare()` to define a dependency.

Example:

```cmake
include(FetchContent)

FetchContent_Declare(
    LibraryName
    GIT_REPOSITORY https://github.com/author/library.git
    GIT_TAG v1.0.0
    GIT_SHALLOW TRUE
    SOURCE_DIR "${PROJECT_SOURCE_DIR}/external/LibraryName"
)

FetchContent_MakeAvailable(LibraryName)
```

Replace the repository URL, version and directory with the appropriate values.

## Version Selection

Always use a specific release tag or commit hash.

Avoid floating references such as:

```cmake
GIT_TAG main
```

Pinned versions make dependency retrieval more predictable.

## Header-Only Libraries

For header-only libraries, create an interface target:

```cmake
add_library(LibraryName INTERFACE)

target_include_directories(LibraryName SYSTEM INTERFACE
    "${PROJECT_SOURCE_DIR}/external/LibraryName/include"
)
```

Link the target to the project:

```cmake
target_link_libraries(${PROJECT_NAME} PRIVATE
    LibraryName
)
```

Adjust the include directory to match the library's actual structure.

## Compiled Libraries

For libraries that require compilation, create an appropriate CMake target or use the target provided by the dependency.

Example:

```cmake
add_library(LibraryName STATIC
    external/LibraryName/source.cpp
)

target_include_directories(LibraryName PUBLIC
    external/LibraryName/include
)
```

Linking Dependencies

Link dependencies to the project using target_link_libraries().

Example:

```cmake
target_link_libraries(${PROJECT_NAME} PRIVATE
    RTM::RTM
    enkiTS
)
```

Use PRIVATE, PUBLIC, or INTERFACE depending on whether the dependency is needed internally or exposed through the project's public interface.

## Updating Dependencies

To update a dependency:

1. Change its `GIT_TAG` in `Dependencies.cmake`.
2. Remove its existing source directory under `external/` if necessary.
3. Reconfigure the project using CMake.
4. Build the project again.

## Important Notes

- Keep dependency configuration in `Dependencies.cmake`.
- Keep downloaded sources inside `external/`.
- Avoid modifying downloaded dependency source code directly.
- Check each library's license before including it in a project.
- Not every dependency provides a CMake build configuration. Such dependencies may require manually defined targets.
