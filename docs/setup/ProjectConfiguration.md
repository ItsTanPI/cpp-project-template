# Project Configuration

Project-level information is maintained in `ProjectConfig.cmake` in the project root directory.

## Configuration File

```cmake
set(PROJECT_NAME "Project")
set(PROJECT_VERSION "0.0.1")

set(PROJECT_VERSION_MAJOR 0)
set(PROJECT_VERSION_MINOR 0)
set(PROJECT_VERSION_PATCH 1)
```

## Project Name

`PROJECT_NAME` defines the project name.

```cmake
set(PROJECT_NAME "MyProject")
```

The name is passed to CMake through the `project()` command and is used as the executable target name.

## Project Version

The project follows semantic versioning:

`MAJOR.MINOR.PATCH`

| Component | Description                              |
| --------- | ---------------------------------------- |
| MAJOR     | Breaking changes or incompatible updates |
| MINOR     | New features and functionality           |
| PATCH     | Bug fixes and minor corrections          |

Example:

```cmake
set(PROJECT_VERSION "0.0.1")
```

The initial project version is `0.0.1`.

## Version Components

CMake automatically provides the following variables through the `project()` command:

- `PROJECT_VERSION_MAJOR`
- `PROJECT_VERSION_MINOR`
- `PROJECT_VERSION_PATCH`

These can be used throughout the CMake configuration without defining them separately.

## Applying Configuration

The root `CMakeLists.txt` loads the configuration:

```cmake
include(ProjectConfig)

project(${PROJECT_NAME}
    VERSION ${PROJECT_VERSION}
    LANGUAGES CXX
)
```

Change `ProjectConfig.cmake` when renaming the project or updating its version.
