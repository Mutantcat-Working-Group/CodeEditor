<!-- order: 25 -->

# Troubleshooting

## Table of Contents

- [Linux](#linux)
   - [Fonts showing up as rectangles](#linux-fonts-rectangle)
   - [Text and/or the entire interface not appearing](#linux-rendering-glitches)
   - [Global menu workaround for KDE](#linux-kde-global-menu)
   - [Remote SSH doesn't work](#linux-remote-ssh)
   - [The window doesn't show up](#linux-no-window)
- [Windows](#windows)
   - [Group Policy Objects (GPOs) are ignored](#windows-gpo)
   - [Adding an "Open with CodeEditor" context menu entry](#windows-context-menu)
   - [Windows Defender flags the installer as malware](#windows-defender)

## <a id="linux"></a>Linux

### <a id="linux-fonts-rectangle"></a>_Fonts showing up as rectangles_

The following command should help:

```bash
rm -rf ~/.cache/fontconfig
fc-cache -r
```

### <a id="linux-rendering-glitches"></a>_Text and/or the entire interface not appearing_

You have likely encountered [a bug in Chromium and Electron](microsoft/vscode#190437) when compiling Mesa shaders, which has affected all Visual Studio Code based editors on Linux since 1.82. The current workaround (see microsoft/vscode#190437) is to delete the GPU cache as follows:

```bash
rm -rf ~/.config/CodeEditor/GPUCache
```

### <a id="linux-kde-global-menu"></a>_Global menu workaround for KDE_

Install these packages on Fedora:

- libdbusmenu-devel
- dbus-glib-devel
- libdbusmenu

On Ubuntu this package is called `libdbusmenu-glib4`.

### <a id="linux-remote-ssh"></a>_Remote SSH doesn't work_

Use the compatible extension [Open Remote - SSH](https://open-vsx.org/extension/jeanp413/open-remote-ssh).

On the server, in the `sshd` config, `AllowTcpForwarding` need to be set to `yes`.

It might requires additional dependencies due to the OS/distro (alpine).

### <a id="linux-no-window"></a>_The window doesn't show up_

If you are under Wayland:

- try running the AppImage with `--verbose`
- if you see an error like `:ERROR:ui/gl/egl_util.cc:92] EGL Driver message (Error) eglCreateContext: Requested version is not supported`
- try adding `--ozone-platform=x11`

## <a id="windows"></a>Windows

### <a id="windows-gpo"></a>_Group Policy Objects (GPOs) are ignored_

CodeEditor uses its own policy-watcher library (`@vscodium/policy-watcher`) which reads GPO values from a **different registry path** than VS Code.

**CodeEditor reads policies from:**

```
HKLM\SOFTWARE\Policies\Mutantcat-Working-Group\CodeEditor
```

**VS Code reads policies from:**

```
HKLM\SOFTWARE\Policies\Microsoft\VSCode
```

If you are deploying CodeEditor in an enterprise environment via Group Policy:

1. Copy the `.admx` template file to `C:\Windows\PolicyDefinitions\`
2. Copy the `.adml` language file to `C:\Windows\PolicyDefinitions\en-US\`
3. Open `gpedit.msc` and configure policies under the CodeEditor group
4. Verify the resulting registry key exists at `HKLM\SOFTWARE\Policies\Mutantcat-Working-Group\CodeEditor` (not `Microsoft\VSCode`)

If you set policies manually via Registry Editor, make sure you create the key at the correct path:

```
HKLM\SOFTWARE\Policies\Mutantcat-Working-Group\CodeEditor\<PolicyName>  (REG_SZ or REG_DWORD)
```

For example, to set `Update: Mode` to `none`:

```
Registry key: HKLM\SOFTWARE\Policies\Mutantcat-Working-Group\CodeEditor
Value name:   update.mode
Value type:   REG_SZ
Value data:   none
```

Per-user policies are also supported under `HKCU\SOFTWARE\Policies\Mutantcat-Working-Group\CodeEditor` (machine policies take precedence).

### <a id="windows-context-menu"></a>_Adding an "Open with CodeEditor" context menu entry_

The NSIS installer does not register shell context menu entries. If you want an "Open with CodeEditor" entry, add it yourself:

1. Open the Registry Editor and create the keys below.
2. **Windows 11 note**: Windows 11 hides most context menu entries behind **Shift + Right-click** ("Show more options"), so look there before assuming it is missing.

   ```
   Key:   HKEY_CLASSES_ROOT\*\shell\Open with CodeEditor
   Value: (Default) = "Open with CodeEditor"

   Key:   HKEY_CLASSES_ROOT\*\shell\Open with CodeEditor\command
   Value: (Default) = "C:\Program Files\CodeEditor\CodeEditor.exe" "%1"
   ```

   Adjust the install path if you changed the default `C:\Program Files\CodeEditor`.

### <a id="windows-defender"></a>_Windows Defender flags the installer as malware_

Windows Defender occasionally flags installers built from this repository. Our Windows artifacts are signed with a self-signed certificate, which SmartScreen does not trust, so unsigned-build detections are expected false positives.

- Download CodeEditor **only from the official [GitHub Releases page](https://github.com/Mutantcat-Working-Group/CodeEditor/releases)**.
- Verify the SHA256 checksum of the downloaded file against the matching `.sha256` file published alongside each release.
- If Defender blocks the installer, add an exclusion for the downloaded file, run the install, then remove the exclusion.
- You can also report the false positive directly to Microsoft via the [Windows Defender Security Intelligence submission portal](https://www.microsoft.com/en-us/wdsi/filesubmission).
