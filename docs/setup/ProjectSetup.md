# Project Setup

This document explains how to set up the development environment and prepare the project for development.

## Requirements

Install the following tools before setting up the project:

- **CMake 3.25 or later:** Project configuration and build system.
- **Ninja:** Build system generator.
- **A C++ compiler:** Clang, GCC, or MSVC.
- **Git:** Source control and dependency downloads.

Make sure these tools are available through the system PATH.

## Initial Setup

1. Clone or copy the project repository.
2. Open the project root directory.
3. Configure the project name and version in `ProjectConfig.cmake`.
4. Create `CMakeUserPresets.json` to select your preferred compiler. See [Build Configuration](../build/BuildConfiguration.md).
5. Configure the development build:

```bash
cmake --preset dev-local
```

6. Build the project:

```bash
cmake --build --preset dev
```

**Note:** The compiler must be selected before the first configuration. CMake caches the compiler selection in the build directory.

## Verifying the Setup

After a successful build, the development build files should be available under:

```text
build/
└── dev/
```

The project is now ready for development.

## Troubleshooting

- **CMake not found:** Check the CMake installation and PATH.
- **Ninja not found:** Check the Ninja installation and PATH.
- **Compiler not found:** Verify the selected compiler and its environment configuration.
- **Dependency download failed:** Check the internet connection and Git installation.
- **Configuration failed:** Check the CMake output for errors.
- **Compiler change not applied:** Remove the corresponding build directory and configure it again using your local preset.
