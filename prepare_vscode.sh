#!/usr/bin/env bash
# shellcheck disable=SC1091,2154
#
# CodeEditor — 由异猫工作群（mutantcat.org）发行
# GitHub: https://github.com/Mutantcat-Working-Group

set -e

if [[ "${VSCODE_QUALITY}" == "insider" ]]; then
  cp -rp src/insider/* vscode/
else
  cp -rp src/stable/* vscode/
fi

cp -f LICENSE vscode/LICENSE.txt

cd vscode || { echo "'vscode' dir not found"; exit 1; }

{ set +x; } 2>/dev/null

# {{{ product.json
cp product.json{,.bak}

setpath() {
  local jsonTmp
  { set +x; } 2>/dev/null
  jsonTmp=$( jq --arg 'value' "${3}" "setpath(path(.${2}); \$value)" "${1}.json" )
  echo "${jsonTmp}" > "${1}.json"
  set -x
}

setpath_json() {
  local jsonTmp
  { set +x; } 2>/dev/null
  jsonTmp=$( jq --argjson 'value' "${3}" "setpath(path(.${2}); \$value)" "${1}.json" )
  echo "${jsonTmp}" > "${1}.json"
  set -x
}

setpath "product" "checksumFailMoreInfoUrl" "https://go.microsoft.com/fwlink/?LinkId=828886"
setpath "product" "documentationUrl" "https://go.microsoft.com/fwlink/?LinkID=533484#vscode"
setpath_json "product" "extensionsGallery" '{"serviceUrl": "https://open-vsx.org/vscode/gallery", "itemUrl": "https://open-vsx.org/vscode/item", "latestUrlTemplate": "https://open-vsx.org/vscode/gallery/{publisher}/{name}/latest", "controlUrl": "https://raw.githubusercontent.com/EclipseFdn/publish-extensions/refs/heads/master/extension-control/extensions.json"}'

setpath "product" "introductoryVideosUrl" "https://go.microsoft.com/fwlink/?linkid=832146"
setpath "product" "keyboardShortcutsUrlLinux" "https://go.microsoft.com/fwlink/?linkid=832144"
setpath "product" "keyboardShortcutsUrlMac" "https://go.microsoft.com/fwlink/?linkid=832143"
setpath "product" "keyboardShortcutsUrlWin" "https://go.microsoft.com/fwlink/?linkid=832145"
setpath "product" "licenseUrl" "https://github.com/Mutantcat-Working-Group/CodeEditor/blob/master/LICENSE"
setpath_json "product" "linkProtectionTrustedDomains" '["https://open-vsx.org"]'
setpath "product" "releaseNotesUrl" "https://go.microsoft.com/fwlink/?LinkID=533483#vscode"
setpath "product" "reportIssueUrl" "https://github.com/Mutantcat-Working-Group/CodeEditor/issues/new"
setpath "product" "requestFeatureUrl" "https://go.microsoft.com/fwlink/?LinkID=533482"
setpath "product" "tipsAndTricksUrl" "https://go.microsoft.com/fwlink/?linkid=852118"
setpath "product" "twitterUrl" "https://go.microsoft.com/fwlink/?LinkID=533687"

if [[ "${DISABLE_UPDATE}" != "yes" ]]; then
  # The update feed is a `versions` repository that `update_version.sh` fills in.
  # It must never point at another distribution: the app would offer that
  # distribution's installers as our updates.
  VERSIONS_REPOSITORY="${VERSIONS_REPOSITORY:-Mutantcat-Working-Group/versions}"
  setpath "product" "updateUrl" "https://raw.githubusercontent.com/${VERSIONS_REPOSITORY}/refs/heads/master"

  # `ASSETS_REPOSITORY` already points at the insiders repository for insider
  # builds, so the same expression covers both qualities.
  setpath "product" "downloadUrl" "https://github.com/${ASSETS_REPOSITORY:-Mutantcat-Working-Group/CodeEditor}/releases"

  # if [[ "${OS_NAME}" == "windows" ]]; then
  #   setpath_json "product" "win32VersionedUpdate" "true"
  # fi
fi

if [[ "${VSCODE_QUALITY}" == "insider" ]]; then
  setpath "product" "nameShort" "CodeEditor - Insiders"
  setpath "product" "nameLong" "CodeEditor - Insiders"
  setpath "product" "applicationName" "codeeditor-insiders"
  setpath "product" "dataFolderName" ".codeeditor-insiders"
  setpath "product" "linuxIconName" "codeeditor-insiders"
  setpath "product" "quality" "insider"
  setpath "product" "urlProtocol" "codeeditor-insiders"
  setpath "product" "serverApplicationName" "codeeditor-server-insiders"
  setpath "product" "serverDataFolderName" ".codeeditor-server-insiders"
  setpath "product" "darwinBundleIdentifier" "org.mutantcat.codeeditor.insiders"
  setpath "product" "win32AppUserModelId" "org.mutantcat.codeeditor.insiders"
  setpath "product" "win32DirName" "CodeEditor Insiders"
  setpath "product" "win32MutexName" "codeeditorinsiders"
  setpath "product" "win32NameVersion" "CodeEditor Insiders"
  setpath "product" "win32RegValueName" "org.mutantcat.codeeditor.insiders"
  setpath "product" "win32ShellNameShort" "CodeEditor Insiders"
  setpath "product" "win32AppId" "{{EF35BB36-FA7E-4BB9-B7DA-D1E09F2DA9C9}"
  setpath "product" "win32x64AppId" "{{B2E0DDB2-120E-4D34-9F7E-8C688FF839A2}"
  setpath "product" "win32arm64AppId" "{{44721278-64C6-4513-BC45-D48E07830599}"
  setpath "product" "win32UserAppId" "{{ED2E5618-3E7E-4888-BF3C-A6CCC84F586F}"
  setpath "product" "win32x64UserAppId" "{{20F79D0D-A9AC-4220-9A81-CE675FFB6B41}"
  setpath "product" "win32arm64UserAppId" "{{2E362F92-14EA-455A-9ABD-3E656BBBFE71}"
  setpath "product" "tunnelApplicationName" "codeeditor-insiders-tunnel"
  setpath "product" "win32TunnelServiceMutex" "codeeditorinsiders-tunnelservice"
  setpath "product" "win32TunnelMutex" "codeeditorinsiders-tunnel"
  setpath "product" "win32ContextMenu.x64.clsid" "90AAD229-85FD-43A3-B82D-8598A88829CF"
  setpath "product" "win32ContextMenu.arm64.clsid" "7544C31C-BDBF-4DDF-B15E-F73A46D6723D"
else
  setpath "product" "nameShort" "CodeEditor"
  setpath "product" "nameLong" "CodeEditor"
  setpath "product" "applicationName" "codeeditor"
  setpath "product" "linuxIconName" "codeeditor"
  setpath "product" "quality" "stable"
  setpath "product" "urlProtocol" "codeeditor"
  setpath "product" "serverApplicationName" "codeeditor-server"
  setpath "product" "serverDataFolderName" ".codeeditor-server"
  setpath "product" "darwinBundleIdentifier" "org.mutantcat.codeeditor"
  setpath "product" "win32AppUserModelId" "org.mutantcat.codeeditor"
  setpath "product" "win32DirName" "CodeEditor"
  setpath "product" "win32MutexName" "codeeditor"
  setpath "product" "win32NameVersion" "CodeEditor"
  setpath "product" "win32RegValueName" "org.mutantcat.codeeditor"
  setpath "product" "win32ShellNameShort" "CodeEditor"
  setpath "product" "win32AppId" "{{763CBF88-25C6-4B10-952F-326AE657F16B}"
  setpath "product" "win32x64AppId" "{{88DA3577-054F-4CA1-8122-7D820494CFFB}"
  setpath "product" "win32arm64AppId" "{{67DEE444-3D04-4258-B92A-BC1F0FF2CAE4}"
  setpath "product" "win32UserAppId" "{{0FD05EB4-651E-4E78-A062-515204B47A3A}"
  setpath "product" "win32x64UserAppId" "{{2E1F05D1-C245-4562-81EE-28188DB6FD17}"
  setpath "product" "win32arm64UserAppId" "{{57FD70A5-1B8D-4875-9F40-C5553F094828}"
  setpath "product" "tunnelApplicationName" "codeeditor-tunnel"
  setpath "product" "win32TunnelServiceMutex" "codeeditor-tunnelservice"
  setpath "product" "win32TunnelMutex" "codeeditor-tunnel"
  setpath "product" "win32ContextMenu.x64.clsid" "D910D5E6-B277-4F4A-BDC5-759A34EEE25D"
  setpath "product" "win32ContextMenu.arm64.clsid" "4852FC55-4A84-4EA1-9C86-D53BE3DF83C0"
fi

setpath_json "product" "tunnelApplicationConfig" '{}'

jsonTmp=$( jq -s '.[0] * .[1]' product.json ../product.json )
echo "${jsonTmp}" > product.json && unset jsonTmp

# Record the upstream VS Code version next to our own release version.
# `product.version` is our release version (`1.0.YYYYMMDD`) and extension
# `engines.vscode` values can never be satisfied by it, so the extension
# compatibility checks compare against this instead
# (see patches/00-extension-fix-engine-version.patch and
# patches/10-version-add-release.patch).
if [[ -z "${MS_TAG}" && -f "../upstream/${VSCODE_QUALITY}.json" ]]; then
  MS_TAG=$( jq -r '.tag // empty' "../upstream/${VSCODE_QUALITY}.json" )
fi

if [[ -z "${MS_TAG}" ]]; then
  echo "MS_TAG is not set; cannot stamp product.json#vscodeVersion" >&2
  exit 1
fi

# `MS_TAG` is `1.135.0-insider` for insider builds; keep a plain semver
setpath "product" "vscodeVersion" "${MS_TAG/-insider/}"

cat product.json
# }}}

# include common functions
. ../utils.sh

# {{{ apply patches

echo "APP_NAME=\"${APP_NAME}\""
echo "APP_NAME_LC=\"${APP_NAME_LC}\""
echo "ASSETS_REPOSITORY=\"${ASSETS_REPOSITORY}\""
echo "BINARY_NAME=\"${BINARY_NAME}\""
echo "GH_REPO_PATH=\"${GH_REPO_PATH}\""
echo "GLOBAL_DIRNAME=\"${GLOBAL_DIRNAME}\""
echo "ORG_NAME=\"${ORG_NAME}\""
echo "TUNNEL_APP_NAME=\"${TUNNEL_APP_NAME}\""

if [[ "${DISABLE_UPDATE}" == "yes" ]]; then
  apply_patch ../patches/00-update-disable.patch.yet
fi

for file in ../patches/*.json; do
  if [[ -f "${file}" ]]; then
    apply_actions "${file}"
  fi
done

for file in ../patches/*.patch; do
  if [[ -f "${file}" ]]; then
    apply_patch "${file}"
  fi
done

if [[ "${VSCODE_QUALITY}" == "insider" ]]; then
  for file in ../patches/insider/*.patch; do
    if [[ -f "${file}" ]]; then
      apply_patch "${file}"
    fi
  done
fi

if [[ -d "../patches/${OS_NAME}/" ]]; then
  for file in "../patches/${OS_NAME}/"*.patch; do
    if [[ -f "${file}" ]]; then
      apply_patch "${file}"
    fi
  done
fi

for file in ../patches/user/*.patch; do
  if [[ -f "${file}" ]]; then
    apply_patch "${file}"
  fi
done
# }}}

# {{{ editor group watermark
# The empty editor group shows a large "letterpress" graphic behind the shortcut
# hints. Swap the upstream art for our lizard silhouette, one colour per theme.
# Overwriting the files (instead of patching them) keeps this working even when
# upstream redraws its own watermark.
WATERMARK_DIR="src/vs/workbench/browser/parts/editor/media"

if [[ -d "${WATERMARK_DIR}" ]]; then
  for file in ../icons/watermark/letterpress-*.svg; do
    if [[ -f "${file}" ]]; then
      cp -f "${file}" "${WATERMARK_DIR}/"
    fi
  done
else
  echo "watermark dir not found: ${WATERMARK_DIR}" >&2
  exit 1
fi
# }}}

# {{{ bundled language packs
# The Simplified Chinese language pack ships with the application. Copy it into
# the source tree so the packaging task can put it into `out`, next to the NLS
# metadata that the main process reads at startup.
if [[ -d "../languagepacks" ]]; then
  mkdir -p languagepacks
  cp -Rf ../languagepacks/. languagepacks/
else
  echo "languagepacks dir not found: ../languagepacks" >&2
  exit 1
fi
# }}}

set -x

# {{{ install dependencies
export ELECTRON_SKIP_BINARY_DOWNLOAD=1
export PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD=1

if [[ "${OS_NAME}" == "linux" ]]; then
  export VSCODE_SKIP_NODE_VERSION_CHECK=1

  if [[ "${npm_config_arch}" == "arm" ]]; then
    export npm_config_arm_version=7
  fi
elif [[ "${OS_NAME}" == "windows" ]]; then
  if [[ "${npm_config_arch}" == "arm" ]]; then
    export npm_config_arm_version=7
  fi
else
  if [[ "${CI_BUILD}" != "no" ]]; then
    clang++ --version
  fi
fi

node build/npm/preinstall.ts

mv .npmrc .npmrc.bak
cp ../npmrc .npmrc

for i in {1..5}; do # try 5 times
  if [[ "${CI_BUILD}" != "no" && "${OS_NAME}" == "osx" ]]; then
    CXX=clang++ npm ci && break
  else
    npm ci && break
  fi

  if [[ $i == 5 ]]; then
    echo "Npm install failed too many times" >&2
    exit 1
  fi
  echo "Npm install failed $i, trying again..."

  sleep $(( 15 * (i + 1)))
done

mv .npmrc.bak .npmrc
# }}}

# package.json
cp package.json{,.bak}

setpath "package" "version" "${RELEASE_VERSION%-insider}"

replace 's|Microsoft Corporation|CodeEditor|' package.json
replace "s|--max-old-space-size=8192|--max-old-space-size=${MAX_OLD_SPACE_SIZE}|" package.json

cp resources/server/manifest.json{,.bak}

if [[ "${VSCODE_QUALITY}" == "insider" ]]; then
  setpath "resources/server/manifest" "name" "CodeEditor - Insiders"
  setpath "resources/server/manifest" "short_name" "CodeEditor - Insiders"
else
  setpath "resources/server/manifest" "name" "CodeEditor"
  setpath "resources/server/manifest" "short_name" "CodeEditor"
fi

# announcements
replace "s|\\[\\/\\* BUILTIN_ANNOUNCEMENTS \\*\\/\\]|$( tr -d '\n' < ../announcements-builtin.json )|" src/vs/workbench/contrib/welcomeGettingStarted/browser/gettingStarted.ts

../undo_telemetry.sh

replace 's|Microsoft Corporation|CodeEditor|' build/lib/electron.ts
replace 's|([0-9]) Microsoft|\1 CodeEditor|' build/lib/electron.ts

if [[ "${OS_NAME}" == "linux" ]]; then
  # microsoft adds their apt repo to sources
  # unless the app name is code-oss
  # as we are renaming the application to codeeditor
  # we need to edit a line in the post install template
  if [[ "${VSCODE_QUALITY}" == "insider" ]]; then
    sed -i "s/code-oss/codeeditor-insiders/" resources/linux/debian/postinst.template
  else
    sed -i "s/code-oss/codeeditor/" resources/linux/debian/postinst.template
  fi

  # fix the packages metadata
  # code.appdata.xml
  sed -i 's|Visual Studio Code|CodeEditor|g' resources/linux/code.appdata.xml
  sed -i 's|https://code.visualstudio.com/docs/setup/linux|https://github.com/Mutantcat-Working-Group/CodeEditor#download-install|' resources/linux/code.appdata.xml
  sed -i 's|https://code.visualstudio.com/home/home-screenshot-linux-lg.png|https://raw.githubusercontent.com/Mutantcat-Working-Group/CodeEditor/master/icons/codeeditor-icon.png|' resources/linux/code.appdata.xml
  sed -i 's|https://code.visualstudio.com|https://github.com/Mutantcat-Working-Group/CodeEditor|' resources/linux/code.appdata.xml

  # control.template
  sed -i 's|Microsoft Corporation <vscode-linux@microsoft.com>|CodeEditor Team https://github.com/Mutantcat-Working-Group/CodeEditor/graphs/contributors|'  resources/linux/debian/control.template
  sed -i 's|Visual Studio Code|CodeEditor|g' resources/linux/debian/control.template
  sed -i 's|https://code.visualstudio.com/docs/setup/linux|https://github.com/Mutantcat-Working-Group/CodeEditor#download-install|' resources/linux/debian/control.template
  sed -i 's|https://code.visualstudio.com|https://github.com/Mutantcat-Working-Group/CodeEditor|' resources/linux/debian/control.template

  # code.spec.template
  sed -i 's|Microsoft Corporation|CodeEditor Team|' resources/linux/rpm/code.spec.template
  sed -i 's|Visual Studio Code Team <vscode-linux@microsoft.com>|CodeEditor Team https://github.com/Mutantcat-Working-Group/CodeEditor/graphs/contributors|' resources/linux/rpm/code.spec.template
  sed -i 's|Visual Studio Code|CodeEditor|' resources/linux/rpm/code.spec.template
  sed -i 's|https://code.visualstudio.com/docs/setup/linux|https://github.com/Mutantcat-Working-Group/CodeEditor#download-install|' resources/linux/rpm/code.spec.template
  sed -i 's|https://code.visualstudio.com|https://github.com/Mutantcat-Working-Group/CodeEditor|' resources/linux/rpm/code.spec.template

  # snapcraft.yaml
  sed -i 's|Visual Studio Code|CodeEditor|' resources/linux/rpm/code.spec.template
elif [[ "${OS_NAME}" == "windows" ]]; then
  # code.iss
  sed -i 's|https://code.visualstudio.com|https://github.com/Mutantcat-Working-Group/CodeEditor|' build/win32/code.iss
  sed -i 's|Microsoft Corporation|CodeEditor|' build/win32/code.iss
fi

cd ..
