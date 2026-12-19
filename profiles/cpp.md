# Profile: C++

| Area | Standard |
|---|---|
| Standard | C++20 minimum (`CMAKE_CXX_STANDARD 20`, extensions off) |
| Build | **CMake** (minimum version pinned) + **Ninja**; `CMakePresets.json` committed with `dev`, `ci`, `release` presets per platform |
| Compilers | MSVC (current VS toolset, pinned in presets) on Windows; GCC or Clang on Linux; versions recorded in `docs/development.md` |
| Packages | **vcpkg manifest mode**: `vcpkg.json` with `builtin-baseline` (exact registry commit) and `overrides` only when justified; `vcpkg-configuration.json` if custom registries |
| Reproducibility | baseline commit + toolchain versions; binary caching in CI (filesystem/NuGet/GitHub Packages) |
| Warnings | `/W4 /permissive-` (MSVC), `-Wall -Wextra -Wpedantic` (GCC/Clang); warnings as errors in CI |
| Format | clang-format (`.clang-format` committed; version pinned) |
| Static analysis | clang-tidy (`.clang-tidy` committed), run in CI on changed sources at least |
| Tests | GoogleTest via vcpkg, registered with CTest; `ctest --preset ci` |
| Sanitizers | ASan/UBSan job on Linux for test runs |
| Coverage | gcovr or llvm-cov (line + branch), no absolute threshold; must not drop vs `main` |
| Docs | Doxygen comments on public API (`///` or `/** */`); Doxygen site as CI artifact when there is a public library |
| Version source | `project(... VERSION X.Y.Z)` in `CMakeLists.txt`; generated header for code |
| Layout | `src/`, `include/<project>/`, `tests/`, `cmake/` |
| Dependabot | ecosystem `vcpkg` (updates `builtin-baseline`) + `github-actions` |
| Exception | Conan 2 allowed only for cross-compilation/embedded targets or distribution of binary libraries; recorded as an exception |

## Canonical commands

```bash
cmake --preset dev
cmake --build --preset dev
ctest --preset dev
```
