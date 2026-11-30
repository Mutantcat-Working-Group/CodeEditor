<!-- order: 16 -->

# Extension: GitHub Copilot

Unlike Visual Studio Code, Copilot features are disabled in CodeEditor and nothing is preconfigured for them.

## Update your settings

In your settings, sets:
```
"chat.disableAIFeatures": false,
```

## Configure product.json

You need to create a custom `product.json` at the following location (replace `CodeEditor` by `CodeEditor - Insiders` if you use that):
- Windows: `%APPDATA%\CodeEditor` or `%USERPROFILE%\AppData\Roaming\CodeEditor`
- macOS: `~/Library/Application Support/CodeEditor`
- Linux: `$XDG_CONFIG_HOME/CodeEditor` or `~/.config/CodeEditor`

Then you will need to follow the guide [Running with Code OSS](https://github.com/microsoft/vscode-copilot-chat/blob/main/CONTRIBUTING.md#running-with-code-oss) with the `product.json` file created previously.
You will need to add the properties: `trustedExtensionAuthAccess` and `defaultChatAgent`.
