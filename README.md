<div align=center>
<img src="./icon.png" style="width:100px;" width="100"/>
<h2>CodeEditor</h2>
<p>蜥蜴编辑器</p>
</div>

[English](README.en.md)

### 一、项目简介
- CodeEditor（中文名：蜥蜴编辑器）是一款自由许可的代码编辑器发行版：内置简体中文界面，默认关闭遥测与追踪，扩展市场指向 [open-vsx.org](https://open-vsx.org)，三大平台全部主流架构下载后即可使用。
- 包名统一为 `org.mutantcat.*`，图标为 [`icon.png`](./icon.png)。
- 当前版本 `1.0.20261130`，记录在 [`version.json`](version.json) 中，修改该文件即可升级版本号。
- 版本号形如 `主版本.次版本.年月日`。CI 迭代时不会追加 `-1`、`-2` 这样的后缀：如果当天版本已被占用，就把日期往后推一天，例如 `1.0.20260929` 之后是 `1.0.20261130`。
- **发行方** 由异猫工作群（mutantcat.org）发行，GitHub: https://github.com/Mutantcat-Working-Group

### 二、功能特性
- Windows 提供 NSIS 安装包，按系统安装，安装过程需要管理员权限
- macOS 提供 ad-hoc 签名的 DMG，同时支持 Intel 与 Apple Silicon
- Linux 提供 AppImage，无需安装即可运行
- 发布 Release 或推送版本 tag 时，由 GitHub Actions 自动构建并上传安装包

### 三、界面语言
- 界面默认使用简体中文，语言包随安装包一起分发，不需要额外安装
- 语言包位于安装目录的 `resources/app/out/languagepacks/`，源码仓库中对应 [`languagepacks/`](languagepacks/) 目录
- 设置项 `workbench.language` 控制界面语言，在设置界面搜索“语言”即可找到，可选 `auto`、`zh-cn`、`en`
- `auto` 是内置默认语言：无论系统语言是什么，安装后首次打开即为简体中文；改成其他取值会弹出重启确认，取消则回退到当前生效的语言
- 想临时换一种语言，启动时加 `--locale=en`，参数优先级高于设置项
- 命令面板（`Ctrl+Shift+P`）里也有「配置显示语言」

```
CodeEditor.exe --locale=en                                     # Windows 临时切换
open -a CodeEditor --args --locale=en                          # macOS 临时切换
./CodeEditor-1.0.20261130-anylinux-x86_64.AppImage --locale=en # Linux 临时切换
```

### 四、下载与安装
1. 打开 [Releases](https://github.com/Mutantcat-Working-Group/CodeEditor/releases/latest) 页面
2. 按下表选择自己平台和架构对应的文件
3. 下载后直接运行，无需额外依赖

```
Windows
   下载 CodeEditorSetup-x64-1.0.20261130.exe 或 CodeEditorSetup-arm64-1.0.20261130.exe，双击运行。
   安装器为简体中文与 English 双语界面，默认安装到 C:\Program Files\CodeEditor，面向本机所有用户，
   安装过程需要管理员权限，可以在系统设置的应用列表里正常卸载。

macOS
   下载 CodeEditor.x64.1.0.20261130.dmg（Intel）或 CodeEditor.arm64.1.0.20261130.dmg（Apple Silicon）。
   打开后把「CodeEditor」拖到 Applications，两个 DMG 都带有 ad-hoc 签名。

Linux
   下载 CodeEditor-1.0.20261130-anylinux-x86_64.AppImage 或 CodeEditor-1.0.20261130-anylinux-aarch64.AppImage。
   chmod +x CodeEditor-1.0.20261130-anylinux-x86_64.AppImage
   ./CodeEditor-1.0.20261130-anylinux-x86_64.AppImage
```

### 五、安装包一览

| 平台 | 架构 | 文件 | 格式 |
| --- | --- | --- | --- |
| Windows | x64 | `CodeEditorSetup-x64-1.0.20261130.exe` | NSIS 安装包 |
| Windows | arm64 | `CodeEditorSetup-arm64-1.0.20261130.exe` | NSIS 安装包 |
| macOS | x64（Intel） | `CodeEditor.x64.1.0.20261130.dmg` | ad-hoc 签名 DMG |
| macOS | arm64（Apple Silicon） | `CodeEditor.arm64.1.0.20261130.dmg` | ad-hoc 签名 DMG |
| Linux | x86_64 | `CodeEditor-1.0.20261130-anylinux-x86_64.AppImage` | AppImage |
| Linux | aarch64 | `CodeEditor-1.0.20261130-anylinux-aarch64.AppImage` | AppImage |

每个文件都会同时上传 `.sha1` 与 `.sha256` 校验和，可用于核对下载内容。

### 六、macOS 首次启动
1. 由于 DMG 使用 ad-hoc 签名而非 Apple 开发者证书，首次打开时 Gatekeeper 可能提示无法验证开发者
2. 右键点击「CodeEditor」选择“打开”即可
3. 也可以在终端执行下面这行命令移除隔离属性

```
xattr -dr com.apple.quarantine "/Applications/CodeEditor.app"
```

### 七、从源码构建与发布
1. 构建脚本会克隆 Microsoft 的 vscode 仓库并执行官方构建流程，因此需要 Node.js、Python、Git、jq 与 Rust（`rustup`），各平台还要有编译原生模块的工具链
2. 最省事的方式是直接用开发脚本，它会把环境变量、版本号与目标架构都准备好

```
git clone https://github.com/Mutantcat-Working-Group/CodeEditor.git
cd CodeEditor

./dev/build.sh -p    # 构建并打包当前平台的产物
```

3. 如果想自己分步执行，必须先导出脚本依赖的环境变量，否则 `build.sh` 里的 `SHOULD_BUILD` 不是 `yes` 时会直接跳过构建

```bash
export APP_NAME="CodeEditor"
export ASSETS_REPOSITORY="Mutantcat-Working-Group/CodeEditor"
export BINARY_NAME="codeeditor"
export ORG_NAME="Mutantcat-Working-Group"
export GH_REPO_PATH="Mutantcat-Working-Group/CodeEditor"
export VSCODE_QUALITY="stable"   # 内测版用 insider
export SHOULD_BUILD="yes"
export SHOULD_BUILD_REH="no"
export SHOULD_BUILD_REH_WEB="no"
export CI_BUILD="no"

case "${OSTYPE}" in
  darwin*)           export OS_NAME="osx" ;;
  msys* | cygwin*)   export OS_NAME="windows" ;;
  *)                 export OS_NAME="linux" ;;
esac

case "$( uname -m )" in
  arm64 | aarch64)   export VSCODE_ARCH="arm64" ;;
  *)                 export VSCODE_ARCH="x64" ;;
esac

. get_repo.sh       # 克隆对应版本的 vscode，写出 MS_TAG / MS_COMMIT / RELEASE_VERSION
. version.sh        # 生成 BUILD_SOURCEVERSION
. build.sh          # 构建编辑器
. prepare_assets.sh # 打包当前平台的产物，产物在 assets/ 下
```

4. 版本号来自 [`version.json`](version.json)，`get_repo.sh` 会把它当作 `RELEASE_VERSION`，并在 `prepare_vscode.sh` 里写进 `product.json` 的 `vscodeVersion`（真实上游版本）与 `package.json` 的 `version`（我们的 `1.0.YYYYMMDD`），两者不要混用

更详细的说明见 [docs/howto-build.md](docs/howto-build.md)。

发布由 GitHub Actions 完成：

1. 工作流定义见 [`.github/workflows/release-packages.yml`](.github/workflows/release-packages.yml)
2. 触发方式有三种：发布 Release、推送 `v*` 或 `[0-9]*` 开头的 tag、在 Actions 页面手动触发
3. 触发后并行构建 Linux、Windows 与 macOS 三个平台的安装包，并上传到对应的 Release 中

### 八、许可证
- 本项目构建脚本基于 [MIT](LICENSE) 许可发布，构建产物同样以 MIT 许可分发。

---

## 致谢

本项目是 [VSCodium/vscodium](https://github.com/VSCodium/vscodium) 的 Fork，感谢原仓库及其作者的优秀开源工作，本仓库在其基础上继续维护与改进。
