# homebrew-tap

少言syanbo 的 Homebrew tap。

## Posse

给 AI 编码 agent 用的 macOS 原生终端管理器 —— [syanbo/posse](https://github.com/syanbo/posse)

```bash
brew install --cask syanbo/tap/posse
```

支持 Apple 芯片与 Intel，安装时同时将 `posse` 命令链接到 PATH。应用内置自动更新，也可以手动经 Homebrew 升级：

```bash
brew upgrade --cask --greedy posse
```

卸载（`--zap` 会连同 `~/.posse` 与应用配置一起清掉）：

```bash
brew uninstall --cask posse
brew uninstall --zap --cask posse
```

## 轻图 Minim

macOS 原生图片压缩工具 —— [syanbo/Minim](https://github.com/syanbo/Minim)

```bash
brew install --cask syanbo/tap/minim
```

之后跟着其他 brew 包一起更新：

```bash
brew upgrade --cask minim
```

卸载（连配置一起清掉）：

```bash
brew uninstall --cask minim
brew uninstall --zap --cask minim
```
