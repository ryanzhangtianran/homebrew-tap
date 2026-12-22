#!/bin/bash
# 把每个 cask 更新到最近一个带 macOS 安装包的正式 Release。需要已登录的 gh。
set -euo pipefail
cd "$(dirname "$0")"
for app in MacStats Connaio; do
    cask="Casks/$(tr '[:upper:]' '[:lower:]' <<< "$app").rb"
    # 最新版可能还没有 .dmg（macOS 构建排队或失败），这时用上一个有的
    read -r version digest < <(gh api "repos/ryanzhangtianran/$app/releases?per_page=20" -q '
        [.[] | select((.draft or .prerelease) | not) | .tag_name[1:] as $v | .assets[]
         | select(.name | endswith("-\($v)-macos-arm64.dmg")) | "\($v) \(.digest)"][0]')
    [[ $version =~ ^[0-9]+(\.[0-9]+)+$ && $digest =~ ^sha256:[0-9a-f]{64}$ ]] || { echo "$app：版本或校验值无效" >&2; exit 1; }
    perl -pi -e "s/^  version \".*\"/  version \"$version\"/; s/^  sha256 \".*\"/  sha256 \"${digest#sha256:}\"/" "$cask"
    echo "$app $version"
done
