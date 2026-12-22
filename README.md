# homebrew-tap

[Connaio](https://github.com/ryanzhangtianran/Connaio) 和 [MacStats](https://github.com/ryanzhangtianran/MacStats) 的 Homebrew 安装源，仅支持 Apple 芯片。

```sh
brew trust --tap ryanzhangtianran/tap    # Homebrew 要求先信任非官方来源
brew install --cask ryanzhangtianran/tap/macstats
brew install --cask ryanzhangtianran/tap/connaio
```

应用未经 Apple 公证，首次打开被拦时，到“系统设置 › 隐私与安全性”点“仍要打开”。

新版本发布后，[bump](.github/workflows/bump.yml) 会在 6 小时内更新这里的版本号；想立即更新，手动运行它即可。
