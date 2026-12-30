# Changelog

## 2026.3-1.0.16.1989-beta

### Changes

- File-level licensing is now explicit. Files without a GPL notice are under LicenseRef-3AML-1.0 by default; the 16 source templates modified after the initial import, including changes merged from community contributions, are under LicenseRef-3AML-1.0 and carry no GPL notice. Unmodified upstream templates that retain an explicit GNU GPLv3 notice in their header stay under GPL-3.0-or-later as that notice states.

### Fixes

Fixed 7 bug(s).

- Projects using an item extension with a composting chance failed to compile.
- The generated code for the entity-is-tagged-in procedure did not compile.
- Generated simple disk features wrote the block state provider in a format the game rejected when loading the data pack.
- Item tooltips were not shown on custom GUI screens.
- Projects with boss entities failed to compile.
- World generation for features, blocks and plants with generation conditions was registered incorrectly, so the affected content could be missing from generated worlds.
- Projects that included the enchanting table mixin could fail during code generation when MCreator's decompiled game sources were not available.

## 2026.3-1.0.15.1965-beta

### Changes

- Generated projects use Fabric API 0.141.7+1.21.11.
- The plugin project and generated projects build with Gradle 9.9.3.
- The plugin is distributed under the custom 3AML 1.0 licence; the full licence text ships beside the plugin metadata.

## 2026.3-1.0.14.38-beta

### Fixes

Fixed 1 bug(s).

- MCreator plugins were loaded only on the exact 2026.3 build IDs listed in the manifest, so other official 2026.3 patch releases, including the current installation, could ignore the generator. Compatibility now declares the 2026.3 major API version, covering every official 2026.3 patch release.

## 2026.3-1.0.13.30-beta

### Changes

- MCreator 2026.3 release builds and later patch releases are supported.
- Generated projects use Java 25, Fabric Loom 1.19 and Gradle 9.9.2.
- The plugin project and generated workspaces download Gradle 9.9.2 from the official public distribution URL.

## 2026.3-1.0.12.3-beta

### Fixes

Fixed 5 bug(s).

- Dimension portals generated incomplete `PortalShape` code; they now emit a complete 1.21.11 implementation and record the generated point of interest when the portal is created.
- Teleporter and villager-profession code used outdated helpers. They now use `PointOfInterestHelper`, and villager professions use the 1.21.11 six-argument `VillagerProfession` constructor without trade-set entries.
- Sign blocks of custom wood types were not registered through Fabric's supported-block mechanism; they now register with `addSupportedBlock`.
- Tree features and configured trees used a schema from a later Minecraft version. They now use the 1.21.11 `force_dirt` and `dirt_provider` schema.
- Generated wood-type and teleporter classes placed imports inside or after the compressed class body, producing invalid Java. Imports are now emitted before the class body.

## 2026.3-1.0.11

### Fixes

Fixed 1 bug(s).

- The workspace archive name differed from the generated mod ID, which prevented MCreator from locating the built jar during export. The archive is now named after the mod ID, while the mixin refmap keeps `<modid>.refmap.json` so exported jars load correctly in production.

## 2026.3-1.0.10

### Fixes

Fixed 2 bug(s).

- Mixin refmaps used the literal file name `modid.refmap.json` instead of `<modid>.refmap.json`, so exported jars failed to apply mixins outside the development environment.
- The workspace archive name used a literal value instead of the generated mod ID.

## 2026.3-1.0.8

### New Content

- Transparent blocks, plants and fluids are registered through Fabric's `BlockRenderLayerMap`.
- Block entities are initialised only when the mod contains elements of the required base type.

### Fixes

Fixed 4 bug(s).

- Block entities with inventories were not initialised, leaving their block-entity type null at runtime.
- Saved-data identifiers contained a colon, producing invalid file names.
- Armour item definitions referenced an undefined `suffix` variable, leaving inventory models unresolved.
- Crops, cross-shaped blocks and custom-model blocks rendered with the default render layer instead of their intended layer.

## 2026.3-1.0.7

### Fixes

Fixed 4 bug(s).

- The slider widget used an invalid override for its visibility, which broke compilation of generated GUIs.
- Player lookup code called an outdated location API; it now uses `PlayerLookup.world`.
- Shield sound events referenced invalid registry holders.
- Patch feature spread used an obsolete type; it now uses the Minecraft 1.21.11 uniform int provider.

## 2026.3-1.0.6

### New Content

- Configurations can use Forge Config API Port and Night Config dependencies.
- Mods that use configuration elements declare the `forgeconfigapiport` dependency in `fabric.mod.json`.

### Changes

- The remaining Fabric API usages were migrated to names available in Fabric API 0.141.6.
- Saved data identifiers are strings.
- Button render hooks use `renderContents` where required.
- Banner and shield components use direct `component(...)` values.
- Command-item and smelting helpers use the Minecraft 1.21.11 APIs.
- The repair-recipe mixin targets `assemble(CraftingInput, HolderLookup.Provider)`.

## 2026.3-1.0.5

### New Content

- Fourteen element definitions declare `base_types`, allowing generators to detect which base classes a mod uses.
- Fabric procedure blocks for block inventories and entity NBT are available.
- The `player_useitem_finish` trigger ships with its own event and mixin.

### Changes

- Type predicates use the MCreator 2026.3 forms.
- Light hooks use `getLightBlock` and `getLightColor`.
- Item and projectile renderers pass a `RenderType` to `submitModel`.

### Fixes

Fixed 4 bug(s).

- Generated code referenced missing initialisation classes such as `Blocks`, `Items`, `BlockEntities` and `Entities`.
- Block and particle light overrides failed to compile against the updated Minecraft method signatures.
- Generated code referenced Fabric API names that were removed in Fabric API 0.141.6.
- Missing procedure templates produced empty expressions in generated code.

## 2026.3-1.0.4

### Fixes

Fixed 4 bug(s).

- Generated GUI code did not compile against the Minecraft 1.21.11 `GuiGraphics` API.
- Container menus used the obsolete click handling type instead of `ClickType`.
- Item and tool crafting remainders were generated incorrectly.
- Blocks lacked post-processing; generated block code now overrides `hasPostProcess`.

## 2026.3-1.0.3

### Fixes

Fixed 2 bug(s).

- Copying the workspace base failed because FreeMarker tried to evaluate an expression in the access-widener guard.
- The access-widener namespace migration broke template rendering; the guard is now FreeMarker-safe.

## 2026.3-1.0.2

### Fixes

Fixed 2 bug(s).

- Reusing an existing workspace base kept a stale class-tweaker header, which broke Loom's namespace check.
- Migrating an existing workspace base did not convert `official` headers; it now rewrites them to `named`.

## 2026.3-1.0.1

### Fixes

Fixed 2 bug(s).

- New worlds failed to load because the access widener declared the wrong namespace; it now uses `classTweaker v1 named`.
- Data-pack format and Fabric Loader/Fabric API version pins were outdated for Minecraft 1.21.11.

## 2026.3-1.0.0

### New Content

- Initial Fabric 1.21.11 generator for MCreator 2026.3.
- Built-in data pack and NeoForge base layers that generated projects import.
- Workspace base using Fabric Loom 1.14, Fabric Loader 0.20.1 and Fabric API 0.141.6.
