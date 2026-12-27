# Build Configuration

The project uses CMake Presets to manage development and release builds.

## Presets

The shared `CMakePresets.json` defines two build configurations:

| Preset    | Build Type | Build Directory |
| --------- | ---------- | --------------- |
| `dev`     | Debug      | `build/dev`     |
| `release` | Release    | `build/release` |

Both configurations use Ninja as the build system and generate `compile_commands.json` for IDE and language-server support.

## Compiler Configuration

The shared presets do not specify a compiler. Each developer can choose their preferred compiler through `CMakeUserPresets.json`.

Create `CMakeUserPresets.json` in the project root:

```json
{
	"version": 6,
	"configurePresets": [
		{
			"name": "dev-local",
			"inherits": "dev",
			"cacheVariables": {
				"CMAKE_CXX_COMPILER": "clang++"
			}
		},
		{
			"name": "release-local",
			"inherits": "release",
			"cacheVariables": {
				"CMAKE_CXX_COMPILER": "clang++"
			}
		}
	]
}
```

Replace `clang++` with your preferred compiler:

- Clang: `clang++`
- GCC: `g++`
- MSVC: `cl`

The local presets inherit the shared configurations and override only the compiler setting.

Add the following entry to `.gitignore` so local compiler preferences are not committed:

```gitignore
CMakeUserPresets.json
```

## Initial Configuration

Run the local presets once to configure each build directory with your selected compiler:

```bash
cmake --preset dev-local
cmake --preset release-local
```

**Important:** Select your compiler before the first configuration of each build directory. CMake caches the compiler selection. To switch compilers, remove the corresponding build directory and configure it again.

## Building

After configuration, use the shared presets:

**Development**

```bash
cmake --build --preset dev
```

**Release**

```bash
cmake --build --preset release
```

The shared build presets reuse the compiler configured by the local presets.
