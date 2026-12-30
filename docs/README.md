# Minecraft Fabric 1.21.11 Generator

A Fabric 1.21.11 mod generator plugin for MCreator 2026.3. It turns MCreator element definitions, code templates and workspace scaffolding into mod projects that build against Fabric Loader 0.20.1. The plugin itself contains only generator definitions and templates and ships no additional Java runtime logic.

## Compatible versions

| Component | Version |
| --- | --- |
| MCreator | All stable patch releases of 2026.3 (plugin API major version 2026003) |
| Minecraft | 1.21.11 |
| Fabric Loader | 0.20.1 |
| Fabric API | 0.141.7+1.21.11 |
| Fabric Loom | 1.19-SNAPSHOT (`net.fabricmc.fabric-loom-remap`) |
| Gradle | 9.9.3 (shared by the plugin project and generated workspaces) |
| Java (plugin project and bytecode target of generated mods) | 25 |
| Data pack format | 94.1 |

## Installation

1. Build or obtain `generator-fabric-1.21.11.zip`.
2. Close MCreator and place the archive in `~/.mcreator/plugins/` (on Windows: `%USERPROFILE%\.mcreator\plugins\`), or load it through `Preferences → Manage plugins` and `Load plugin from file` in MCreator.
3. Restart MCreator and choose `Minecraft Fabric 1.21.11 Generator` when creating a new workspace.
4. After the first code generation, run a Gradle sync once in the generated workspace.

The archive root contains only `plugin.json`, `LICENSE`, `fabric-1.21.11/`, `fabric-1.21.11-base/` (the base layer imported internally by the generator) and optionally `apis/`; documentation, tools and caches are not distributed with the package. The version in the packaged `plugin.json` is expanded to the concrete version number at packaging time.

## Building from source

```text
.\gradlew.bat build packagePlugin --no-daemon --console=plain
```

Append `--offline` in an offline environment, provided Gradle 9.9.3 and the required plugins are already present in the local Gradle cache or `caches/gradle-dist`. Output is written to `build/dist/generator-fabric-1.21.11.zip`, and `packagePlugin` prints its SHA-256. `gradlew` downloads Gradle 9.9.3 from the official distribution address by default; machines without network access can run the same tasks directly with `caches/gradle-dist/gradle-9.9.3/bin/gradle.bat`.

### Build configuration properties

All of them live in `gradle.properties` at the repository root:

| Key | Current value | Meaning |
| --- | --- | --- |
| `pluginVersion` | Maintained by the revision counting tooling (see `gradle.properties`) | Plugin version; written to `info.version` of `plugin.json` at packaging time |
| `mcVersion` | `1.21.11` | Target Minecraft version; also determines the generator directory name and the output file name |
| `mcreatorVersion` | `2026.3.51715` | Target MCreator version, used to derive the plugin API version |
| `fabricLoaderVersion` | `0.20.1` | Fabric Loader dependency declared by generated mods |
| `fabricApiVersion` | `0.141.7` | Fabric API version; kept consistent with `buildfileversion` in `generator.yaml` and the generated project dependency |
| `fabricLoomVersion` | `1.19-SNAPSHOT` | Loom plugin version used by generated projects |
| `gradleVersion` | `9.9.3` | Distribution version pinned by all four Gradle wrappers |
| `mcreator_path` | `unassigned` | MCreator installation directory; only tasks that run against MCreator itself need it, regular builds keep `unassigned` |

Generated workspaces have their own `gradle.properties` (JVM memory, `actualmodid`, etc.) and version and workspace properties in `generator.yaml`, written by the plugin during code generation.

## Network-related configuration

- Building the plugin project: the Gradle distribution comes from the official `services.gradle.org` address (`validateDistributionUrl=true`, with no `file:///` local address); dependency resolution has no built-in mirror or proxy switch and follows the local Gradle configuration and network environment.
- Generated workspaces: Gradle sync contacts Fabric Maven (`maven.fabricmc.net`), Mojang's libraries and version manifest services; when the project enables elements that need a configuration system, it also resolves `forge-config-api-port` and `night-config` from Modrinth Maven (`api.modrinth.com/maven`). The plugin does not rewrite these repository addresses and has no built-in mirror fallback.
- Neither the plugin nor the generator sends telemetry or uploads project contents; the network access above happens only while downloading dependencies and toolchains.

## Source repository and documentation

- Source repository: <https://github.com/3AM-MC/Fabric-1.21.11-Generator> (working copy `plugin-branch-2026.3`).
- This document lives in the source tree at `docs/README.md` and is not distributed in the plugin archive.
- See `CHANGELOG.md` at the repository root for changes.

## License

This project is licensed under the custom LicenseRef-3AML-1.0 license, which is not an OSI-approved open source license. Anthropic PBC, its related companies and organizations, and Anthropic's large language models are strictly prohibited from using this work or any derivative work in any way.

The full license text is in [LICENSE](../LICENSE) at the repository root (the English text of the 3AML 1.0 Universal License).

### File-level licensing

LicenseRef-3AML-1.0 is the default license of this repository: every file that does not carry an explicit GNU General Public License notice is provided under LicenseRef-3AML-1.0. Files that retain an explicit GNU General Public License version 3 (or any later version) notice in their header remain under GPL-3.0-or-later as that notice states; these are unmodified upstream generator definitions. Files that have been modified for this project are under LicenseRef-3AML-1.0 and carry no GPL notice. The 3AML text in [LICENSE](../LICENSE) does not replace or alter the headers of files that still carry the GPL notice.

Generator definitions were informed by the [Fabric-Generator-MCreator](https://github.com/Goldorion/Fabric-Generator-MCreator) project and the MCreator 2026.3 NeoForge generator; credit to goldorion, the MCreator project and upstream contributors is recorded in the `info.credits` field of `plugin.json`.
