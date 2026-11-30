<!-- order: 25 -->

# Usage

## Table of Contents

- [Sign in with GitHub](#signin-github)
- [Accounts authentication](./accounts-authentication.md)
- [How do I run CodeEditor in portable mode?](#portable)
- [How do I fix the default file manager?](#file-manager)
- [How do I press and hold a key and have it repeat in CodeEditor?](#press-and-hold)
- [How do I open CodeEditor from the terminal?](#terminal-support)
   - [From the Linux AppImage](#from-linux-appimage)

## <a id="signin-github"></a>Sign in with GitHub

In CodeEditor, `Sign in with GitHub` uses a personal access token.<br />
Follow the documentation https://docs.github.com/en/github/authenticating-to-github/creating-a-personal-access-token to create your token.<br />
Select the scopes dependending on the extension which needs access to GitHub. (GitLens requires the `repo` scope.)

### Linux

If you are getting the error `Writing login information to the keychain failed with error 'The name org.freedesktop.secrets was not provided by any .service files'.`, you need to install the package `gnome-keyring`.

## <a id="portable"></a>How do I run CodeEditor in portable mode?
You can follow the [Portable Mode instructions](https://code.visualstudio.com/docs/editor/portable) from the Visual Studio Code website.
- **Windows** / **Linux** : the instructions can be followed as written.
- **macOS** : portable mode is enabled by the existence of a specially named folder. For Visual Studio Code that folder name is `code-portable-data`. For CodeEditor it is `codeeditor-portable-data`. So to enable portable mode on macOS, follow the instructions outlined in the [link above](https://code.visualstudio.com/docs/editor/portable), but create a folder named `codeeditor-portable-data` instead of `code-portable-data`.

## <a id="file-manager"></a>How do I fix the default file manager (Linux)?

In some cases, CodeEditor becomes the file manager used to open directories (instead of apps like Dolphin or Nautilus).<br />
It's due to that no application was defined as the default file manager and so the system is using the latest capable application.

To set the default app, create the file `~/.config/mimeapps.list` with the content like:
```
[Default Applications]
inode/directory=org.gnome.Nautilus.desktop;
```

You can find your regular file manager with the command:
```
> grep directory /usr/share/applications/mimeinfo.cache
inode/directory=codeeditor.desktop;org.gnome.Nautilus.desktop;
```

## <a id="press-and-hold"></a>How do I press and hold a key and have it repeat in CodeEditor (Mac)?

This is a common question for Visual Studio Code, and the procedure is slightly different here because the `defaults` path is different.

```bash
$ defaults write org.mutantcat.codeeditor ApplePressAndHoldEnabled -bool false
```

## <a id="terminal-support"></a>How do I open CodeEditor from the terminal?

For macOS and Windows:
- Go to the command palette (View | Command Palette...)
- Choose `Shell command: Install 'codeeditor' command in PATH`.

This allows you to open files or directories in CodeEditor directly from your terminal:

```bash
~/in-my-project $ codeeditor . # open this directory
~/in-my-project $ codeeditor file.txt # open this file
```

Feel free to alias this command to something easier to type in your shell profile (e.g. `alias code=codeeditor`).

On Linux, the AppImage does not add anything to your `PATH`; run `codeeditor` from the directory you unpacked it into, or add that directory yourself.

### <a id="from-linux-appimage"></a>From the Linux AppImage

CodeEditor is distributed as an AppImage on Linux. After `chmod +x CodeEditor-<version>-anylinux-<arch>.AppImage` run it directly; the bundled launcher is `./codeeditor`.
