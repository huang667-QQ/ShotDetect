# ShotDetect · iOS 截屏检测测试

一次性测试用：全屏白屏，只监听系统截屏通知。

- 截屏被 App 检测到 → 弹出提示 **「监测已截图」**
- 没检测到 → 什么都不发生

核心代码只有一个文件：[ShotDetectApp.swift](ShotDetect/ShotDetectApp.swift)。

```swift
Color.white
    .ignoresSafeArea()
    .onReceive(
        NotificationCenter.default.publisher(
            for: UIApplication.userDidTakeScreenshotNotification
        )
    ) { _ in
        showDetectedAlert = true
    }
    .alert("监测已截图", isPresented: $showDetectedAlert) {
        Button("知道了", role: .cancel) {}
    }
```

## 怎么测

1. 先不加载你的绕过程序，装上打开 App，应看到纯白屏。
2. 保持 App 在前台，按 **侧边键 + 音量上键** 截屏。
3. 正常应弹出「监测已截图」，点「知道了」关闭。
4. 再加载你的绕过程序，杀掉并重开 App，重复截屏：
   - 还会弹 → 这次绕过没压住截屏检测；
   - 不再弹 → 截屏通知被你的绕过压掉了（检测层绕过成功）。

> 只有 App 在前台截屏才会收到通知；通知在系统截完图之后才到，所以它不能阻止截图。

## 编译

需要 macOS + Xcode 15 或更新 + XcodeGen。

```bash
cd ShotDetect
brew install xcodegen
xcodegen generate
open ShotDetect.xcodeproj
```

在 Xcode 里选真机 iPhone，Signing 里选自己的 Team，Run 即可。Bundle ID 是 `com.example.shotdetect`，按需改成自己的唯一 ID。

也可以在 Mac 上直接出未签名 IPA：

```bash
chmod +x build_unsigned_ipa.sh
./build_unsigned_ipa.sh
# 得到 ShotDetect-unsigned.ipa
```

或者把 `ShotDetect` 目录作为 GitHub 仓库根目录推送，在 Actions 里运行 `Build unsigned IPA`，从 artifact 下载 `ShotDetect-unsigned-ipa`。

不支持模拟器作为最终结论；用真机测。
