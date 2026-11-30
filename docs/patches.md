# Patches

Documentation for the patches CodeEditor applies on top of VS Code.

---

## fix-policies

**Replace `@vscode/policy-watcher` with `@vscodium/policy-watcher`**

VS Code uses `@vscode/policy-watcher` to enforce Group Policy Objects (GPOs) on
Windows. That package reads from:

```
HKLM\SOFTWARE\Policies\Microsoft\<productName>
```

We use the forked `@vscodium/policy-watcher`, which takes a `vendorName` argument
in addition to the product name. `patches/21-policy-use-custom-lib.patch` changes
the call to:

```ts
createWatcher('Mutantcat-Working-Group', this.productName, ...)
```

The vendor string is `ORG_NAME` (`Mutantcat-Working-Group`), interpolated by
`utils.sh` when the patch is applied, and `this.productName` resolves to
`product.nameLong`, which `prepare_vscode.sh` sets to `CodeEditor`. The resulting
Windows registry key is therefore:

```
HKLM\SOFTWARE\Policies\Mutantcat-Working-Group\CodeEditor\<PolicyName>
```

(or `HKCU\SOFTWARE\Policies\Mutantcat-Working-Group\CodeEditor\<PolicyName>` for
per-user policies)

That differs from VS Code's `Microsoft\VSCode` path, so enterprise admins have to
mirror policies into the CodeEditor-specific key instead of reusing VS Code's.

### References

- [VSCodium/policy-watcher — RegistryPolicy.hh](https://github.com/VSCodium/policy-watcher/blob/main/src/windows/RegistryPolicy.hh)

## fix-engine-version

**Compare `engines.vscode` against the upstream VS Code version**

`patches/00-extension-fix-engine-version.patch`. CodeEditor reports its own
release version (`1.0.YYYYMMDD`, `1.0.YYYYMMDD-insider` for insiders, and
`1.0.YYYYMMDD.0` for a pending update) as `product.json#version`, which no
extension's `engines.vscode` range can satisfy, so every extension would be
rejected as incompatible. The patch adds `product.json#vscodeVersion` (the
upstream VS Code version, stamped by `prepare_vscode.sh`) and makes
`isVersionValid()` in `src/vs/platform/extensions/common/extensionValidator.ts`
swap our own release version for it. Every `engines.vscode` check — gallery
search, install, dependency resolution and the "disabled due to version
incompatibility" warning — funnels through that function. `vscode` API users see
the same value via `patches/10-version-add-release.patch`, which points
`vscode.version` at it too.
