# Minecraft Fabric 1.21.11 Generator

面向 MCreator 2026.3 的 Fabric 1.21.11 模组生成器插件。它把 MCreator 的元素定义、代码模板和工作区脚手架转换成可在 Fabric Loader 0.20.1 上构建的模组工程；插件本身只包含生成器定义与模板，不携带额外的 Java 运行时逻辑。

## 兼容版本

| 组件 | 版本 |
| --- | --- |
| MCreator | 2026.3 全部稳定补丁版本（插件 API 主版本 2026003） |
| Minecraft | 1.21.11 |
| Fabric Loader | 0.20.1 |
| Fabric API | 0.141.7+1.21.11 |
| Fabric Loom | 1.19-SNAPSHOT（`net.fabricmc.fabric-loom-remap`） |
| Gradle | 9.9.3（插件工程与生成的工作区共用） |
| Java（插件工程与生成模组的字节码目标） | 25 |
| 数据包格式 | 94.1 |

## 安装

1. 构建或取得 `generator-fabric-1.21.11.zip`。
2. 关闭 MCreator，把压缩包放入 `~/.mcreator/plugins/`（Windows 为 `%USERPROFILE%\.mcreator\plugins\`），或在 MCreator 的 `Preferences → Manage plugins` 中选择 `Load plugin from file` 载入。
3. 重新启动 MCreator，新建工作区时选择 `Minecraft Fabric 1.21.11 Generator`。
4. 首次生成代码后，在生成的工作区内执行一次 Gradle 同步。

安装包根目录只包含 `plugin.json`、`LICENSE`、`fabric-1.21.11/`、`fabric-1.21.11-base/`（生成器内部导入的基础层）与可选的 `apis/`；文档、工具与缓存不随包分发。包内 `plugin.json` 的版本已在打包时展开为具体版本号。

## 从源码构建

```text
.\gradlew.bat build packagePlugin --no-daemon --console=plain
```

在离线环境下追加 `--offline`，前提是本机 Gradle 缓存或 `caches/gradle-dist` 中已有 Gradle 9.9.3 与所需插件。产物写入 `build/dist/generator-fabric-1.21.11.zip`，`packagePlugin` 会打印其 SHA-256。`gradlew` 默认从官方地址下载 Gradle 9.9.3；不联网的机器可改用工作区 `caches/gradle-dist/gradle-9.9.3/bin/gradle.bat` 直接执行相同任务。

### 构建配置项

均位于仓库根的 `gradle.properties`：

| 键 | 当前值 | 含义 |
| --- | --- | --- |
| `pluginVersion` | 由修订号计数脚本维护（见 `gradle.properties`） | 插件版本；打包时写入 `plugin.json` 的 `info.version` |
| `mcVersion` | `1.21.11` | 目标 Minecraft 版本，同时决定生成器目录名与产物文件名 |
| `mcreatorVersion` | `2026.3.51715` | 目标 MCreator 版本，用于推导插件 API 版本号 |
| `fabricLoaderVersion` | `0.20.1` | 生成模组声明的 Fabric Loader 依赖 |
| `fabricApiVersion` | `0.141.7` | Fabric API 版本；与 `generator.yaml` 的 `buildfileversion` 及生成工程的依赖保持一致 |
| `fabricLoomVersion` | `1.19-SNAPSHOT` | 生成工程使用的 Loom 插件版本 |
| `gradleVersion` | `9.9.3` | 四处 Gradle Wrapper 固定使用的发行版版本 |
| `mcreator_path` | `unassigned` | MCreator 安装目录；只有运行依赖 MCreator 本体的任务才需要设置，常规构建保持 `unassigned` |

生成的工作区另有 `gradle.properties`（JVM 内存、`actualmodid` 等）与 `generator.yaml` 中的版本、工作区属性，由插件在生成代码时写入。

## 网络相关配置

- 插件工程构建：Gradle 发行版来自 `services.gradle.org` 官方地址（`validateDistributionUrl=true`，不含 `file:///` 本地地址）；依赖解析没有内置镜像或代理开关，由本机 Gradle 配置与网络环境决定。校验脚本 `dsh_docs/tools/validate.ps1` 固定使用 `caches/gradle-user-home` 作为 Gradle 用户目录，并把临时构建目录放在 `caches/temp`。
- 生成的工作区：Gradle 同步会访问 Fabric Maven（`maven.fabricmc.net`）、Mojang 的库与版本清单服务；当工程启用了需要配置系统的元素时，还会从 Modrinth Maven（`api.modrinth.com/maven`）解析 `forge-config-api-port` 与 `night-config` 依赖。插件不会改写这些仓库地址，也不内置镜像回退。
- 插件与生成器本身不发送遥测、不主动上传工程内容；以上网络访问只发生在依赖与工具链下载阶段。

### 维护者校验

仓库所在工作区的 `dsh_docs/tools/` 提供三项校验（不属于发布包）：

```text
pwsh -File ..\dsh_docs\tools\validate.ps1 -McRoot "B:\...\0.APPS\MCreator20263"
pwsh -File ..\dsh_docs\tools\check-archive.ps1 -Archive "build\dist\generator-fabric-1.21.11.zip"
```

`validate.ps1` 依次执行 `checkPluginResources`、编译并运行 `PluginValidator`（YAML/FreeMarker 模板引用与已移除 API 检查）。`check-archive.ps1` 检查发布 ZIP 的结构、版本展开、许可证文本与运行时白名单。版本与修订号由 `count-revision.ps1` 统计提交并推进，规则见工作区 `AGENTS.md` 与 `standards-changelog.md`。

## 源码仓库与文档

- 源码仓库：<https://github.com/litQA/Fabric-1.21.11-Generator>（工作副本 `plugin-branch-2026.3`）。
- 本文档随源码树放在 `docs/README.md`，不随插件压缩包分发。
- 变更记录见仓库根 `CHANGELOG.md`。

## 许可证

This project is licensed under the custom LicenseRef-3AML-1.0 license, which is not an OSI-approved open source license. Anthropic PBC, its related companies and organizations, and Anthropic's large language models are strictly prohibited from using this work or any derivative work in any way.

许可证全文见仓库根 [LICENSE](../LICENSE)（3AML 1.0 Universal License 英文原文）。

生成器定义参考了 [Fabric-Generator-MCreator](https://github.com/Goldorion/Fabric-Generator-MCreator) 项目与 MCreator 2026.3 的 NeoForge 生成器；对 goldorion、MCreator 项目及上游贡献者的致谢记录在 `plugin.json` 的 `info.credits` 字段中。
