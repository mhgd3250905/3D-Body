# Flare 版本管理台账

<a id="cn-invite-2136"></a>

## 国内邀请码 · 分支验证版 1.0.28（2136）（2026-12-14）

`codex/cn-invite-gateway` 基于主线 `9ed5710`，只交付 stable 正式签名 arm64-v8a APK，版本通过构建参数指定。Android 邀请码与 AI 教练默认使用 gateway.uuugk.win。核销只需本地身份和服务端确认，按服务器到期时间保存在 #154 的同一身份缓存中，RevenueCat 后台刷新。未改购买、恢复购买、SDK 和渠道，未合并或上传 Play。参见[验证记录](verification.md#cn-invite-2136)。

<a id="integration-2135"></a>

## 添加动作、计划详情及肌群 v4（2026-12-14）

基于主线 [e39a7c8](https://github.com/mhgd3250905/3D-Body/commit/e39a7c81e6e25262d46428008b93d9a6ed17ca1e) 合并本地分支 codex/flare-action-picker 的 ef60bd5。保留 [#154](https://github.com/mhgd3250905/3D-Body/pull/154) 会员实现及 2133 缓存兼容逻辑。四个 SDK 包和覆盖项固定到 [ugk_trainer-v1.0.7](https://github.com/mhgd3250905/ugk-3d-pose-sdk/tree/ugk_trainer-v1.0.7)，锁文件解析为 6c668594，内置 r2-v46，默认渠道 stable。

添加动作页按计划选取角度 55 项和肌群 159 项，去重共 174 项。保留公共库和 AI 的 258 项授权。肌群计划由 17 组入门和进阶组成，同时保留 51 套历史肌群计划。计划详情打开动作再返回时保留原来的档位和滚动位置。

本次 Android 正式签名 APK 指定版本 **1.0.27（2135）**，仅 arm64-v8a。版本参数在构建时传入，未变更商店状态。[合并验证记录](verification.md#integration-2135)。本轮不含真机走查和截图。

<a id="sdk-v46-20261212"></a>

## 训练 SDK 和内置 r2-v46（2026-12-12）

从 `origin/master` 的 `8d47311d4ac1f017262dcc2e209021dcf73d20a6` 升级。[源码声明](../pubspec.yaml)仍为 `1.0.15+64`。四个共享 SDK 包的版本号仍为 `1.0.3`，实际依赖、覆盖和[锁文件](../pubspec.lock)更新到 [6c668594ad82ff585eff705628cdc956dbf290ba](https://github.com/mhgd3250905/ugk-3d-pose-sdk/commit/6c668594ad82ff585eff705628cdc956dbf290ba)。内置 [r2-v46](asset-sources.md)，保留 stable 默认更新渠道。验收范围见[升级报告](sdk-upgrade-2026-12-12.md)。

本次仅升级源码和资源。没有新安装包、安装或送审记录。最近本机 [2134](#android-reliability-2134) 仍使用旧 SDK、内置 r2-v44，即使它在线更新了动作库，也无法据此验收新播放器和系统控制。

## 可靠性修复分支与交付核对（2026-12-12）

该次审查以 `origin/master` 的 `c2b162684ff1392b0492563f0e1fff5ed8814ea0` 为基线。[当时源码](https://github.com/mhgd3250905/3D-Body/blob/8d47311d4ac1f017262dcc2e209021dcf73d20a6/app/pubspec.yaml)声明 `1.0.15+64`，四个共享 SDK 包均为 `1.0.3`，[当时锁文件](https://github.com/mhgd3250905/3D-Body/blob/8d47311d4ac1f017262dcc2e209021dcf73d20a6/app/pubspec.lock)固定 `3a4318a9ed6a03e98374a3b39554646814989e48`，内置 [r2-v44](asset-sources.md)。安装包可在构建时单独指定版本。

主线最近记录的 Android 送审包是 [2128](#android-invite-voice-2128)，12 月 7 日提交时为审核中。iOS 最近记录见 [1.0.18（57）](#r2-v40-正式版送审2026-12-01)。本次核对了仓库、本机产物和 Android 真机，两个商店的后续状态均待回读。

<a id="android-reliability-2134"></a>

### 可靠性修复分支 Android 真机包 2134（2026-12-12）

[PR #154](https://github.com/mhgd3250905/3D-Body/pull/154) 的运行代码与 `fb521d2` 一致。**1.0.26（2134）**，`dev.mhgd.flare`，arm64-v8a，stable，内置 r2-v44。基于主线 `c2b1626`，只包含本轮修复，不包括独立分支动作选择器和肌群计划改版。命令行指定包版本，未修改源码版本声明，未提交 Google Play。

本地交付 `Flare-1.0.26-vc2134-stable-release-arm64.apk`，95,645,762 字节，SHA-256 `53a14bf8053c87a72e2b217101535b4502e4948714b8ccbd8307c6ec06192d8a`。与本机 2129 签名一致。小米 Android 17 已验证 2129 → 2134 覆盖安装、冷启动和播放速度保留。[验证范围和限制](verification.md#flare-reliability-20261212)。

<a id="android-membership-offline-2133"></a>

### 独立分支会员离线恢复测试包 2133（2026-12-11）

`codex/flare-action-picker` 的本机 APK 为 **1.0.25（2133）**，`dev.mhgd.flare`，arm64-v8a，stable 渠道，内置 r2-v44。构建提交 `96bc9dd4b204940c490865e7f5ffa6eaac93ae76`，交付记录 `ef60bd5`。2134 的主线基线未包含该提交。2135 合并该分支的历史，会员实现使用 #154。此 APK 仅供本地测试，未提交 Google Play，覆盖安装及断网表现待验收。

12 月 12 日重新核对 `Flare-1.0.25-vc2133-stable-release-arm64.apk`，95,652,830 字节，SHA-256 `652572e3b2fc638e7fe4e36456ad960bd6d7abaee9208ded9fad39723e921de0`，与该分支台账一致。

<a id="android-action-picker-search-2132"></a>

## Android 添加动作搜索框测试包 2132（2026-12-11）

**1.0.24（2132）**，包名 `dev.mhgd.flare`，正式签名 `arm64-v8a`，stable 渠道，内置 r2-v44。构建提交 `bbc46dfc388f548f57c11e32f9db3b31a497782b`，分支 `codex/flare-action-picker`。本次调整添加动作页搜索框的尺寸、内边距和聚焦状态。

APK 位于 `E:/AII-3D/flare-releases/action-picker-search-2132-20261211/Flare-1.0.24-vc2132-stable-release-arm64.apk`，95,652,838 字节，SHA-256 为 `e89274a61cb3326827e1359132b4f71046e9558d1187ad6519c71e5b30f0ad00`。仅交付正式签名 APK，未提交 Google Play。[验证记录](verification.md#android-action-picker-search-2132)

<a id="android-action-picker-2131"></a>

## Android 定制添加动作测试包 2131（2026-12-11）

**1.0.23（2131）**，包名 `dev.mhgd.flare`，正式签名 `arm64-v8a`。构建源码 `dfba5d22e0a4101a069ec0c068058ebeccd8577b`，分支 `codex/flare-action-picker` 从 `e4b9f42b7117149c95b930e52e3fd8dacc639a85` 拉出，合入 `b6da72775059a3b5218de84c6ba4ab5a699a0f03`。SDK 锁定 `3a4318a9ed6a03e98374a3b39554646814989e48`。

当时添加动作仅列出 8 个角度和 17 个肌群所用的动作。SDK 载入官方 stable r2-v46 后，角度 55 项、肌群 159 项，去重共 174 项。首次离线且没有新版缓存时，使用原有 r2-v44 随包目录，共可见 149 项。其余 25 项由 SDK 原有的目录更新流程提供。

APK 位于 `E:/AII-3D/flare-releases/action-picker-2131-20261211/Flare-1.0.23-vc2131-stable-release-arm64.apk`，95,652,758 字节，SHA-256 为 `8054b2dcd59b6ec47f34f1d0d130bbce3c055fe5eb64dc825bcddbe26b530a50`。仅交付 APK，跳过真机走查和截图，未提交 Google Play。[验证记录](verification.md#android-action-picker-2131)

<a id="android-plan-detail-state-2130"></a>

## Android 计划详情返回状态测试包 2130（2026-12-11）

**1.0.22（2130）**，包名 `dev.mhgd.flare`，正式签名 `arm64-v8a`，使用 stable 渠道并内置 r2-v44。构建源码为 `27eb24e4b72d392ff22775d5f6acc8607e3417bf`，分支 `codex/flare-plan-detail-state` 从 `c2b162684ff1392b0492563f0e1fff5ed8814ea0` 拉出，SDK 锁定 `3a4318a9ed6a03e98374a3b39554646814989e48`。

APK 位于 `E:/AII-3D/flare-releases/plan-detail-state-2130-20261211/Flare-1.0.22-vc2130-stable-release-arm64.apk`，95,645,770 字节，SHA-256 为 `4754ff044c3d6ddbe3eb5b4c98f04726ec22a2442bcf9108a8b71f8afb03ae97`。仅交付 APK，跳过真机走查和截图，未提交 Google Play。[验证记录](verification.md#android-plan-detail-state-2130)

<a id="android-muscle-plans-v4-beta"></a>

## Android 肌群计划 v4 Beta（2026-12-08）

独立测试 APK **1.0.15（67）**，包名 `dev.mhgd.flare.muscleplansv4test`，仅 ARM64。构建分支为 `codex/muscle-plans-v4`，源码 `ff9480d0b12ed63e872a9b23176ad0fb280ea1db`，基线 `c2b162684ff1392b0492563f0e1fff5ed8814ea0`。测试包使用 beta r2-v46，包含 34 组入门与专业肌群计划。

APK 路径为 `E:/AII-3D/flare-releases/muscle-plans-v4-beta-20261208/Flare-Muscle-v4-Beta-1.0.15-67-arm64.apk`，174,508,516 字节，SHA-256 为 `a4433bf90ab731fbd1d207ef61080612b29c25f8e304fd755c1d95f6b43ad62c`。真机安装及播放待验。[验证记录](verification.md#android-muscle-plans-v4-beta)

<a id="android-invite-voice-2128"></a>

## Android 邀请码与语音正式候选 2128（2026-12-07）

**1.0.21（2128）**，包名 `dev.mhgd.flare`，stable 渠道，内置 r2-v44。构建提交 `f175076e6ca114cc0e341a5a3eec9499a7712de9`，SDK 锁定 `3a4318a9ed6a03e98374a3b39554646814989e48`。版本通过 Android 构建参数设置，沿用原共享版本声明。

AAB 为 `E:/AII-3D/flare-releases/invite-voice-production-20261207/Flare-1.0.21-vc2128-stable-play-upload.aab`，137,744,972 字节，SHA-256 为 `b444cc3e0fbbede5f4ac3bdc7958fbcab6802308b8d7251830ec8b29c85ed016`。[验证记录](verification.md#android-invite-voice-2128)

2026-12-07 19:09（北京时间）提交 Google Play 正式版 #16，Play 提交详情回读为「审核中」。仅送审该版本，覆盖现有 178 个国家和地区，发布比例 100%。自管式发布关闭，获批后自动上线。

<a id="android-sdk-catalog-stable-2126"></a>

## Android 2126 同号产物说明（2026-12-04）

[2128 验证记录](verification.md#android-invite-voice-2128)中的上传证书与语音对照包，指 `release/sdk-catalog` 台账提交 `04e1728a1bd0d640ff25b111ac0f10593dd1cd0c` 记录的 **stable 候选 AAB**。该包构建源码为 `8a04c53472ddfca45c49b88fd9e84d4698ac67d2`，文件名 `Flare-1.0.20-vc2126-stable-play-upload.aab`，台账 SHA-256 为 `322f7973750b6aef04c71016de280d0ba7f7e9d476665ee95b66bb176b585aa3`。下方同号的 **dev APK** 用于真机测试，签名和构建源均不同。

<a id="android-counted-intro-outro-2126"></a>

## Android 计次入拍与末次提醒开发包 2126（2026-12-03）

- `dev.mhgd.flare`，**1.0.20（2126）**，arm64-v8a，dev 渠道，内置 r2-v40。构建源码 `632c37a1c65754e3a02e35de1deae1377098422e`，SDK 锁定 `662fe077fd5d0e467a9e7274bed6f286bf3eb7b1`。
- APK 为 `Flare-1.0.20-vc2126-counted-intro-outro-dev-arm64.apk`，86,494,255 字节，SHA-256 为 `bd170e355ec01dc123078c5b3bbbcae5fba1e19b1a2fc1143c5db526c267b46b`。开发证书 SHA-256 为 `3761270a4764157f0e389014a9e5b800b05403bfddce0f4f7f8c039f6a53bdc7`，与 2125 一致。[构建与验证](verification.md#android-counted-intro-outro-2126)
- 真机由 2125 覆盖安装到 2126，首次安装时间保留。计次实练和听感待验收。

<a id="android-beat-voice-dev-2125"></a>

## Android 拍首与末次口播开发包 2125（2026-12-03）

- `dev.mhgd.flare`，**1.0.20（2125）**，arm64-v8a，dev 渠道，内置 r2-v40。构建源码为 `6e976e96e2d93021ad99439051b4c19bc22296ae`，四个 SDK 包固定为 `ccab066b11c10c7296f54768c8cf11456f8448eb`。
- APK 为 `Flare-1.0.20-vc2125-beat-start-voice-dev-arm64.apk`，86,494,255 字节，SHA-256 为 `02263a12aef88d8440f6545c30a4014a653962e4d4e704cb9002a3094b2e57fc`。开发证书 SHA-256 为 `3761270a4764157f0e389014a9e5b800b05403bfddce0f4f7f8c039f6a53bdc7`，与 2124 测试 APK 一致。[构建与验证](verification.md#android-beat-voice-dev-2125)
- 真机由 2123 覆盖安装到 2125，首次安装时间保留。训练与实机听感待验收。

<a id="android-catalog-dev-2124"></a>

## Android 动作库热更新开发包 2124（2026-12-03）

- `dev.mhgd.flare`，**1.0.20（2124）**，arm64-v8a，dev 渠道，内置 r2-v40。出包起点为 `fa227b600760da17973c3776bd51b322e6489a98`，构建期间 Flutter 规范化锁文件引号后的树为 `01427bfeda8020d2f288ec4ab04452f60533bd69`。四个 SDK 依赖锁定 `845b4da5d589a6f6f63397f144d7dca62e6aa124`。
- APK 为 `Flare-1.0.20-vc2124-catalog-update-dev-arm64.apk`，86,477,383 字节，SHA-256 为 `1253fb7a8913854014e3418869b4598c2cedf72de0dd5dd3d2eec68c63666b10`。开发证书 SHA-256 为 `3761270a4764157f0e389014a9e5b800b05403bfddce0f4f7f8c039f6a53bdc7`，与 2119 和 2123 测试 APK 一致。
- 2026-12-03 核实 dev 指针为 r2-v44。真机安装和线上下载待验收。[构建与测试记录](verification.md#android-动作库热更新2026-12-03)

<a id="当前版本检查点2026-12-02"></a>

## 历史版本检查点（2026-12-02）

从最新 `origin/master` 开发。本次收束的主线产品基线是 `f7ecc0ca0902f8d1d671b4e5345b2ff1977d4d01`。App 的 `pubspec.yaml` 声明 `1.0.15+64`，四个共享 SDK 包均为 `1.0.3`，锁定 `bc1055e8ef179110f014113dacee63657f9e0bc6`。实际商店和真机版本按各自构建回执记录。随包公共资源以 [资产来源](asset-sources.md) 为准。

<a id="android-2120"></a>

### Android 正式版与计费修复

| 版本 | 最后核实的状态 | 构建证据 |
| --- | --- | --- |
| **1.0.16（2120）** | 2026-12-01 22:47（北京时间）提交 Google Play 正式版 **#13**。Play Console 显示同日 23:38 已全面上线，2026-12-02 回读确认 2120 为当前正式版。提交仅含本次正式版更新，覆盖原有 178 个国家和地区、100% 发布。 | 从 `979a7197223e31354a241e4bfac8cae31492305d` 构建 stable AAB，补齐 Android 计费配置。128,444,623 字节。SHA-256 `c7a1b29c7e81e79761599822e479eb51c0b49937f4e107d32efc200f7e56b340`。 |
| **1.0.16（2112）** | 2026-12-01 09:28 提交 **#12**。同日 Play Console 核实已全面上线。此包未编入 Android 计费配置，会员页无法加载订阅价格。 | 构建源码与 2120 相同。128,442,381 字节。SHA-256 `009be088bb22748a030277dd5d61161290cd51cd04ff68cc273f347a35331fdb`。当时 Play 预览的新安装大小约 72.6 MB，比上一正式版少 31.5 MB。 |

2120 的本机 AAB 位于 `output/billing-fix-20261201/Flare-1.0.16-vc2120-billing-play-upload.aab`，送审和正式发布回执位于 `output/playwright/flare-play-vc2120-20261201/`，分别为 `submission-13-vc2120.png` 和 `production-vc2120-published.png`。2112 的回执保留在 `output/release-checkpoints/app-v1.0.16-build2112/`。证据范围和包内差异见 [Android 验证记录](verification.md#android-billing-release)。商店状态用新回执更新。Play 交易者身份声明由开哥按此前记录在 2027 年 2 月前处理。

<a id="android-2119"></a>

### Android 真机测试与计次分支

- 当前已核实的真机测试包是 **1.0.16（2119）**。同签名从 2118 覆盖安装并保留数据。会员页加载实际价格，开哥随后确认测试通过。APK 为 86,411,923 字节，SHA-256 `f8bac641dc8e52e17e373b1b9ff431a06ff5ff2ea6a4fea3d4d877be7c5d5fc9`，本机路径 `output/billing-fix-20261201/Flare-1.0.16-vc2119-billing-test-arm64.apk`。
- 2118 和 2119 同属计次测试分支 [feat/rep-start-count](https://github.com/mhgd3250905/3D-Body/tree/feat/rep-start-count)。远端已核实为 `20ecf4b315bbbb9bdfb811e0234cd5001585da94`，包含功能提交 `c599d8b70aca02734c0789d78d7f2896b4f136a7`，SDK 锁定 `ac0f865cbf7bfc7aa31ac145ca85a767193d98b5`。该分支供 iOS 对齐，尚未合入主线。2118 缺计费配置，已由 2119 替代。2120 使用独立的正式版构建源。

<a id="r2-v40-正式版送审2026-12-01"></a>

### iOS 正式版

Mac 回报 **1.0.18（57）** 于 2026-12-01 10:59 提交 App Store 审核，当时为「等待审核」，设置为过审后手动发布。Mac 回报的归档源码为 `1df40f42b1f0b7a5b5a2962383c213ce074c3dc1`，随包资源复用 `979a7197` 的 r2-v40。2026-12-02 查询 Apple 美国商店公开数据，仍显示 **1.0.17**。构建与模拟器验证见 [iOS 验证记录](verification.md#ios-1018-内置-r2-v402026-12-01)。中国大陆分发相关事项按 [待验收台账](development-roadmap.md) 追踪。

## 历史版本与验收记录

以下各批记录按标题日期解读。旧版的「当前」、测试范围和存档路径仅对相应阶段有效。

## 动作图片精简测试包（2026-11-29）

Flare 1.0.15 / vc2115，ARM64 release，正式入口、线上 dev 渠道。APK 为 85,998,674 字节，比 vc2114 减少 1,272,503 字节。文件为 `output/size-vc2115/Flare-1.0.15-vc2115-online-dev.apk`，SHA-256 为 `7963413d5ffeb0398fd7469aa3f9d711699921eed7c5a6bc71fee3e40eb1c3fc`。与 vc2114 测试包签名一致。[验证记录](verification.md#vc2115-动作封面精简2026-11-29)

## 模型精简测试包（2026-11-28）

Flare 1.0.15 / vc2114，ARM64 release，使用正式入口和线上 dev 渠道。APK 为 87,271,177 字节，比同渠道 vc2113 小 26.04%。本地文件为 `output/size-vc2114/Flare-1.0.15-vc2114-online-dev.apk`，SHA-256 为 `a4437e2bb0f9ca0b8e83847a917d62feb9e6f0e87f6aa9daffa108fb8894946d`。保留两种 R17 兼容人物并纳入 0.25× 默认速度。[验证记录](verification.md#vc2114-随包-3d-模型精简2026-11-28)

## 热身分段真机测试包（2026-11-28）

手机最终安装 Flare 1.0.15 / vc2113 线上 dev 渠道测试包，使用正式入口。APK 位于 `output/warmup-sections-vc2113/Flare-1.0.15-vc2113-online-dev.apk`，SHA-256 为 `66f340fb7c7ea9ad462e1dc4cfdeafa5ea0849b0863d553274e42f349de96df3`。此前两张分段截图使用同目录的 `Flare-1.0.15-vc2113-warmup-sections-dev.apk` 本地夹具包，SHA-256 为 `baa8b66c5c34d57060555a99cdfe2166b3821c940a216905d58182b0ee4ad438`。全量检查、两段时长与真机预览见[验证记录](verification.md#vc2113-练前热身分段2026-11-28)。

<a id="当前开发检查点2026-11-19"></a>

## 历史开发检查点（2026-11-19）

| 项目 | 已核对的状态 |
| --- | --- |
| 当日主线运行源码 | `c942096046053accf29495e663c513617d48f5d6`，包含计划页与训练页过渡重叠修复。后续开发从最新 `origin/master` 开始。 |
| App 声明版本 | `pubspec.yaml` 为 **1.0.15+64**。测试包通过构建参数指定编号，以实际 APK versionCode 为准。 |
| SDK | `ugk_coach`、`ugk_coach_chat`、`ugk_coach_ui` 与 `ugk_trainer_runtime` 均为 **1.0.1**，锁定 `85b57fda632f1f25eb94514d44e00e214cf9f7f5`。 |
| 当日验收的真机测试包 | **Android 1.0.15 / vc2076**。iOS 已验收 **构建 40** 的首页交接。 |
| 验收与发布 | 14:37 用户确认 Android vc2076 的计划页转场通过。交付范围为 Git 源码和本地真机测试包。 |

## 计划页转场 Android 真机验收 vc2076（2026-11-19）

据飞书回执，开哥在 14:37 确认 Android `vc2076` 真机验收通过并同意合入 `master`。修复覆盖计划页「全部 8 个」和「全部 17 个」进入训练页及返回时的画面重叠。运行源码为 `c942096046053accf29495e663c513617d48f5d6`，从 `6539229` 快进合入。之后的验收记录属于文档提交。

Flare **1.0.15 / vc2076**（`dev.mhgd.flare`、arm64-v8a）与 `vc2075` 同签名，APK 共 105,162,839 字节。SHA-256 为 `136941015bd4030aca7b085ed48d7857aa41ab8e83a0e5ccde40613af0d4d732`。APK 和 `apk-verification.json` 位于主工作区 `output/release-checkpoints/app-v1.0.15-build2076/`。本次验收覆盖 Android 计划页转场，iOS 构建 40 对应随后记录的首页交接的已验收版本。

[转场测试与验收证据](verification.md#vc2076-计划页进入训练页的转场2026-11-19)

## 首页与训练页交接真机验收（2026-11-19）

据飞书真机验收回执，开哥在 11:28 确认首页进入训练页落定和训练页返回首页时的抖动修复通过，覆盖 Android `vc2075` 和 iOS 构建 `40`，并同意合入 `master`。本次验收范围为这两处交接。

运行源码为 `54c042945a434a3effd0439c95b52ba2e7e69ca4`（`codex/flare-handoff-jitter`），从 `395c161` 快进合入主线，后续台账与验收记录属于文档提交。交付范围为源码与已有真机测试包。

- **Android** Flare 1.0.15 / `vc2075`，`dev.mhgd.flare`、arm64-v8a，与 `vc2074` 同签名。APK 共 105,162,839 字节，SHA-256 为 `0a13d3550bd5c76e90cac7c6be3e4cc586cbea3d7283905b684ee15221eb7b92`。APK 和 `apk-verification.json` 位于主工作区 `output/release-checkpoints/app-v1.0.15-build2075/`，真机结果来自用户验收回执。
- **iOS** 构建 `40` 的真机验收来自同一回执。Mac 端包体、签名和原生构建清单未在本机核验。

[交接测试与验收证据](verification.md#vc2075-首页与训练页交接2026-11-19)

## Android 真机测试包 vc2074（2026-11-19）

Flare **1.0.15 / vc2074**（`dev.mhgd.flare`、arm64-v8a）的运行源码已入上述主线检查点，包含计划详情页头部改版和肌群计划档位前新增的 16 px 留白。APK 共 105,162,283 字节，SHA-256 为 `98164b528575234442d6c6a9d83b88b7da520d07884ac85bf4c43661066ae726`。具名 APK `Flare-1.0.15-vc2074-arm64-release.apk` 与 `apk-verification.json` 位于主工作区 `output/release-checkpoints/app-v1.0.15-build2074/`。

07:58 已从 vc2072 同签名覆盖安装到 Android 真机。手机端 APK 哈希一致，首次安装时间和应用数据目录保持。留白观感待用户复验。[验证记录](verification.md#专项计划详情页头部2026-11-19)

## Android 本地测试包 vc2073（2026-11-19）

Flare **1.0.15 / vc2073**（`dev.mhgd.flare`、arm64-v8a）来自 `928ba06800dab63af488944d3f50c049231b2fd5`，包含训练页进退场时的标签与连线淡入淡出。APK 共 105,162,283 字节，SHA-256 为 `3adb134349e7988bb91e3ca2c6438055bbe563bef0c1d730258b30db7cad1196`。签名与 vc2072 一致。APK 及回执位于主工作区 `output/release-checkpoints/app-v1.0.15-build2073/`。08:01 收到用户验收确认。现场设备从 vc2072 更新至 vc2074。[验证记录](verification.md#第-15-阶段标签淡入淡出2026-11-19)

## Android 本地测试包 vc2072（2026-11-19）

Flare **1.0.15 / vc2072**（`dev.mhgd.flare`、arm64-v8a）来自 `31b17923583c82872af05f5e1bc68ba8f41ce4b8`，包含肌群标签平滑交接与返程立即起飞。APK 共 105,161,839 字节，SHA-256 为 `f35ae4469f441d801717fa599f40ea6a2448118af76a6b7e8feaf114f13b71a5`。签名与 vc2071 一致。安装包及校验回执位于主工作区 `output/release-checkpoints/app-v1.0.15-build2072/`。真机进退场获认可，升级至 vc2074 前已回读 vc2072 及其 APK 哈希。[验证记录](verification.md#第-15-阶段标签交接与返程起飞2026-11-19)

## Android 本地测试包 vc2071（2026-11-19）

Flare **1.0.15 / vc2071**（`dev.mhgd.flare`、arm64-v8a）来自 `codex/flare-hub-flash-fix`，修复训练页进退场的闪帧。已核对与 vc2064、vc2070 同签名。APK 共 105,161,127 字节，SHA-256 为 `332e138ec585a9220a5285ac1bffa3c8037a89a4b070cbd62a2ae890d6f50aa1`。安装包及校验记录在主工作区 `output/release-checkpoints/app-v1.0.15-build2071/`。真机待复验。[验证记录](verification.md#训练页进退场实时画面保留2026-11-19)

## Android 本地测试包 vc2070（2026-11-19）

Flare **1.0.15 / vc2070**（`dev.mhgd.flare`、arm64-v8a）以 vc2069 的本地工作树为基础，加入返回首页时保留当前 3D 角度的修复。APK 共 105,161,027 字节，SHA-256 为 `d47935ae3906f0b589032261b636cac262ce13649c5959d9e3fd9e84589af2f5`。APK、源码文件哈希及回执位于主工作区 `output/release-checkpoints/app-v1.0.15-build2070/`。

11 月 19 日 06:27 已在真机从 vc2069 同签名覆盖安装，包哈希与本地一致，首次安装时间及应用数据目录保持。退场观感由用户复验。[验证记录](verification.md#训练页返回首页的角度交接2026-11-19)

## Android 本地测试包 vc2069（2026-11-19）

Flare **1.0.15 / vc2069**（`dev.mhgd.flare`、arm64-v8a）以 vc2068 标签 `191f906` 为基线，纳入 `codex/flare-training-entry-loading` 工作树的首页转训练加载层修复。APK 共 105,160,791 字节，SHA-256 为 `5c2237cd3dc0a075d30f2f4d970c12929d140751cf3b952d4aa70cefbe43b042`。APK、源码文件哈希和安装回执位于主工作区 `output/release-checkpoints/app-v1.0.15-build2069/`。

11 月 19 日 06:08 已在 Android 真机从 vc2068 同签名覆盖安装，手机 APK 哈希与本地包一致，首次安装时间及应用数据目录保持。训练转场的真机观感待用户复验。[验证记录](verification.md#首页进入训练的加载层2026-11-19)

## Android 本地测试包 vc2065–vc2068（2026-11-18）

这四个包均为 Flare 1.0.15、`dev.mhgd.flare`、仅 arm64-v8a。SDK 固定 `85b57fda632f1f25eb94514d44e00e214cf9f7f5`。各包位于本机 `output/release-checkpoints/app-v1.0.15-buildNNNN/Flare-1.0.15-vcNNNN-arm64-release.apk`，NNNN 为实际 versionCode。验签证书 SHA-256 为 `3761270a4764157f0e389014a9e5b800b05403bfddce0f4f7f8c039f6a53bdc7`。

| 实际 versionCode | APK 运行源码 | 验证与验收 | 字节数 / SHA-256 |
| --- | --- | --- | --- |
| vc2065 | `dd7f5d829b0fcffdd6e4e4353081678a756967ef` | 19:41 用户确认五项修复。静态分析、Flutter 定向 45 项、场景 12 项通过。 | 105,448,167 / `e137421ed2864811e77afb57e0c02721bcaca1a43ac3a5089ef8acd1b7b6838e` |
| vc2066 | `03aa9b7af6e752edb5bff120ddb8aaf041a2094a` | 直立肌群人台卡通着色、34 张缩略图和按需渲染。Flutter 全量 463 通过、1 项默认跳过。 | 105,196,075 / `412d872987aee677332e224fdda655b354e07cb1dd77029c8c0037964c91fc3e` |
| vc2067 | `cdb10aff881e0db969fb0e4d0e3092c33b580644` | 描边收细、首页直达肌群计划、计划页布局和单上下文。Flutter 全量 447 通过、1 项默认跳过。已从 vc2066 同签名覆盖安装，安装哈希一致，21:55 用户确认真机通过。 | 105,160,515 / `238cc40723e7ef91a1caf08f4fc0cbd1643410ebaae95485b6c89cea91a451a9` |
| vc2068 | `db4548043592ba61a03ad9a4bbfc67eff91f3dbd` | 合并版静态分析无问题，Flutter 全量 451 通过、1 项默认跳过，场景专项 12 项通过。Chrome 核对了首页直达肌群计划、原位返回和训练中心单画布。设备验收记录对应 vc2067。 | 105,160,791 / `f95b89ebd23212dc7a0846e616b918c4e1c0923536a08fc0550e3cbcd27228ed` |

vc2068 从 fetch 后的 `origin/master add0b63b` 普通合入肌群分支 `cdb10aff`（合并提交 `3eab0cbe`）和 polish 分支 `dd7f5d82`（运行源码 `db45480`）。冲突中，肌群人台、首页直达与计划页保留 vc2067 的行为。首页实时进度、阶段标题渐变、两类动作详情透明演示区以及训练入口、拖转和反向返回采用 vc2065 的验收结果。训练转场复用同一画布并遵守画质档位上限。场景资源由合并后的源码重新构建。

vc2068 同签名覆盖包已通过签名、16 KiB ZIP 对齐及入包场景和素材检查。标签 `app-v1.0.15-build2068` 指向包含本台账的提交，该提交相对 APK 运行源码只有台账变化。交付范围为本机测试包和 Git 版本记录。

## Android 本地候选包 vc2063（2026-11-18）

`codex/flare-v5-model` 恢复 `cf654dde` 的原场景相机和各页面版式，V5 使用原时钟和帧间插值。Flutter 声明 1.0.15+63，arm64 split 实际为 1.0.15 (2063)。本地包、签名、SHA-256 和源码提交回执归档在主工作区 `output/release-checkpoints/app-v1.0.15-build2063/`。[原版对照和验证](flare-v5-model-2026-11-18.md)

## Android 本地候选包 vc2062（2026-11-18）

`codex/flare-v5-model` 将 V5 接入首页教学、动作库、计划及训练播放，延续 vc2061 的 WebView 调色板修复。Flutter 声明 1.0.15+62，arm64 split 的实际版本为 1.0.15 (2062)。本地包与源码提交、SHA-256 和签名回执归档在主工作区 `output/release-checkpoints/app-v1.0.15-build2062/`。新增入口由用户真机复验。[V5 接入与验证](flare-v5-model-2026-11-18.md)

## Android 测试包 vc2056（2026-11-17）

`feat/flare-plans-full` 构建源码 `ce7ec04e986975b9d71a4000365c973225135bdc`，源码版本 `1.0.15+56`，arm64 release 实际为 `1.0.15 (2056)`。包含独立的训练前器材行、14 语器材名称，以及高级背阔肌徒手和居家统一的毛巾下拉处方。

`Flare-1.0.15-vc2056-arm64-release.apk` 在主工作区的 `output/release-checkpoints/app-v1.0.15-build2056/`。APK SHA-256 为 `982dc798ea48c37ff82addae07a83fc70c7919166e23573e86902dce6aa33e64`，测试证书与 vc2055 一致。

## Android 测试包 vc2055（2026-11-17）

功能分支 `feat/flare-plans-full`，源码版本 `1.0.15+55`，Android arm64 release 测试包实际 versionCode `2055`。会员页重做，断线展示参考价格和有条件的试用说明，订阅前重新获取套餐。两类专项计划详情的模型区铺到屏幕顶部，角度姿势完整显示手脚并随页面原尺寸滚动。[iOS 交接](changes-for-ios-2026-11-17.md)。

构建提交、包体和签名 SHA-256 回执归档于主工作区 `output/release-checkpoints/app-v1.0.15-build2055/`。用户自行覆盖安装。

## Android 测试包 vc2054（2026-11-17）

`feat/flare-plans-full` 源码声明 `1.0.15+54`。Android 测试包为 `dev.mhgd.flare`、`1.0.15`、arm64-v8a release、实际 versionCode `2054`。界面基线包含训练走查修复、计划页改版、r2、顶栏统一与转场对齐至 `caf06aa`。[iOS 按页面对照说明](changes-for-ios-2026-11-17.md)。

APK 与构建提交、完整性、签名和 SHA-256 回执归档在主工作区 `output/release-checkpoints/app-v1.0.15-build2054/`。本轮由用户自行覆盖安装并验收。

## Android 本地验收包 vc2051

2026-11-17，专项计划目录 `app/assets/data/flare-plans.json` 升级为 version 2。原 6 套计划保留，共 72 套，覆盖 8 个角度及 17 个肌群的三档计划。角度 15 复用 11 的三档计划。运行源码为本地 `feat/flare-plans-full` 的 `3c046a0a3dff20543cda9939f0d70a90baf1e43a`。远端默认分支 `master` 核对为 `6d14f29f7c901a709ae7608cde22a2718c2f3ef4`，该点包含已认可的 vc2050 运行源码及版本记录、布局测试。vc2051 的计划数据提交留在本地功能分支。

| 项目 | 本地验收包 |
| --- | --- |
| 源码声明 / Android 实际 | `1.0.15+35` / `dev.mhgd.flare` · `1.0.15` · versionCode `2051` |
| SDK 固定提交 | `036b5fcdc8bbe3e7ed13e629accf2287c3004ad8`（四项依赖，以 `app/pubspec.lock` 为准） |
| 构建 | Android release，`arm64-v8a` 单 ABI；构建号参数 `51` |
| 本机归档 | 主工作区 `output/release-checkpoints/app-v1.0.15-build2051/Flare-training-plans-full-vc2051-arm64.apk`，100,236,509 字节 |
| APK SHA-256 | `07f4664e54a83d7e99fe64babd23ed82e1223ff13e3d65a06b1f628003ec923a` |
| 签名 | 与 vc2050 同一开发证书，SHA-256 `3761270a4764157f0e389014a9e5b800b05403bfddce0f4f7f8c039f6a53bdc7` |
| 真机 | 2602BRT18C 同签名覆盖安装 vc2050 → vc2051。设备 APK 哈希一致，原首次安装时间及数据目录保持，`MainActivity` 已在前台 |
| 验收状态 | 源码验证、构建、安装和启动已完成。vc2051 的真机计划交互仍待用户验收 |

命令、结果和源码绑定见[验证记录](verification.md)，剩余用户验收见[待验收台账](development-roadmap.md)。

## 训练页真机验收版 1.0.15 / vc2050（2026-11-17）

用户在真机确认「前臂镜头和分段切换都挺好的」，要求保存此版。验收构建包含首页与训练页的双向 3D 过渡、暂停阶段继承、地面投影延续、角度与肌群之间的固定画布淡入淡出，以及支撑／核心／腿部的分段控件和双侧前臂的近景构图。进出场时暂隐标签并恢复首页的原姿势与视角，训练页首次点击肌群切换可响应。

运行源码为 `feat/flare-plans` 上的 `5202caf508904f43aeb2b0940a778c0c37d8b917`，验收标签 `app-v1.0.15-build2050` 已同步远端，指向该运行源码。Android 包名为 `dev.mhgd.flare`，版本为 `1.0.15`，实际 `versionCode 2050`。本机归档位于主工作区 `output/release-checkpoints/app-v1.0.15-build2050/`，文件名为 `Flare-training-forearms-local-vc2050.apk`，大小 100,472,017 字节。

APK SHA-256 为 `d1627e5e61045e542634ce25f8f939b2a37fc57dcb248c2ae7ef462170697576`，归档包与手机上同签名覆盖安装后的 APK 均与之相同。静态分析无问题，21 项 Flutter 测试及 10 项场景测试通过。取景校验和浏览器点按、拖动、分组选择恢复通过。此记录的交付状态为 Android 本地真机验收。

## Android 会员 +30 真机购买验收（2026-11-12）

用户在 Android 真机用 Google Play 测试卡购买年卡，确认付费测试通过。首次付款返回时曾出现整屏黑屏，Flare 进程仍在运行。重开后界面恢复，设置页显示「会员有效」。黑屏原因待定位。月付实购、重装后恢复、到期回锁和 AI 额度仍待真机验收。

本机验收版为 `1.0.14+30`，Android 实际 `versionCode 2030`。APK 从 `cbdf14323f6f819b719b897bbd01996fe025bb29` 加上本检查点的 AI 对话底栏修复构建，沿用原签名覆盖安装。提示背景已铺满手势区，输入框下方的重复留白已移除。真机量得输入框到提示的间距从 117 像素降到 52 像素，相关 4 项测试及静态分析通过。

APK 文件名 `Flare-1.0.14-vc2030-ai-footer-spacing.apk`，大小 100,725,129 字节，SHA-256 `d9c405d55f45c72d0316b3d248160fb82316e19110b0d1d5873c398eede13b1f`。Play 内测版为 `1.0.14`、`versionCode 30`，来源是 `cbdf14323f6f819b719b897bbd01996fe025bb29`，早于本次底栏修复。

## +26用户认可检查点（2026-11-08，已合入master）

用户已验收手机当前1.0.12+26/arm64 vc2026，并明确同意推进main主线；仓库默认主线名称为master。按完整UI+249+SDK536b4c52整合版本合入，运行源码b96b570与手机APK哈希保持，后续批次以此为用户认可基线。此次只推进源码，不打tag、不发应用版本，不操作ios/main和PR127；此前详细包、签名与有限验证事实保留，未执行的细项不因主线合入自动销项。

[PR #133](https://github.com/mhgd3250905/3D-Body/pull/133) 已于2026-11-08 22:41:27（UTC+8）合入master，GitHub返回merged=true。合入前主线 `6a2d816a55735b267a9989a228bb90066ec32569`，PR头 `6ae79d317ad1f345544627f6843b3633a0d087e3`，合入检查点 `1effaf31a0930627f4595b2bda74e156052964c2`。APK运行源仍为 `b96b5705f8e1e0e5cfd57a0de95eedca6c39b564`；运行源至合入检查点仅7份Markdown文档变化，未重新出包或安装。后续纯文档收束提交不改变上述包/设备身份，源码、已安装包与发布观察继续分别记录。

## UI恢复整合+26（2026-11-08，已覆盖安装）

本地统一分支codex/hiplab-sdk080-restore-20261108 / b96b570恢复HipLab UI、249范围与滑动优化，同时保留SDK536b4c52和+25语音修订，源码版本1.0.12+26。分析及406项测试通过，4项已知SDK字体失败/1跳过；release arm64实际vc2026，93,193,873字节，SHA-256 `b0e577459accbf63272bca3e80aac855537ef0c985da2872820a2fbdb309c53e`，同一既有内测签名已从实际vc2025覆盖更新，设备APK哈希回读一致。首页及249动作库恢复已观察，停在首页；有限数据与设备验收边界保持。此分支是同时包含新版UI和SDK的整合基线，不能再次以不含UI的9d35b11单独出包覆盖用户的新版界面。原UI工作树及全部旧包保留；[来源记录](hiplab-sdk080-restoration-2026-11-08.md)。

## SDK v0.8.0 +25内测包（2026-11-08，已新装）

按Draft PR #132任务卡，从 `codex/sdk-v0.8.0-r1` 的指定提交 `9d35b1149c2af7282c33d2e533083a67cfd2726f` 构建 **1.0.12+25**，arm64 split实际versionCode **2025**；SDK四项固定 `536b4c52c0f665203e7feb82dfde4d76f4815ad8`、ugk_coach 0.8.0。沿用用户确认的既有私有配置，没有补出+24；完整构建、测试与安装证据见[本轮记录](sdk080-plus25-2026-11-08.md)。

最终APK92,493,055字节，SHA-256 `7dda42ab891bc6915c5fda11ae465f51e2c983068778e657db03368fd62c70d1`；证书SHA-256与用户指定的 `3761270a4764157f0e389014a9e5b800b05403bfddce0f4f7f8c039f6a53bdc7` 一致，v2/v3及16KiB ZIP/ELF检查通过。手机原Flare已被用户卸载，故本次为新装、被覆盖版本“无”，不能记录为从+24覆盖或旧数据/视频保留通过。用户允许USB安装后重试成功，安装APK哈希回读一致。

分析通过，326测试通过/1跳过/4项已知字体失败；基础真机启动、下载/断网重试、有限切换和三个俗称检索已观察。开场、中文第2组有录音/ASR证据；英文为沿用旧素材的“Set two”，目录动作名与自定义>10等细节未作完整验收。用户明确由其后续使用验收细节，按此收口。没有修改运行源码/SDK/Pose-Hub/iOS，未提交/推送/合master/tag/上传商店；旧台账保留原时点事实。

## 动作库滑动性能预览（2026-11-08，vc2034）

已备份旧包并同签名保留数据更新 **1.0.12 / profile vc2034**，用于滑动性能验收；源码仍1.0.12+22。缓存卡片行高、轻量海报及40张缺失封面补齐，同行等高保持。APK108,793,814字节，SHA-256 `c05e80dd67e1c3a5414afc44c362915fba4b09e9a201e20ac432f81cdb244935`；设备APK、源码指纹及新增封面打包哈希回读一致。28项定向测试与分析通过，真机有限滑动采样及限制见[本轮记录](library-scroll-performance-2026-11-08.md)。当前手机停在英文浅色动作库供用户体验，未将profile预览写成正式发版或完整性能验收；未提交/推送/合入/tag/发布。

## 卡片同行等高预览（2026-11-08，vc2031）

已从vc2030同签名保留数据更新 **1.0.12 / debug vc2031**，修复同行卡片因英文组次换行而底边不齐；每排按最高卡片等高，不同排仍自然增高。包168,016,831字节，SHA-256 `baf259bf20928648a6b1fdd1555689b021cc06f4979a2a294c8ec3a560528078`，安装回读一致。19项相关测试及分析通过，真机所指卡片均833px高，停在原英文浅色列表供复核；见[验证记录](verification.md)。源码仍1.0.12+22、SDK97eb66d和249范围保持，未改筛选设计、未提交/推送/合入/tag/发布。

## 249动作库手机预览（2026-11-08，vc2030）

当前手机已同签名保留数据更新 **1.0.12 / debug vc2030**：图3结构的App动作库、SDK媒体与详情、肌群预筛选及249动作库/AI范围。UI工作树已保留整合主项目f6f89da中既有SDK97eb66d/r2-v1接入，纠正vc2023–vc2028沿用旧UI基线的问题；源码沿用已有1.0.12+22，vc2030只是预览覆盖值。APK168,015,447字节，SHA-256 `656c23be9786f8f20fe6ce8cd2dd51d4fcc42f6416dfa6c1cb5b67d3473f6293`，设备安装哈希回读一致。

真机249列表/SDK详情/三角肌26项入口及返回有限观察通过，旧数据计数仍可见，最终停在动作库供用户查看。131相关测试通过/4原有SDK字号失败及本地化旧审计边界，见[详细记录](library249-ui-2026-11-08.md)。未修改SDK源码/HipLab/Pose-Hub/iOS，未提交/推送、合master、打tag或发布。

## 条目图标手机预览（2026-11-08，vc2028）

手机重连后已从 vc2027 同签名保留数据安装 **1.0.12 / debug vc2028**，包含本轮13类浅深条目图标及菜单速度分组。来源仍是 UI 工作区 1cd4dd2 加未提交改动；源码 pubspec 为1.0.12+21、SDK固定值不变，vc2028是预览构建覆盖值。APK为167,674,123字节，SHA-256 `b532607d0a6f65ba32f1d0e7e083cad3dce985f0454b6748348cf3600c01cb4f`；安装证书与旧包一致，设备 APK 哈希回读一致。

中文浅深菜单/设置及往返有限观察通过，原计划/本周训练计数可见；已恢复原浅色偏好，停在底部菜单供用户看效果，用户审美与完整设备验收仍待反馈。包和证据见[验证记录](verification.md)。未提交/推送、合主线、打tag、发布或改动SDK/Pose-Hub/iOS。

## 首页菜单手机预览（2026-11-08，vc2027）

首页改为左上单个对称三横线菜单，承接原右侧底部菜单功能；右按钮移除，标题仍居中。已从 vc2026 同签名保留数据更新 **1.0.12 / debug vc2027**，安装哈希核验一致；APK 167,650,779 字节，SHA-256 `011847654313806ee85d4fffd8b615a00d76be5628a6c3f8c53d04a50a5682b3`。来源仍为 1cd4dd2 加未提交 UI 修改，pubspec 仍 1.0.12+21，vc2027 仅为预览构建覆盖值。

真机已确认首页→底部菜单→计划→首页，原计划可见，停在首页供用户看效果。24 项相关回归、分析和 token 扫描及证据见[验证记录](verification.md)。未提交/推送、合 master、打 tag 或发布；未改 SDK/Pose-Hub/iOS，既有待验事项保持。

## 顶部 UI 手机预览（2026-11-08）

用户追加“更新到我app我看看吧”授权后，已从 debug vc2025 同签名保留数据安装 **1.0.12 / debug vc2026**，用于查看首页菜单胶囊与计划页浮动顶栏。来源为 UI 工作区 1cd4dd2 加未提交改动，源码 pubspec 仍 1.0.12+21 / SDK f7b8a8e；vc2026 是构建覆盖值，不是正式 +26 发行。包 SHA-256 `9923d30ad5da904f27ad5c4b0bc5765ac5e60819e8a0051fee278fac805b6b3e`，167,652,403 字节，安装后回读一致；证书仍为既有内测 `3761270a4764157f0e389014a9e5b800b05403bfddce0f4f7f8c039f6a53bdc7`。

首页/计划初始及滚动效果有限观察通过，原计划仍可见，手机已停在计划页供用户查看，观感验收待用户反馈。APK、旧包备份、源码指纹和设备回执只保存在 E 盘本地输出目录，详见[验证记录](verification.md)。没有卸载、清数据、商店发布、合主线、打 tag 或修改 SDK/Pose-Hub/iOS；既有 SDK 媒体/字体及 +22 动作/AI/离线待验范围保持。

## UI 验收调试包（2026-11-07，Draft #129 → #130 → #131）

源码版本仍 **1.0.12+21**、SDK 固定 **f7b8a8e**，没有合入 master 或发布。为本次真机验收，按顺序同签名保留数据从实际 vc2021 更新到 debug vc2023（r1）、vc2024（r2）、最终 **vc2025（r3）**；这些是构建参数覆盖的调试版本号，不能写作新的正式 +23/+24/+25 交付。原主目录仍是 sdk-r2-v1-hot-update / f6f89da，未改其源码或既有 +22 包。

最终 vc2025 / 1.0.12 APK 为 167,643,067 字节，SHA-256 `a8791f60d5a33cc351d81e4bbe9003910377347b75b9ae0687bea5d4ea02c5af`，安装后回拉一致；沿用已核对的内测证书 `3761270a4764157f0e389014a9e5b800b05403bfddce0f4f7f8c039f6a53bdc7`。未卸载/清数据，计划/记录保留的有限观察、原设置恢复及本地证据见 [本批验收记录](hiplab-ui-acceptance-2026-11-07.md)。r3 正式 SDK 动作库暂停及全局解码器边界尚未通过，不替代此前 +22 真机/离线/真实 AI 待验事项。未打 tag、发版、上传商店或操作 iOS / PR #127。

<a id="当前qa-v3--101221-主线保存2026-11-04"></a>

## 历史：QA v3 / 1.0.12+21 主线保存（2026-11-04）

产品源码检查点为 **`master 4b32607ed24c98af22ba4879909544729a3c3213`**，已合入 [PR #126](https://github.com/mhgd3250905/3D-Body/pull/126)。源码 `app/pubspec.yaml` 现为 **1.0.12+21**；四项 SDK 的 ref / lock resolved-ref 均为 **`f7b8a8e4853e9f50fc93888e1768ec1dbc75b588`**。这是本批问答 v3、用户所称 v0.7.2 内容的固定 SHA，本次不据此确认发行标签。lock 包版本仍为 `ugk_coach 0.8.0`、`ugk_coach_chat 0.1.0`、`ugk_coach_ui 0.4.0`、`ugk_trainer_runtime 0.1.0`。

App 继续使用 SDK 的 `CoachChatController` / `CoachChatPage`，配置仍是 `agentMode: CoachChatAgentMode.qaV2`、`aiTags: appAiTags`；入口枚举名不因 SDK 内部问答 v3 改名。没有 App 问答适配层。标签仍由 App 提供、未经人工审核，不扩大动作范围或安全验收；R17、七形象与现有媒体保持。

### 检查点与包分账

| 批次 | 产品源码 / SDK | 本阶段实际结果 |
| --- | --- | --- |
| +18 / QA071 | `f0ef5d6` / `9dd9316`，阶段保存 `293d23a` | 曾出包，实际 vc2018；324 过 / 5 失败 / 1 跳过，真实模型 3 段 10 轮有 2 轮未交付计划。用户后续确认手机装的是 +18；不是本次重新检查设备 |
| +19 | `a5247923fcd9256d2a6c4b78c1323f0ab4bacb2b` / `3e949ce` | pub get、analyze 通过；排除 test/live 的 46 文件测试为 325 过 / 4 失败，当时按停止条件未出 APK |
| +20 | `d416213ca7330f5e7130ec9c185b476a3cb18a3e` / `e7a1162` | 仅源码版本检查点；用户明确确认 Flare +20 从未出包，不能用其它 App 的 +20 包代替 |
| +21 / QA v3 | `4ea55a7db323145c0c952d3ae5974c9aea986074` / `f7b8a8e` | analyze 无问题；未过滤全量 325 过 / 4 失败 / 1 默认跳过。用户允许保留 4 项失败继续出测试包；arm64 APK 已交付，未安装 |
| 当前主线 | `4b32607ed24c98af22ba4879909544729a3c3213` | 与上述 +21 源码整树 diff 为空；切回 master、rebase origin/master 无冲突，pub get 成功且锁文件未变。没有新建另一份 APK |

当前全量仍有 ar / hi 浅深主题、1.5 倍字体的 4 项 SDK 播放器布局失败。用户原话“保留 4 项失败记录，继续出测试包”只允许本次交付，不代表全绿或验收通过。具体失败、命令与源适用性见[验证记录](verification.md)，远程安装及对话恢复/发送/重开验收见[实施路线](development-roadmap.md)。+18 的真实模型结果不能当作 +21 已跑真实模型。

### +21 已交付 APK 身份

以下是 2026-11-04 本会话实际出包回执的保存，不是本次文档收束重新读取产物或安装所得：

| 项目 | 已观察到的事实 |
| --- | --- |
| 产品源码 | `4ea55a7db323145c0c952d3ae5974c9aea986074`；与合入后的 `4b32607` 整树一致 |
| 交付目录 | `E:/AII-3D/3D-Sport-AI/deliveries/flare-qa-v3-f7b8a8e-21-20261104/`，含 `REPORT.md` |
| APK 文件 | `Flare-1.0.12-vc2021-arm64-v8a-release.apk`（上列目录内） |
| 包名 / 版本 | `dev.mhgd.flare` / **1.0.12 / 实际 versionCode 2021**；源码 build-number 21，经 arm64 分包映射为 2021，高于用户确认安装的 +18 / 2018 |
| 字节 / SHA-256 | 92,042,495 / `3eef96434d2651af55a5b08e13d6ffded7e203896cb455084216e5b06d65e25d` |
| 实际证书 SHA-256 | `3761270a4764157f0e389014a9e5b800b05403bfddce0f4f7f8c039f6a53bdc7`；用户确认沿用 +18 Flare 内测证书；v2/v3 验签通过 |
| 包内容 / 对齐 | 仅 arm64-v8a、0 MP4、211 WebP；249 份 AI 草稿标签入包与源一致；16 KiB ZIP 及 native ELF LOAD 对齐检查通过 |
| 验收 / 发布 | 交用户远程安装，**未安装、未清数据、未做真机验收**；无新 tag、商店上传或 iOS 操作 |

### 本次版本收束范围

收束基线是本会话已保存的 QA071 阶段 `293d23a9482c74e44344f57b3355800f07168b3c`，到产品检查点 `4b32607` 为 4 提交、4 路径（pubspec、lock、两份问答测试）。只对齐入口、版本/验证/待验台账、动作与资产说明，并纠正 pubspec 中落后的 SDK 注释；不改变依赖、构建号、测试或运行逻辑。本次未重跑 Flutter、构建或真实模型，也不操作 ios/main / PR #127。用户已授权保存提交及普通 push master；实际提交与远端结果以 Git 回执为准。

初始工作区完整状态干净；本次文档归本 Agent 与委派文档 Agent。原 3 份 stash（`98ec04e`、`ba7d24d`、`7c2cee8`）及未提交的旧 App 适配草稿继续保留，未应用、清理或覆盖。下方 +18、7eaccf7 / 2017 及更早记录均按原日期阅读。

## 历史：QA v2 / SDK 0.7.1 / +18 内测候选（2026-11-04）

从 `master a2af14a` 建立的 `codex/sdk-pin-v0.7.0` 继续接入 SDK `ugk_trainer-v0.7.1` / `9dd93163e9f355665e5c923f374c64f03bf65a86`，保留原SDK聊天页，仅开启qaV2并加载App持有的未审标签。构建号从此前内测17加1为18，arm64实际2018；本轮只出APK供用户远程安装，未做设备操作。当前真实对话及离线复现发现计划交付被拦，仍为Draft候选；[功能源码、测试、原文及最终包身份](coach-qa-v071-2026-11-04.md)。不合并、不打tag、不提交商店，已上架iOS版本不动。此前主线交付以下节为准。

## 历史：共享 SDK、UI 整合与 2017 内测包（原 2026-11-04 对齐）

本次整理绑定产品源码 **`master 7eaccf7cf87cf7468b9df838680dab9edf515d27`**。PR #124 的 UI 更新（至 `f501498`）与 PR #125 的 SDK 更新已在该主线源码中；本次只修改文档，后续文档提交不改变此产品源码身份。基线修复 `4f091acf7e557f125ef3527470f53485066ecb3c` 也已是该 HEAD 的祖先，旧“尚未合入”保留为当时交审记录。

### 更新整理

| 主题 / 提交 | 已核对的源码变化 |
| --- | --- |
| 基线修复 `4f091ac` | 10 月 24 日布局、流程与过时测试修复已纳入当前主线；原 361 项结果属于该阶段，不能直接算最新源全量复测 |
| 共享聊天 `1be728f` | 改由 `ugk_coach_chat` 的 `CoachChatController` / `CoachChatPage` 管理对话；App 保留生命周期、品牌、安全上下文、持久化与导航回调，移除原宿主会话/问题实现 |
| 动作库与媒体 `eb3b6e8` | 浏览、详情、媒体和训练入口统一使用 SDK；固定 211 项 scope，封面本地化为 WebP，视频按需获取、缓存及训练前预取；旧 `app/assets/drill_media/` 的 51 MP4 已从当前 Git/打包素材移除，历史包与制作来源保留 |
| 计划与执行 `d83f5b6`、`8f5dde5` | 计划解析覆盖原 Flare catalog ∪ SDK 共享 scope；Coach 和播放器共用节奏/SessionBuilder，接推荐换侧余量；完整 SDK 结果保存、相同 session 结果重试幂等、冲突拒绝 |
| UI `ea5cfcd` 至 `f501498` | 统一导航/底部操作、20pt 页面边距、r12 控件与 r16 表面；首页普通 Flare 标题、玻璃播放条及 8 段进度；多语阶段名所需双行高度稳定；计划/详情/设置/更多/安全/欢迎页统一；训练记录、16 周热图、里程碑与一次庆祝状态保存 |
| 计划封面 `195879b` | 从已删除的旧 JPG 回退路径改为 `assets/public_posters/<id>.webp`，计划卡和行封面统一 |
| 浅色与本地化 `1108d91`、`ec46b2c`、`3118372` | 14 语 UI 文案及选择器数量复数；浅色表面和页面转场去投影。历史大字号适配代码在主线中，本轮按用户要求不再进行大字号/小屏幕测试或修订 |
| 旧入口清理 `211cc7d` | 删除闲置 `TrainingTimerPage` / `PlanRunPage`、14 语中的 16 个专属字符串和仅覆盖旧入口的测试；iOS workflow 测试源码改查 SDK trainer，未据此记为 iOS 实机通过 |

### 依赖、目录与包身份

四项依赖的 git ref / resolved-ref 均为 **`693cbc02cdf284163409868e117e438515c6a8d8`**；对应发行标签 `ugk_trainer-v0.6.0`。实际 lock 包版本为 `ugk_coach 0.8.0`、`ugk_coach_chat 0.1.0`、`ugk_coach_ui 0.4.0`、`ugk_trainer_runtime 0.1.0`，不能把发行标签当成 runtime 包版本。宿主配置见 [App 使用说明](../README.md#ai-coach)。

公共交付目录为 `app-test-pack-r1`，219 条素材、`readyCount=219`；语义目录版本 0.3.0、142 项定义，来源 commit `1fdd117d8e29bb0efcc8c57cb23dc1d9dc7422dd`；浏览/Coach/训练授权范围为 211，排除 8 项 partial。三种数量含义不同。交付标记 **`releaseEligible=false` / `ready-test-unreviewed`**，素材就绪不等于动作 QA 或正式发布验收。

| 身份 | 事实与边界 |
| --- | --- |
| 源码版本 | `app/pubspec.yaml` 仍 **1.0.10+15**，没有因构建覆盖而修改 |
| 11 月 3 日最新内部包 | **1.0.12 / 实际 versionCode 2017**，产品源码 `7eaccf7`；`--split-per-abi` 的 arm64 将 build-number 17 映射为 2017，不能写成实际 +17 |
| 包文件（本机保留） | `output/releases/Flare-Master-7eaccf7-SDK060-1.0.12-vc2017-20261103-arm64.apk`；原会话记录 92,542,112 字节，SHA-256 `5FC5D4DC5FCA0D434EE1085D8665956E3476F6512D173ED703E691A2DF1A3517` |
| 原会话出包核对 | 仅 arm64-v8a、0 MP4、211 WebP；原内测签名、16 KiB ZIP 对齐通过。默认上传签名与原内测签名不同，不可直接混用；本次未读取密钥或重新验包 |
| 安装与验收 | **11 月 3 日仅出包、未安装**，用户安排真机验收；11 月 2 日旧 SDK 同源码包曾以 2017 保留数据安装，随后实际 +17 降级被系统拒绝，详见[历史设备记录](sdk-shared-experience-local-2026-11-02.md)。不把旧包启动观察算作最新包通过 |

包数据来自已恢复的原会话出包回执，本次未重新读取 APK、日志或私有配置。原会话完整产物引用为 `output/master-sdk060-package-20261103/receipt.json`；验证来源、过滤范围及本次文档检查见[验证记录](verification.md)，待办见[实施路线](development-roadmap.md)。无商店上传、公开部署或新发布。

### 保存与保留范围

文档收束基线采用旧台账明确记录的迁移检查点 `4b5f70dbdaf37fbec961822870fb4eedc29196dd`。到产品源码 HEAD 共 33 提交、437 路径；本次只对齐入口、台账及动作/资产说明，不改运行代码、SDK、R17 或媒体内容。初始工作区干净，后续只按明确文档路径提交并普通 push `origin/master`。

3 份原 stash 均保留，未应用：`98ec04e344c16a4353b04f20e407d4e5ab30c458`（SDK 验证段）、`ba7d24d34d9f73be510d4606f0e6f92eecf412c3`（UI 验证段）、`7c2cee83780df151a8b97d08470e5c95c6716760`（更早用户文档）。本地 `codex/ui-polish-local-e000d72` 的历史 integration/docs 提交保留，不记为当前主线或已执行的 iOS 验证；`feat/website-v2` 不纳入本次收束。

## 历史记录说明

以下记录按原日期保留；“当前”“尚未合入”、+16/51 媒体等均为当时状态，当前身份以上节为准。历史 L50/L52 有限用户认可不自动覆盖最新 SDK/UI 包。

## 迁移已合入、26 项基线修复单独待审（2026-10-24）

会话迁移 `4b5f70dbdaf37fbec961822870fb4eedc29196dd` 已经用户同意快进合入并推送 master，远端回读一致。其后从新 master 建立 `codex/fix-baseline-tests`，真实布局/文本/可见性问题修代码，过时测试按当前正确行为更新；全量 361 通过、0 失败、1 项原 opt-in 跳过，分析和锁文件检查通过。[独立修复与证据](baseline-fixes-2026-10-24.md)。修复分支尚未合入/推送。源码 +15、既有手机 +16/R17 身份、HipLab、release/1.0、原素材与个人数据保持，无新安装或发布。

## 历史：SDK conversation controller 交审候选（2026-10-24）

从 `master 63d3318` 建立 `codex/coach-conversation-controller`，锁定 coach 0.5.0 / trainer 0.2.3（`d7e0b8f`），UI 0.1.1 保持。删除旧会话/问题状态实现，分析无问题，全量 335 通过、26 项基线失败、1 项原 opt-in 跳过；与干净基线失败名单相同。按用户追加的基线等价标准已满足技术交审条件；尚未获准合入，未合入/推送/安装，`release/1.0` 保持。[迁移、验证与失败对照](coach-conversation-controller-2026-10-24.md)。源码版本和既有手机 +16/R17 身份保持。

## SDK 共用 UI 修复版主线接入（2026-10-24）

用户在候选 `e8ae7b5` 上追加授权：改锁 `ugk_coach-v0.4.2`、`ugk_trainer-v0.2.2`、`ugk_coach_ui-v0.1.1`（均为 `3302d62`），移除本机编码适配，分析/测试及一次 Android release 编译全过后直接合入并推送 `master`；`release/1.0` 不动。原两项 SDK 布局失败已由正式 tag 修复，153 项相关测试全过；[版本与证据](sdk-shared-ui-r2-2026-10-24.md)。App 源码版本仍 `1.0.10+15`，本轮没有手机安装或商店发布，原 +16/R17 及 L52 有限用户认可继续分列。

## SDK 共用聊天 UI 待审源码（2026-10-24）

候选分支 `codex/sdk-coach-ui-integration`，基线 `debf6a9`。`ugk_coach-v0.4.1`、`ugk_trainer-v0.2.1`、`ugk_coach_ui-v0.1.0` 正式 tag 已在 pubspec/lock 固定；界面来自 SDK，保留本 App 的白名单、门禁、同 Agent 多轮和持久化/训练回调。SDK 套路卡窄屏大字溢出仍待修复，候选未合入、未推送、未安装，暂不提高 App 版本；当前已安装 +16/R17、L52 有限认可和其它 QA 待办继续分列。[候选及验证详情](sdk-shared-ui-2026-10-24.md)。

## Liquid Glass Android 1.0.11+16 内测安装（2026-10-24）

用户要求将合并版打包并保留原数据安装。源码 `52ee561` 通过 `--build-name=1.0.11 --build-number=16` 构建 release 内测包，pubspec 保持 1.0.10+15；同签名从 +15 覆盖安装到 Android 16 / 2602BRT18C。APK 回读 SHA 一致、数据目录 / 首次安装时间保持、原有计划及设置仍在、基本冷启动通过；完整用户测试待反馈。包身份、SHA、605 份旧资源及安装证据见[内测记录](liquid-glass-android-test-2026-10-24.md)。L52 有限用户认可及 SDK 第 1 步 +15 的安装记录保留，不把本次安装记为完整设备或性能验收。

本阶段安装文档与证据按用户追加的 `cockpit-closeout` / 保存提交 push 要求归档；功能源码身份保持 `52ee561f411faefb47903376bcf66cf98f80e7b0`，后续文档提交不改变已安装包。源码、包及验收边界的对照见[阶段版本整理](liquid-glass-android-test-2026-10-24.md#阶段版本整理)。

## 历史阶段：Liquid Glass 源码合入（2026-10-24，安装前）

用户在网页预览后明确要求“推进合并吧”。样稿 `21bddc2` 与铺开源码 `1e7c3b056b8ef062ffe9939df4422366ee9e52d3` 已从 `4b7e733` 快进合入并推送 `master`，原 UI 分支保留；[源码指纹、26 张截图、109 项验证及合入记录](liquid-glass-rollout-2026-10-24.md)。该源码合入阶段包版本为 1.0.10+15，没有新 APK 或手机安装；后续 +16 交付见上文。SDK 第 1 步 +15 的安装事实及 L52 的有限用户验收仍分列，不扩大为本轮原生或长期 QA 通过。

## SDK 0.2.0 内测与合入授权（2026-10-23）

内测版本 **1.0.10+15**，SDK 固定 `8b60032c2f43fd8e91f8802c8f054a8ecb7cc110`（trainer 0.2.0 / coach 0.4.1）。开哥确认 b3777b4 后，本次继续完成新版接入，并明确授权先合入推送、优先推进第 2 步；执行证据及未测范围见[0.2 记录](sdk-trainer-020-2026-10-23.md)。旧包、素材与用户数据保留。

## 整计划 TrainerPlayer 源码检查点（2026-10-23）

分支 `codex/flarelab-sdk-agent-trainer` 按用户定案切换 SDK 整页播放器，源码 `1.0.10+14`，固定 SDK b8f5b82。详见[接入与验证](sdk-whole-plan-player-2026-10-23.md)。手机在此前设备检查时已保留数据安装 +13，本次未换包；下方 +13“未安装”为当时交付状态。新版 SDK、最终包与真机验收待办，未合入 master 或推送，未启动第 2 步。

## SDK 第 1 步对话结构追加（2026-10-23）

用户追加 SmartFit 对话结构参考，另存 **1.0.10+13**，SDK 固定提交保持；独立 ask_user 组件、浅深并排对照、测试与包证据见 [补充记录](sdk-step1-chat-smartfit-2026-10-23.md)。原 +12 包保留；两个批次均未记为已安装或用户验收。仍等待同意第 1 步合入，未启动第 2 步。

## SDK 第 1 步内测批次（2026-10-23）

分支 `codex/flarelab-sdk-agent-trainer`，版本 **1.0.10+12**，固定 SDK `b8f5b82`（coach 0.4.0 / trainer 0.1.7）。内测交付、功能对照、实际验证和待验边界见 [批次记录](sdk-step1-2026-10-23.md)。当前等待用户同意合入；不把分支构建记为已安装、已发布或用户认可。已认可安装版仍为 L52 / 1.0.9+11 / v42-R17。

## PR122 源码保存与安装版本分账（2026-10-20）

| 项目 | 当前事实与边界 |
| --- | --- |
| 最新功能源码 | PR #122 AI 定制已合入；远端合并 `d8e9a0a6047158687b8be72a6e5f486add95e7f5`，已审 head `298f1fa7818a2960aa6e799a6cd625825dbcb49d` |
| 主目录整合 | `e000a3fe86e64c4fb651049528d4baea3f9180e5`；保留原本地 PR 清理文档提交，无额外运行代码差异 |
| SDK / 依赖 | ugk_coach 0.1.2 / `26e32557058e582d3f1b2b7f722dfa53c2b16aa6`；intl 0.20.2；锁文件强制校验通过 |
| App 包版本 | `1.0.9+11` 保持；本次仅保存源码与文档，不新设 L53、标签或安装身份 |
| 已认可安装版 | L52 / 1.0.9+11 / v42-R17；产品源 `38f57e419df11e42e6d1c7ef7c71478650b588cf`，仍以 [L52 记录](l52-plan-skip-2026-10-17.md)为准 |
| 验证 | 最终已审源的35项 AI测试及4项独立检查通过；静态分析、锁文件检查通过。早先全量测试和 debug APK 仅绑定各自源版本，见[证据绑定](verification.md#pr122-复审与合入证据绑定2026-10-20) |
| 安装 / 发布 / QA | 本次未安装或发布；L52 初步认可不覆盖新增 AI 的设备/网络/用量验证，既有设备与长期 QA 保留 |

完整版本管理、阶段基线及合并事实见 [PR122 合入记录](pr122-ai-coach-integration-2026-10-20.md)。本轮文档保存提交以 Git 实际结果定位，不预填自身 SHA；原3份文档的绿幕补充和27项用户文件继续排除提交。下方各日期记录保持当时事实，不能据其旧“当前”描述替代本节源码/安装分账。

## Pose-Hub 迁移边界（2026-10-17）

动作生产已迁至 Pose-Hub `2a1b5ef7cd47cc375eea7c10f14f290e2f6ee4ee`；后续仅消费其发布版本，现有51媒体及 L52 / 1.0.9+11 / v42-R17 保存身份保持。本次清理不新增素材、设备或历史QA验收；迁移来源、保留范围及发布后接入计划见[迁移记录](../../docs/pose-hub-migration-2026-10-17.md)。下方历史验证、旧源码路径和绿幕补充继续保留原时点事实，清理检查以本次实际执行结果为准。

清理分支 `chore/move-drill-anim-to-pose-hub` 基于 `66067a6`：340个已迁文件移除，原工具README改迁移指针，保留工具以 `POSE_HUB_DIR` 读取外部checkout，文档链接固定迁移commit。51视频/封面及运行资产保持，App版本号不变；#121已关闭并指向Pose-Hub#1。验证前后无新增失败，详见[本次实测](../../docs/pose-hub-migration-2026-10-17.md#本次清理实测)。本地保存与远端推送分开记录；推送及新PR创建待用户同意。

## 历史：L52 保存身份与阶段收束（2026-10-17）

| 项目 | 当前事实 |
| --- | --- |
| App / 动作 | L52 / 1.0.9+11 / v42-R17；本次初步用户测试通过 |
| 产品源码 | `38f57e419df11e42e6d1c7ef7c71478650b588cf` |
| 已有本地标签 | `app-l52-v1.0.9-build11` 指向上述源码；本次收束不另建标签 |
| 安装与包 | [L52记录](l52-plan-skip-2026-10-17.md)：从L51同签名保留数据更新，版本code11，未作商店发布 |
| 用户确认 | 本会话“很好 验证通过”“我初步的测试就到这里”，并授权保存提交与文档对齐 |
| 验收边界 | 仅本次初步测试通过；完整原生交互、长期QA、iOS及设备矩阵仍待验收 |
| 后续基线 | App以L52另建批次；动作沿用已认可R17，L50与旧包/素材/个人数据保留 |

收束前HEAD为 `344d2c519c43a638ddc9ea63586dcc2ae21b0866`；本次仅对齐11份文档，实际保存提交由Git记录定位，不预填自身SHA。证据与source state见[验证记录](verification.md#l52-阶段收束证据绑定2026-10-17)。原有3份文档的20行绿幕改动及27项未跟踪文件保留并排除本次提交。

## L52 计划跳过修订（2026-10-17）

2026-10-17，用户确认“很好 验证通过”，并说明本次初步测试结束，授权保存提交及台账对齐。**当前保存版本为 L52 / 1.0.9+11 / v42-R17，本次初步用户测试通过；后续App改动以L52另建批次。** 跳过按顺序前进，末项后结束本轮，完成与跳过分列；12项相关测试、静态分析及Web/真机四次连续跳过检查通过。完整原生交互、长期QA、iOS及设备矩阵仍待验收。R17动作、L50认可记录、旧包/媒体与个人数据保留。见[L52记录](l52-plan-skip-2026-10-17.md)；下方L51及更早内容为历史阶段。

## 历史：2026-10-17 L51：计划页测试版已安装

L51 / 1.0.8+10 / v42-R17 已从L50同签名保留数据更新。源码版本提交 `a603c82`，修复来源 `bc2b148`；首页和计划页显示正常；随后用户有限测试指出连续跳过循环，已由L52修复。具名APK、SHA256、签名、420项资源保持及安装事实见[L51记录](l51-plans-test-2026-10-17.md)。L50/R17认可冻结保持；下方PR117仅源码记录为历史阶段。本轮本地保存，未作商店发布。

## 2026-10-17 PR117 源码合入

已按用户授权合入「计划」页并修复三项审核问题；41 项定向测试、静态分析、dist/离线Web构建及限定浏览器流程通过，见[合入记录](pr117-plans-integration-2026-10-17.md)。本轮没有新 APK 或设备更新，源码/预览与下方已认可的 L50/R17 安装包分开记录；原冻结标签及个人数据保持。

2026-10-17，用户确认“OK 测试通过 做好版本保存”。**L50 / 1.0.7+9 / v42-R17 已通过本次用户测试，作为当前认可版本保存；后续优化以R17为基线另建批次。** 旧冻结证据中的“待用户复核”保留其历史状态；完整设备矩阵、长期性能及此前未执行的QA不因本次反馈自动补记为通过。验收身份与冻结资产见[本次保存记录](l50-r17-acceptance-2026-10-17.md)。

## 历史：L50保存身份与阶段收束（2026-10-17）

| 项目 | 当前事实 |
| --- | --- |
| App / 动作 | L50 / 1.0.7+9 / v42-R17；用户本次测试通过 |
| 实现提交 | `b151b8d39440a126cf0a24d101e2b559bf460e3b` |
| 用户认可提交 | `65c28b4a26b1438e7ece7787d45ca6385623c447` |
| 固定标签 | `motion-v42-r17`、`app-l50-v1.0.7-build9` 指向实现；`accepted-l50-r17-20261017` 指向认可 |
| 包及设备事实 | [L50记录](l50-motion-v42-r17-2026-10-17.md)；Android同签名保留数据更新，未作商店发布 |
| 认可与后续边界 | [认可记录](l50-r17-acceptance-2026-10-17.md)；以R17另建批次，完整设备/长期QA仍待验收 |

本次文档收束基线为 `motion-v42-r15` / `d3e66e80e6b524483613598dbbe2ea148b7b0a98`，预检HEAD为上述认可提交，祖先关系已核对；阶段3提交/171路径。本次只修当前版本、认可状态、历史边界及证据绑定。原3项文档绿幕改动和27项用户未跟踪文件保留并排除提交。收束提交以Git实际结果定位，不预填自身SHA；验证适用性见[验证记录](verification.md#l50--r17-收束证据绑定2026-10-17)。下方按日期保留历史阶段身份，不覆盖本节当前事实。

## 2026-10-17 L50：R17循环起手修复

L50 / 1.0.7+9 / v42-R17已同签名保留数据安装。右肘起手回弯由最低164.07°修为176.74°–177.00°，对侧同步；原R16落手修复保持。动作标签`motion-v42-r17`、App标签`app-l50-v1.0.7-build9`用于本地保存，R15/R16及具名旧包保留。APK、校验与设备边界见[L50记录](l50-motion-v42-r17-2026-10-17.md)。R17已通过本次用户测试，未作外部发布。

## 2026-10-17 L49：R16 支撑肘修复已安装

历史交付：2026-10-17，当时交付为 **L49 / 1.0.6+8 / v42-R16**。按用户要求将R15接入App后，已另存修复93.7%–99.8%左支撑肘回弯及另一侧同源问题；首页、肌群详情、七形象、网页默认与启动剪影同步R16。手机已从L48同签名保留数据更新，首屏显示通过；用户对R16的观感、完整原生详情/七形象及长期QA仍待验收。原已认可R15、R14、旧包、51媒体和个人数据保留，后续改动另建批次。L48/R15接入后收到用户缺陷反馈，过程见[L48记录](l48-motion-v42-r15-2026-10-17.md)；当前包、哈希、安装和限制见[L49记录](l49-motion-v42-r16-2026-10-17.md)。

## 2026-10-17 独立动作 R15 已认可保存

用户确认“算了不用了现在已经很好了 R15这次模型优化 做好版本管理”。R15成为最新已认可独立动作，以 `motion-v42-r15` 定位；冻结两人体、胸髋倾斜和手臂衔接制作源、精选验证证据及本地备份，见[版本记录](../../docs/flare-v42-r15-release-2026-10-17.md)。R14及旧批次保留，后续以R15另建批次。用户取消的腿部上抬/横扫专项对比未完成，不记入本次优化。App安装身份仍为 **L47 / 1.0.4+6 / v42-R12**，本次未接入App或替换51视频。

## 2026-10-16 独立动作 R14 已认可保存

2026-10-16，独立托马斯动作 **Flare v42 / R14** 已获用户“目前最好的最新的优化版本”认可，已另存双臂平面优化及两人体，后续制作以R14为基线并另建批次。版本标签 `motion-v42-r14`，见[动作版本记录](../../docs/flare-v42-r14-release-2026-10-16.md)。App当前仍为 **L47 / 1.0.4+6 / v42-R12**；本次只保存独立动作，不改变App安装身份、51视频和个人数据。

## 2026-10-15 23:16 L47：自适应场景真机更新

用户已测试使用本版并要求保存；版本标识为 `app-l47-v1.0.4-build6`，实际提交可从该标签定位。新增51项制作源已独立本地归档，303源文件/51规格/13人体依赖及ZIP解包回读通过，逐项索引、媒体待取回状态和未来接入顺序见[本地归档与规划](../../docs/home-drills-51-plan-2026-10-15.md)；大包留E盘，不自动替换App视频。

当前交付 **L47 / 1.0.4+6 / v42-R12**，在主线 `e521969311188b296262b3384f8b30d667d61fc1` 的PR #116场景基础上仅提高包版本，离线Flutter Web与ARM64 APK已构建。具名包 `output/releases/Flare-L47-adaptive-v42-R12-20261015-arm64.apk` 为81,080,911字节，SHA256 `f1f01c622ff4ae7d1b09c7487650432f7690a826b51de1dd37f585725bfce313`；包名dev.mhgd.flare、API24+/target36，沿用原开发证书。408项实际打包源文件匹配，436项源asset保持。

已从L46按 `adb install -r` 更新Success，系统回读1.0.4/code6；firstInstallTime仍2026-10-08 17:53:04，lastUpdateTime为2026-10-15 23:16:58，已装APK远端SHA与具名包一致。冷启动Status ok/COLD 426ms、首页R12/深色主题/无HUD显示通过；426ms仅是Activity耗时。用户已测试使用L47，并要求保存本版；实测帧率/温度/续航、原生详情/七形象及长期QA仍待验收。完整交付见[L47记录](l47-performance-2026-10-15.md)、[精选清单](evidence/l47-20261015/manifest.json)。L46用户认可保留原范围，旧51视频/新51制作规格与商店包保持。

## 历史合并阶段：2026-10-15 L46后源码整合

#111/#112/#113/#115由依赖链收拢至master8050004；#116补修并合并为09610d38a41134cdb21de801e9c3f2bcde526735。新增51份制作候选和自适应场景源/bundle，已回读五项MERGED；精确head/target/merge及证据见[合并记录](../../docs/pr-batch-merge-2026-10-15.md)。该合并阶段没有生成新APK或更新手机/商店，当时手机仍L46 / 1.0.3+5 / R12；其后用户授权的L47构建安装见上方独立记录。

## 2026-10-15 21:34 L46 真机保留数据更新

用户连接的2602BRT18C / Android16已从L44/code2按同签名 `adb install -r` 更新为L46 / 1.0.3+5 / R12，安装Success、系统版本回读和冷启动首页显示通过。首次安装时间仍2026-10-08 17:53:04，更新时间21:34:18；没有卸载/clear。原已装APK备份及安装记录保存在 `output/l46-device-20261015/`，详见[L46真机补记](l46-motion-v42-2026-10-15.md#真机更新补记2026-10-15-2134)。当时手机身份更新为L46，现状见顶部L47记录；下方构建时“未安装/手机L44”为当时事实。用户随后反馈“我测试初步OK”，记为本轮动作展示的有限真机初验；完整设备/详情/全部形象/长期QA继续保留。

## 2026-10-15 L46：R12 接入 App 与网页展示

已纳入Git的精选证据见[证据清单](evidence/l46-20261015/manifest.json)、[软件构建摘要](evidence/l46-20261015/software-summary.json)、[App浏览器核对](evidence/l46-20261015/app-browser.json)、[网页核对](evidence/l46-20261015/web-browser.json)、[真机安装回执](evidence/l46-20261015/device-install.json)及[用户初验记录](evidence/l46-20261015/acceptance.json)。[真机首页](evidence/l46-20261015/native-home.png)、[浏览器详情](evidence/l46-20261015/app-detail.png)和[网页手机布局](evidence/l46-20261015/web-mobile.png)各保留原观察范围。完整output、构建备份、安装前旧APK和具名L46 APK留本机，不承诺fresh clone中存在；新环境按[motion-v42](motion-v42.md)重建。

用户在 PR #114 合并后明确授权将已认可优化更新到 App；该追加授权覆盖下方独立版本阶段“尚未接入”的历史边界。该阶段本地交付为 **L46 / 1.0.3+5 / v42-R12**，七种形象的首页和动作详情、网页内置默认与启动剪影同步。保留 0–9 教学记录及阶段，默认半速一圈 2.7 秒，同帧详情/交换返回保持；已有网页正式选择先独立备份再明确采用新动作。

本地试用 APK 为 `output/releases/Flare-L46-v42-R12-20261015-arm64.apk`，81,076,815 字节，SHA256 `708eb5207183217c8d179f9b4c2fbb40451f60f3629ef4efab40e5c1963d0f37`；包名 `dev.mhgd.flare`，API24+/target36，沿用 L44/L45 本地开发证书。两个通用 APK 输出与该具名包一致；场景 24 文件、媒体 105 文件、新剪影和署名共132项逐项打包回读一致。

离线 Flutter Web 与根 `dist` 已构建。旧离线 Web/通用 APK/原 `dist` 保存于 `output/v42-app-l46-20261015/build-before/`；旧具名包、v41/v38 与 R1–R12 成品保留。构建时未连接Android、L46尚未安装及手机L44为安装前历史状态，现已由上方21:34安装与用户初验记录覆盖；未更新商店或网站。当前软件验证、完整浏览器与限制见[L46记录](l46-motion-v42-2026-10-15.md)和[motion-v42](motion-v42.md)。本轮按用户授权保存R12接入源码/资产、复现入口、文档与软件/浏览器/安装证据，实际提交身份由Git与保存回执定位；不预填自身SHA。此前独立绿幕文档/工具、Air-Flare、图标不纳入本次提交，个人数据保持。

## 历史阶段：2026-10-15 Flare v42 / R12 独立动作版本认可

用户确认R12“至少已经没有明显问题”，授权整理分支和提交PR。动作来源为`fc91c7f4cf95b77db4f0d79c74ad865bedcc6f96`，命名版本`motion-v42-r12`；清单见[冻结身份](../../tools/motion-v42/releases/v42-r12.json)，完整12轮检查点和提交范围见[动作版本记录](../../docs/flare-v42-release-2026-10-15.md)。原试作收据保持历史状态，本条记录新增的有限观感认可。

本次管理对象为两人体的22骨/44轨/541帧独立动作版本，未提高App包版本。App仍L45 / 1.0.2+4 / v41，已知手机安装仍L44；现有51视频、原编辑器与个人数据保持。App默认动作接入、阶段语义映射、七形象与设备验证仍待后续安排；不能将此次认可扩展为完整动力学、全设备或素材QA通过。

## 2026-10-14 独立绿幕素材（App版本保持L45）

同日按用户要求完成[Google Drive备份](https://drive.google.com/drive/folders/1lgMm0HM9xg2hrppZIHk9bBOx1tcfFQ3I)：1080/720分别为51视频的独立标准ZIP，89,314,842与38,212,597字节，两包均从云端下载回读且SHA256一致。共享状态未改变。原120,280,962字节完整ZIP保留在本机，因接口100MiB上限未上传；视频未重新编码。云端ID、链接、SHA与恢复路径见[备份回执](../../docs/app51-greenscreen-drive-backup-2026-10-14.json)及[交付说明](../../docs/app51-greenscreen-2026-10-14.md#google-drive-备份2026-10-14)，不改下方历史阶段“本次未新增云盘”的事实。

用户确认需要当前App演示的绿幕派生，独立目录为 `output/app51-greenscreen-20261014/`。51项共12,696帧/423.2秒，另存1080与720/30fps绿幕MP4各51个及540PNG封面；复用透明原始主渲染帧及冻结构图，瑞士球使用已认可鞋向修正。没有重求解动作、换衣服或替换App视频；原媒体、94冻结包和用户文件保持。

102视频规格/时长/SHA与完整解码通过；5项代表性动作、10视频独立抠像抽查通过，青蓝高亮与器材保持。便携预览/配方/校验、实际证据及去溢色使用说明见[绿幕交付](../../docs/app51-greenscreen-2026-10-14.md)。源App清单和起始Git15cb459绑定于新批次plan，素材SHA由交付清单记录；本节不预填当前未保存提交身份。23ready/28待核对不销项，L45未安装及商店未发布状态保持。

## 2026-10-14 L45 七种形象与特效补修

用户授权补修并合并PR #110，App设置提供七种形象及保存切换；构建为1.0.2+4、v41。当前无连接设备，L45未安装，手机原L44记录保持。

APK：output/releases/Flare-L45-PR110-20261014-arm64.apk，75,901,782字节，SHA256 e490ee68b4573be5a95029e89da191e0c54e6b7b6eb9747c352964d42df9221a；包名dev.mhgd.flare，min24/target36，沿用开发签名。Android code4也为后续iOS留出大于原S4 build3的版本号；本次不创建IPA或发布商店。

28受影响Flutter测试、分析、场景校验、最终七角色浏览器切换/冷启动与减少动态详情淡出通过；124项APK资产SHA通过。完整证据及未验证项见[L45记录](pr110-l45-characters-2026-10-14.md)。

补修为 `5f31d18a643c6b141cf0f832e155aa5b766d2d02`，普通push到原来源分支；GitHub于北京时间10:49:52按固定head合并为 `2d46065544c8bb4b4055f7b9b36874352344a2d6`，合并前目标/base为 `f731881fe84c58189f9d6736286f0124a216a2df`。主目录master已安全fast-forward，产品源与验证候选无差异；当时HEAD/origin/master/远端实读均为2d46065。后续本回执仅文档保存，其自身SHA由Git记录定位，不改写原同步检查的head。

主目录443个Web文件与候选逐项SHA一致，两处通用APK输出与具名L45包一致；原Web/通用APK完整另存 `output/playwright/pr110-l45-20261014/build-before/`。21项用户未跟踪文件同步前后哈希保持，根dist原编辑器未重建。回执 `output/playwright/pr110-l45-20261014/main-sync-check.json` 绑定同步时的2d46065与候选5f31d18；此前L44包和所有冻结素材保留。L45尚未真机安装，Play/Apple或网站未发布。

旧草稿#106已按用户指令关闭（北京时间10:31:03），本地优化4ef5556、94库专项素材和原分支保持；不将关闭冒称合并。下方L44及更早条目均为历史身份。

### L45 阶段保存与文档收口

本次显式cockpit-closeout基线为 `f731881fe84c58189f9d6736286f0124a216a2df`，Preflight HEAD为 `18e7254ed68d57dc4640aa22849947456eded7bb`，已确认祖先关系；阶段6提交/56路径A8/M47/R1。只对齐已识别的当前入口、七形象/FX/共享画布与重建区别、PR状态、版本/包/安装、来源和验证记录；完整工作区初检只有21项用户未跟踪素材，全部保留。产品源、版本号1.0.2+4、原包/模型/媒体、根编辑器、P01/S4和个人数据保持。

当前仍为L45本地构建、手机已知安装L44，L45未安装。28项受影响测试已在18e7254复验，原5f31d18构建和限定浏览器证据因后续仅文档变化而复用；未重建新包、没有把QA/设备待办销项。证据绑定、15路径current/archive发现与检查结果见[本次收口验证](verification.md#l45-证据绑定与文档收口2026-10-14)。对齐修正及保存提交以 `docs: close out L45 character delivery and verification` 的实际Git身份定位；本节不预填自身SHA，普通push结果由实际回执核对。

## 2026-10-13 L44 形象切换与媒体升级

本轮按用户追加要求补修PR #109并升级本地App。补修保存为 `63d22d755d6b82568be5b2589a9c3bef1cdc771e`，普通push到原来源分支；GitHub于北京时间22:45:58按该固定head合并为 `f338b46a066419d99516a076a712a9ebc7107e99`。主目录master从 `4e7aaed3e1996758e39ea6e12fc1a571d6f5ab18` 安全fast-forward至合并提交，未reset/clean或删除来源分支。领口来源、修订与完整证据见 [L44记录](pr109-l44-upgrade-2026-10-13.md)。下方素材收口、L43及初次PR109试用记录均保留历史阶段范围。

主目录 `app/build/web` 的443文件与已验证候选逐项SHA一致；两个通用APK输出均为下表L44哈希，旧Web/通用APK完整保留在 `output/playwright/pr109-upgrade-20261013/build-before/`。原21项用户未跟踪文件前后SHA全部一致，主目录产品源码与验证候选无差异；合并后HEAD/origin/master/GitHub实际ref一致。同步回读见 `output/playwright/pr109-upgrade-20261013/main-sync-check.json`。此后回执文档提交的自身SHA由Git实际历史定位，不在提交内预填。

| 身份 | 当前事实 |
| --- | --- |
| 本地交付 | L44 / 1.0.1+2 / v41，App内保存卡通教练或训练人台；旧数据默认卡通教练 |
| 训练人台 | 原PR保留，加载collarfix-20261013派生；仅领口COLOR_0与原制作源肩颈内收恢复，22骨/44轨保持 |
| App媒体选版 | 现有51项映射至training-human-v2-library-footfix-20261013；51 MP4＋51封面，23ready/28review，旧媒体另存 |
| APK | output/releases/Flare-L44-PR109-20261013-arm64.apk，75,827,258字节，SHA256 `8771c82364bd92ee664c4888db67d5ae7309d4f54013cbb5f74d9afc55f420ef` |
| 包与签名 | dev.mhgd.flare / versionName1.0.1 / code2，API24+、target36，沿用Android Debug证书；开发签名本地包 |
| Android安装 | 22:24:07保留数据安装，首次安装时间及数据目录inode保持；形象切换同帧8.5秒、冷启动所选人体与限定视频抽查通过 |
| Web与保留 | 离线Web已构建；原L43/初次PR109 APK、旧媒体、94冻结包、根dist编辑器、个人数据、P01/S4保持。未上传商店或部署网站 |

本轮未把28项素材提示、51项全原生视频、长期性能/计时、iOS或用户最终观感验收标为完成。APK code2之后，原code1包不能通过普通 `adb install -r` 直接降级；切回原形象使用App设置，不卸载数据。

### L44 阶段保存与文档收口

用户在确认本轮更新后，明确要求使用cockpit-closeout记录版本并提交、普通push。本次收口基线为审核开始时实际master `4e7aaed3e1996758e39ea6e12fc1a571d6f5ab18`，Preflight HEAD为 `441dfa681c4bbf14c9ac3037d48bca086e93b558`；基线已验证存在且为HEAD祖先。阶段delta共6提交、178路径（A22/M155/R1）：入口文档4、App文档8、版本1、视频/封面102、署名1、场景bundle4、Flutter与多语源码37、场景源/模型5、回归2、导入工具1、媒体清单1、人体派生工具12。

| 检查点 | 完整Git身份及作用 |
| --- | --- |
| PR人体导出 | `1e701efc9c24d5862289e878f2666211d5a7dfaf`，原可选训练人体 |
| PR裆部平滑 | `9387d0003959f9ec6aa17120943f5bccea6dc702`，初次固定审核head |
| 初次真机试用 | `c553de2d3c3eaa3b9eeabaeaab91f805297b3764`，历史编译入口与验证工具补修 |
| L44实现 | `63d22d755d6b82568be5b2589a9c3bef1cdc771e`，保存的形象偏好、领口派生、51项媒体与完整来源 |
| PR109合并 | `f338b46a066419d99516a076a712a9ebc7107e99`，北京时间22:45:58按固定head合并 |
| 主目录交付回执 | `441dfa681c4bbf14c9ac3037d48bca086e93b558`，22:48:14保存并普通push；产品源与L44实现一致 |
| 本次文档保存 | 以本节所在后续Git提交及实际push回执定位自身SHA，不在同一提交内预填 |

收口scope为PR109/L44的行为、人物与媒体选版、包/安装身份、证据和版本记录；本次仅修正文档。原冻结模型清单和13源、94包/规格、App产品代码/模型/媒体及版本号、个人数据、旧编辑器、P01/S4保持。完整工作区初检为tracked/staged/unstaged/deleted/renamed均0，untracked21：Air-Flare原片1、用户图标PNG12、图标元数据JSON8，全部逐条保留、不读取内容、不暂存。已有检查回执的用户SHA证明只代表当时观察，本次不冒称重新读取这些用户素材。

已核对的current来源为根/App的README与AGENTS、version-ledger、verification、development-roadmap、pr109-l44-upgrade、asset-sources、motion-v41、drill-media，以及docs下training-human-v2、training-media-library、friendly-coach和固定模型JSON。L43与原素材“不替换App”段落标为archive/history；模型JSON的App接受当日元数据保持历史身份，当前App版本只以本台账为准。修改明确的旧外观/媒体/路线表述，补齐命令、来源时间和source state；复用适用性与本次文档检查见 [verification](verification.md#l44-证据绑定与文档收口2026-10-13)。

保存后仍为L44 / 1.0.1+2，不新增tag、APK/IPA、重渲、商店上传或网站部署，不结束Cockpit会话。下一步按用户安排验看新版效果，再核对28项素材QA、完整原生媒体、长期计时/设备和iOS；源码保存不自动完成这些验收。

## 2026-10-13 素材制作阶段收口

用户已明确认可瑞士球背伸鞋向修正版，并要求版本整理、保存提交及普通push；这条视觉认可限定于该修正版，不扩大为94项全部身体QA或App设备验收。阶段基线为`b842aa49d85b52332700a1210b9227c6ceaa5dcb`，收口前实现为`a636b705432414dc3bf329372167e8116370dcd0`，两者之间35路径A25/M10。当前checkout为主目录master，本轮文档收口另形成后续Git保存点，其SHA以提交历史和远端实读为准，不在同一提交里填写自身SHA。

| 身份 | 当前事实与权威来源 |
| --- | --- |
| 人体外观 | `training-human-v2`，已认可外观2.0.0；制作入口补丁2.0.1，13份固定源见模型清单，不增人体外观版本 |
| 原整批制作 | `1bd9a3748b436e7c602e5e3600fcbe66aded4a64`，保存回执`0105e75c7d879c54802e2f13dc644ba0b81a90ea`；94项/23,454帧/781.8秒，原生产、2项构图派生和首次便携包全部保留 |
| 鞋向修订 | `a636b705432414dc3bf329372167e8116370dcd0`，普通push后实读origin/master一致；修订规格结合原求解值/腕目标重放，不以spec单独冒称完整复现 |
| 当前素材选版 | `erectors-B-footfix-20261013`；`output/training-human-v2-library-footfix-20261013`，1930文件，1929条SHA/1776条相对链接回读通过；清单SHA`0c2555721a738ca7e3e120f18dd7c7bbf95ca2321873822f30c5f9e72a98fd43` |
| 内容状态 | 当前仍94项，每项1080母版/720手机版/540封面；56ready/38review，无失败或制作中。38是保存的数值/求解提示，不写成全QA通过；quadriceps-A新增接触边界提示保持原阈值 |
| App安装身份 | L43 / 1.0.0+1 / v41 / 原51视频；没有新APK/IPA、视频替换、远程发布或网站部署 |

本次处置与文档职责如下，未新增第二套版本系统：

| 路径 | 类别与处置 |
| --- | --- |
| README.md、AGENTS.md | 当前入口：记录鞋修已认可、当前选版与原包保留边界 |
| docs/training-human-v2.md | 当前契约：区分外观2.0.0与入口2.0.1；限定早期“未制作全片”的历史语境 |
| docs/training-media-library-2026-10-13.md、docs/erectors-B-footfix-2026-10-13.md | 制作/复现：区分原94冻结批次与后续鞋修选版，保留原始参数、特殊重放规则和限制 |
| tools/drill-anim/README.md | 工具入口：补当前鞋修规格及原目标表依赖，不修改冻结源、模板或成片 |
| app/docs/verification.md | 验证事实：记录本次包/模型/链接回读和必需检查；原解码、数值提示与手机尺寸实证保留 |
| app/docs/development-roadmap.md | 未完成项：本轮制作和鞋向验看完成；后续逐项选版、38提示核对及App/设备验收继续待安排 |
| app/docs/version-ledger.md | 版本边界：保存本表、阶段范围、Git实现与当前素材身份 |
| 各output原批次、便携包及package生成源 | 历史/生成内容：原样保留；不手改包内索引或SHA，不重写历史验收 |

本阶段目标是独立素材制作与当前选版保存；代码/媒体完整性符合此边界，身体QA的原有38项review继续作为未完成验收记录。后续接手先读README→本台账→verification/development-roadmap，再读人体标准与鞋修记录。原21项未跟踪的Air-Flare及图标候选不属于本阶段，保留且不暂存；个人正式动作/草稿、旧编辑器/原导出、历史模型和E盘制作现场不清理，3D-Wrist不触碰。媒体仍是本机E盘素材，Git只保存源码/固定规格/文档；本次不声称新增云盘或远端视频备份。没有新tag、App版本号或发布。

2026-10-13素材追加瑞士球背伸鞋向修正版，用户已明确认可；完整94项当前选用包为`output/training-human-v2-library-footfix-20261013`（1930文件，包清单SHA`0c2555721a738ca7e3e120f18dd7c7bbf95ca2321873822f30c5f9e72a98fd43`）。只选用该项新母版/手机版/封面，旧版与其它93项媒体及检查证据保留；人体标准、App L43/v41/51视频保持。制作/保真/鞋墙接触/完整解码与手机尺寸实播见[修正记录](../../docs/erectors-B-footfix-2026-10-13.md)。

更新于2026-10-13，当前本地交付为 **L43 上下半屏**，版本仍为 `1.0.0+1`，默认动作仍为v41。Play P01 AAB保留，不能按相同版本号判断内容相同。当前软件验证及限制见 [verification.md](verification.md)，实施/待验收见 [development-roadmap.md](development-roadmap.md)。路径相对于根项目 `E:\AII-3D\3D-Body`。

## 2026-10-13 原94项冻结素材与首次便携包（历史基线）

便携素材包已实际保存于 `output/training-human-v2-library-portable-20261013`：94母版＋94手机视频＋94封面及参数/证据，共1911文件。1910条SHA独立回读一致，1784条相对资源链接有效；包清单SHA256为 `64693fb473d7eeb461fa99199fa4547e22ca85d9f9831b8ce3988fb4f0135ddd`。手机版合计29,463,976字节，母版78,818,853字节。完整PNG与制作现场仍另存生产目录，未作为App资源或Git媒体上传。最终390×844浏览器实际播放与包回读证据见验证记录。

本轮制作代码、94项固定来源、人体入口补丁与文档共30路径保存为 `1bd9a3748b436e7c602e5e3600fcbe66aded4a64`，基线为 `b842aa49d85b52332700a1210b9227c6ceaa5dcb`。已普通push至origin/master，随后实际读取远端refs/heads/master与该提交一致；没有强推或新的App发布。视频和完整制作现场保存在上述E盘目录，不随此代码提交上传。此条是该保存点的后续回执，回执自身Git身份见提交历史。

用户明确要求本会话把所有既有演示另存重渲素材；94个冻结版本已全部成片，共23,454帧／781.8秒，组成60正式＋8办公室＋8久坐＋12托马斯（含左侧）＋5实际早期示范＋1正式Flare v41。第1项停止、Air-Flare用户原片及静态图标不纳入。母版1080²、手机版720²、封面540²，30fps H.264/yuv420p。制作流程83ready/11review_required；最终独立审计56ready/38review_required、failed/pending均0，成片完成不代表全部QA通过。具体来源、断点与验证范围见[统一素材库](../../docs/training-media-library-2026-10-13.md)。

人体清单当前制作入口补丁为2.0.1，修复旧sideplank-v7入口未启用profile；外观仍为已验收2.0.0。生产目录 `output/training-human-v2-library-final-20261013` 的 `audit-final/manifest.json` 和 `directory-manifest.json` 保存最终审计及当时完整目录快照，早期audit保留；94项独立整循环关节对照通过，骨矩阵逐帧最大差0来自producer记录。所选188个视频完整解码，审计另解码原2项构图的4个留存视频，共192个。托马斯2/10恒定构图派生位于 `output/training-human-v2-library-framing-20261013`，原动作/运镜/QA与成片保留，派生不另计动作。新增身体提示仅quadriceps-A的6/240帧4.02mm接触估计，超过4mm标准最多0.02mm，保持待核对。便携包与回读身份、代码保存回执见上文。本任务不是新App包，L43/v41/原51视频与个人数据保持。

## 2026-10-13 人体标准与托马斯版本整理

用户已观看第三轮预览并验收肩颈优化，指定 `training-human-v2` / `2.0.0` 为后续新训练动作、旧动作优化及安排重渲的统一人体标准。完整身份固定为原Snow派生GLB、灰色头、服装/骨架、肩颈权重与加载/求解管线的13份源SHA，见[人体标准](../../docs/training-human-v2.md)和[清单](https://github.com/mhgd3250905/3D-Pose-Hub/blob/2a1b5ef7cd47cc375eea7c10f14f290e2f6ee4ee/drill-anim/models/training-human-v2.json)。这不是新的App包编号，不创建L44，手机仍为L43 / 1.0.0+1 / v41 / 51视频。

本轮基线与原远端master为 `6fbf7a7050322ce2d138ed97a8745a06fac2b8cd`。主目录保持同一checkout，将隔离分支 `codex/thomas-reference-optimization` 的以下5个保存点快进吸收至 `4ef555624b95e1b39d6221efefa7d6bd7f692ba3`，28路径A23/M5，没有改写历史。近期14项PR合并收据与Git双亲/祖先再次一致，保留下一节原收据。

| 保存点 | 范围与身份 |
| --- | --- |
| `8b1fdc0` | 从PR106固定3d204原源接入12份spec；GitHub原PR仍OPEN/DRAFT |
| `c4d527d` | 按用户原素材修正髋/胸/支点及镜像，第一轮历史 |
| `0f2b8f2` | 按逐项反馈恢复已认可姿态，第一轮修复历史 |
| `e4201a6` | 第二轮直指/高亮/前方往返运镜/适度宽腿；肩颈被后续取代 |
| `4ef5556` | 第三轮肩颈修复与training-human-v2人体基准；10-13用户已验收 |

本节版本整理阶段原库75份＋独立托马斯12份＝87份spec；第1项停止，2–12加5左侧镜像为12个已验收预览。六项新profile预览700px/5fps共260帧，其他六变体复用原320帧；原视频/参数及全部历史输出保留。该整理阶段未制作高清全片；随后明确授权的94项重渲结果见上节。App正式选版/媒体替换仍另行安排，当前51项媒体未替换。

版本整理检查点为 `05fa9d22039abdfb35d5669917e749766bb27a3f`（`chore: close out accepted training human baseline`）。用户明确授权的普通 `git push origin master` 已成功，主线从6fbf7a7推进至该SHA；2026-10-13T00:18:41+08:00独立核对本地HEAD、origin/master及ls-remote的master完全相同，回执保存于 `output/stage-closeout-20261013/push-receipt.json`。其后仅补本台账实际回执，以 `docs: record training baseline push receipt` 定位，不改变人体/动作源；最终tip以Git master与远端一致性核对为准。证据/命令与跳过边界见[本次验证](verification.md#人体标准与托马斯版本整理验证2026-10-13)，下一步见[待安排台账](development-roadmap.md)。原21项用户未跟踪素材、旧GLB/导出/备份、网站现状与原包保留，不删除分支或发布新包。

## 2026-10-12 主线整合源码检查点

以下为截至6fbf7a7的历史收束事实；本节当时的“#106未纳主线/待确认”已由上节10-13的本地优化保存及用户验收取代，原GitHub PR状态与本地优化保存分别记录。

本轮将已审核制作源、两个网站和iOS工程整合到 `master`。以下是源码保存点，手机仍安装原L43；主线已含后续iOS恢复/布局补修，不把相同 `1.0.0+1` 写成手机已经更新，也不创建L44。Play P01和Apple S4 Build 3保留原包身份，未重新安装、上传或发布。

| 来源 / 范围 | 合入master的保存点 |
| --- | --- |
| feature/drill-anim 原制作工具 | `7666e82ac88ab74a37c7f40e5f72ad3d7bd46cbf`；Windows补修 `8a75ff30a9b2d6b8fcb684746555eab90aa4832a` |
| #94 官网 / #95 独立网页站 | `c522438e1507524047595cf2c5ef422fc12e9c50` / `e3385c69a7c44b53eb3f2748ad95da045f058499` |
| #96 办公椅 / #97–#104 八项办公室动作 | `80298ceccf58c958e557e1b45c44ddaf1ae2c6b6` / 最后一项 `6b704f34fd3bc51784ea52d4e1669f3742bfbe71` |
| ios/main 经 #107 整合 | `685f3ec41e16f6869124de35fbaa2b5c0eeddbec`；最终来源 `8196ce6d3179053827fad56b91469b3088fce242` |
| #105 八项久坐强化 | `b6b56efdb40938cef4bdff7d8d16291b8e40a495`；最终来源 `8fb8a6bff8d27b0f77c221d8f9f36af028e56b1f` |
| #108 五项最终修订归档 | `0f0698cd9498b02f0d9d160a3266de05b6b23dbe`；来源 `f0d53e9260c9b374cf86861c8309a115acb670df` |
| 整合收据 / sk新预览链接记录 | `7ffaa1e51d303963a5c858c815f0016c898d3f4c` / `51cd3d229acf5442e95b3bb491a36adeee3421fc` |

每个PR的固定来源、执行前目标及合并SHA见 [整合审核](../../docs/integration-pr-audit-2026-10-12.md)。PR #8 的 `ad72f1cc481080072526be918e48748dbec20794` 已被ios来源包含，GitHub在#107合并时将其标为MERGED；不再列为独立待合任务。上述完成项普通push，未删除design/backup等历史分支。

当前制作源75项（59原参数＋8办公室＋8久坐）；#108的五项是独立历史修订归档，不计入默认75项。App正式选版51项及v41保持，#106的12项仍Draft、未纳入主线。#108保留原QA和警告，不把归档核验写成当前引擎的新全量渲染。

媒体归档：原正式60项及历史素材已有[工具整合备份](https://drive.google.com/drive/folders/16ErhrmGbJMner-h0g9Tv7XNWJYoC1tXR)与[v1.0.0备份](https://drive.google.com/drive/folders/1nRi_L9WrysQzOt-zT9rZTlTO3Xx6uI4w)；鸟狗/游泳两项修复成片另在[新归档](https://drive.google.com/drive/folders/1fVkqMCuHn5AyurG1UrmOBbo-Vupf9L21)，ZIP回读SHA一致。mhgd来源机器的原8项成片仍待上传；[sk目录](https://drive.google.com/drive/folders/11HIEesP7B7sQ-67ED1OlQRdVhOJJLiuQ)已读到总览＋12GIF，只核对清单，未把预览当作成片验收。

本次文档收束基线为已记录的L43整合起点 `3a8955d14157a0ee8406cf640e00f40d68b4ae9f`，Preflight HEAD `51cd3d229acf5442e95b3bb491a36adeee3421fc`。收束提交以 `docs: close out master integration ledger and verification` 定位，不预填自身SHA；只对齐文档，不变更版本号、产品代码、资产、原包或#106姿态。验证及source state见 [本次收束验证](verification.md#主线整合文档收束2026-10-12)，剩余事项见 [实施路线](development-roadmap.md#主线整合后待安排事项2026-10-12)。

## 历史：2026-10-12 L38–L43 文档收束

当前功能/安装包仍为L43，本次只整理文档，不创建L44、不改包版本或产品代码。基线为用户要求先保存的L37 `8c8ea19d89c5a64a7b226e5239379cd974107c8c`；Preflight HEAD `6afb6fdea8fb35099d24364c6b252f3f052d93eb`（master），基线是祖先。阶段差异7提交/142路径记录（M40/A100/D1/R1），对应国际化/短名、渲染清晰度、知识展开和半屏详情；原L37视频/搜索/银色条目及个人资产保留。

| 阶段 | 已保存源码/记录 SHA | 成果 |
| --- | --- | --- |
| L38 | `2648cb8d260777805d1cf70cb56c411af5c8b654` | 14语离线国际化/字体/持久化 |
| L39 | `501d09977a67a47ce140be261cbcb27be9e9f94d` | 17肌群准确短名与窄屏显示 |
| L39安装记录 | `51b1e02028e32dd7264aaf65fa664228dae9594a` | 保留数据安装观察 |
| L40 | `e084268f6bf7dfc1d917cad8e410d5cb0ad7ce63` | 高密度3D与标签清晰度 |
| L41 | `5df32a3a2e3e15e975d134fc863d92897583cd15` | 无滚动条知识展开 |
| L42 | `0606a586dfa21f8204427a550432273ead36b702` | 同排版连续展开、阅读位置保持、去图标 |
| L43 | `6afb6fdea8fb35099d24364c6b252f3f052d93eb` | 两种详情模型上下1:1分区 |

本地文档收束检查点以 `docs: close out L38-L43 app delivery records` 定位。纠正App README的当前L41/运行L36、scene README的当前v38/裸肤study/旧密度，路线旧分区与安装下一步；入口合并重复版本说明，媒体说明明确历史范围，本地数据补语言偏好，字体清单明确本机留档。历史包/验证不改写成当前验收。

初检tracked/staged/unstaged为0；21项未跟踪内容归属已在阶段前记录：`Air-Flare/air-flare-demo.mp4` 1项、`app/assets/brand/` 12张PNG与8份imagegen元数据，不读取内容、不暂存。新改动全部为本Agent本轮文档修正，提交后保留这21项用户文件。完整Preflight、canonical映射、验证命令/source state与边界见[本次验证](verification.md#l38l43文档收束验证2026-10-12)。本轮分析/16定向测试通过，不重复构建/安装、不push/tag/发布，不结束Cockpit会话。

## 2026-10-12 L43：肌群详情上下半屏

顶部栏下可用内容改为上下1:1，覆盖动作与站立两种详情模型。Flutter上下Expanded与scene viewport遮挡均使用50%，共享画布不缩放重建；相机按上半区完整取景，默认模型显示高度缩小，下半区介绍空间增加。站立缩放/旋转、动作旋转禁缩放/平移、同帧交换/返回和L42连续知识展开保持。内容能放下时直接显示全文，无须展开。

源基线 `0606a586dfa21f8204427a550432273ead36b702`，本地检查点以 `feat(app): balance L43 muscle detail halves` 定位。具名包 `output/releases/Flare-v41-half-detail-L43-20261012-arm64.apk` 与通用APK一致，96,747,542字节，SHA-256 `b6b8ddd84b3a5efd54f63d8b66211228a84dfd0ac23a8b38c0621d514ee1703b`。包名dev.mhgd.flare/版本1.0.0+1/原Debug签名保持。Web/ARM64 release成功，[4资产核对](../../output/drill-media-20261012/L43-package-check.json)一致，L42/P01保留；未push/发布。

分析无问题，11项定向测试通过；新增320/390两尺寸两模型半屏、知识展开不改分区与同帧返回回归。14语两尺寸布局通过。[中文394实景](screenshots/2026-10-12-L43/README.md)与[记录](../../output/drill-media-20261012/L43-browser-ui-check.json)核对两模型inset372.5/舞台745，各半；站立缩放/拖动旋转有效，切回动作及返回首页暂停时刻保持，画布1182×2235/密度3不变；console错误/警告0。00:30:46保留数据安装，firstInstallTime保持；启动Status ok/UNKNOWN(0)/Wait3014ms，[安装回执](../../output/drill-media-20261012/L43-device-install.json)。用户自行手机验收，未操作手机UI。

## 历史：2026-10-12 L42：知识卡片连续展开

用户要求修正L41展开时字体与换行变化。预览与阅读层共享卡片构造、14px/1.55文字样式、10px/4px内边距、0.5px边框和12px圆角，文字宽度一致；原预览在阅读层显示时隐藏，避免字形叠加。仅卡片矩形/阴影渐变，340ms展开/240ms收起遵循减少动态；收起以实际末帧交还滚动位置，阅读位置双向保留。右侧两个图标移除，点文字/上方外部关闭和多語语义保留。3D舞台、协同卡和练习按钮固定。

源基线 `5df32a3a2e3e15e975d134fc863d92897583cd15`；本地检查点以 `feat(app): refine L42 continuous knowledge expansion` 定位。具名包 `output/releases/Flare-v41-continuous-knowledge-L42-20261012-arm64.apk` 与通用APK一致，96,747,542字节，SHA-256 `754090e2aefae0f14c1e4e925c0657c4069f0165a04a02c22246ad6dedd01d60`。包名dev.mhgd.flare/版本1.0.0+1/原Debug证书保持。Web/ARM64 release成功，[4资产核对](../../output/drill-media-20261012/L42-package-check.json)通过，L41/P01保持；未push/发布。

分析无问题、9项定向测试通过；实际字体14语两尺寸展开边界及固定按钮、320/390中间动画排版/阅读位置连续性及无图标通过。[中文394实景](screenshots/2026-10-12-L42/README.md)与[浏览器记录](../../output/drill-media-20261012/L42-browser-ui-check.json)确认文字宽度不变、外部关闭和footer/舞台/暂停时刻保持，console错误/警告0。00:17:33保留数据安装，firstInstallTime保持2026-10-08 17:53:04；启动Status ok/Wait3014ms/LaunchState UNKNOWN(0)。[安装回执](../../output/drill-media-20261012/L42-device-install.json)。按用户要求不操作手机UI，用户自行验收。

## 历史：2026-10-11 L41：知识卡片展开阅读

去掉肌群详细说明的常驻滚动条和桌面自动滚动条。实际溢出时点预览，从原卡片底边向上动画展开全文，展开340ms、收起240ms，遵循减少动态设置；文字、收起按钮或上方外部点击收起。展开全文14px/1.6行高，常规内容无需滚动，极长内容在卡内无条拖动。协同卡/练习按钮/iframe与暂停帧不改变，切肌群销毁旧阅读层。已有多语more/close用于语义与关闭，不引入新未翻译文案；L40三个视图清晰度保持。

源基线 `e084268f6bf7dfc1d917cad8e410d5cb0ad7ce63`，以 `feat(app): add L41 expandable muscle knowledge` 本地检查点定位。具名包 `output/releases/Flare-v41-expand-knowledge-L41-20261011-arm64.apk` 与通用APK一致，96,747,542字节，SHA-256 `3bff78ac35dd20cee52b80efa7525b30577ed0bb510dee90485f09d05b872bbf`。原Debug证书/包名dev.mhgd.flare/版本1.0.0+1保持；Web/ARM64 release成功，[4资产源/Web/APK核对](../../output/drill-media-20261011/L41-package-check.json)通过，L40/P01保留。未push/发布。

分析无问题、9项定向回归通过，其中14语言两尺寸真实字体下展开有界/固定按钮检查，320/390展开中间动画/超长全文/自然全文0滚动/关闭/外部关闭/换肌群、固定舞台和暂停帧通过。[最终实景](screenshots/2026-10-11-L41/README.md)及[浏览器记录](../../output/drill-media-20261011/L41-browser-ui-check.json)保留限定中文394实景，console错误/警告0。23:50:59保留数据安装，firstInstallTime保持，启动Status ok/Wait3016ms/LaunchState UNKNOWN；不声称冷启动速度。[安装回执](../../output/drill-media-20261011/L41-device-install.json)。用户自行验收，不操作手机UI。

## 历史：2026-10-11 L40：高密度屏幕清晰度

均衡渲染DPR上限由1.5提升为3，高清2提升为4，省电保持1；修正Flutter的battery/balanced名称映射为scene low/medium。标签4倍纹理保留，关闭多级缩小滤波造成的二次模糊；实际DPR仍不超过屏幕密度。三个3D视图共享同一画布：首页动作、详情动作与站立肌群模型。默认全身尺寸保持，站立缩放/拖动旋转保留，动作详情旋转/禁止缩放和平移保持。此轮没有修改人物、动画、机位/几何或训练媒体。

源基线 `51b1e02028e32dd7264aaf65fa664228dae9594a`，本地检查点以 `feat(app): sharpen L40 high-density rendering` 定位；未push/发布。具名包 `output/releases/Flare-v41-crisp-render-L40-20261011-arm64.apk` 与通用APK一致，96,747,542字节，SHA-256 `12b53b916f992b5905a1045bb6c80d785d27e519b1aae95271d7c7da3eb5f822`；包名/版本仍dev.mhgd.flare / 1.0.0+1，原Debug证书保持。离线Web与ARM64 release成功，[4资源源/Web/APK核对](../../output/drill-media-20261011/L40-package-check.json)通过，L39/P01原哈希保持。

Chrome DPR3.25、394×853同一暂停时刻/机位对照：画布591×1117→1182×2235；省电394×745、高清1280×2421，三个视图/缩放后均衡密度3保持。标签完整，站立默认全身、滚轮/双指放大/拖动旋转及切回原动作视角通过，console错误/警告0。密度单测、12缩略图机位/资源测试和scene v33/v38/v41契约通过。[实景](screenshots/2026-10-11-L40/README.md)与边界见验证记录。

23:22:18通过adb install -r保留数据安装手机，firstInstallTime保持2026-10-08 17:53:04；启动Status ok、COLD 428ms。[安装回执](../../output/drill-media-20261011/L40-device-install.json)。用户自行验收；未手机UI测试，不将浏览器手势与安装成功算作原生视觉/性能验收。像素数提升会增加GPU负担，真机FPS/温度/耗电仍待验收。

## 历史：2026-10-11 L39：多语言紧凑标签

在L38基线 `2648cb8d260777805d1cf70cb56c411af5c8b654` 上补齐14×17肌群短名。以常用准确称呼缩短窄标签，例如 Gluteus medius、Triceps、Traps & rhomboids；完整肌群名与组成仍在知识、搜索和无障碍保留。首页提示文字缩短并避让同步卡，阶段名最多两行，详情短屏为知识区保留至少40px。CTA使用短名完整显示，跳训练预填短名，完整名称仍可搜索。阿语两项术语及印尼语肩胛组合语义同时校正。规则见[compact-labels](compact-labels.md)。

本地检查点以 `feat(app): refine L39 compact localized labels` 定位，无push/标签/发布。具名开发包 `output/releases/Flare-v41-compact-labels-L39-20261011-arm64.apk` 与通用APK一致：96,747,542字节，SHA-256 `bdd84b36447102e3cc0a7c198bef41197bc3155f357c209df2bba58232c66511`。包名/版本仍 `dev.mhgd.flare` / `1.0.0+1`；原Debug证书SHA-256 `3761270a4764157f0e389014a9e5b800b05403bfddce0f4f7f8c039f6a53bdc7`。Web/ARM64 release构建通过，[包核对](../../output/drill-media-20261011/L39-package-check.json)36项资源源/Web/APK一致，旧L38及Play P01哈希保持。

分析无问题，12项定向回归通过，其中真实打包字体下14语言×320/390两宽度×17短名及8阶段名布局通过；结构/字体覆盖检查通过。[实景截图](screenshots/2026-10-11-L39/README.md)与[浏览器报告](../../output/drill-media-20261011/L39-browser-ui-check.json)保留英文390详情/CTA/独立滚动和俄语/阿语320实景。构建时手机未连接；随后23:04:32保留数据覆盖安装L39成功，firstInstallTime仍为2026-10-08 17:53:04；启动Status ok、TotalTime 350ms。用户自行验收，不将安装/启动记为功能验收。[安装回执](../../output/drill-media-20261011/L39-device-install.json)。

## 历史：2026-10-11 L38：离线国际化

L38 国际化支持简体/繁体中文、英语、西班牙语、葡萄牙语、法语、德语、意大利语、俄语、日语、韩语、阿拉伯语、印地语及印尼语。默认跟随系统，未支持语言回退英语；设置→语言可手动切换并持久化。270项界面文案与591项内容映射离线打包，覆盖17肌群、8阶段、51训练及6阶段18课；ID、训练剂量和已有记录保持。阿拉伯语RTL与韩文/阿拉伯文/天城文字体已接入，3D标签和读屏文字同步；长分段按钮文字缩放适配。

L37 已先保存为本地 master 提交 `8c8ea19d89c5a64a7b226e5239379cd974107c8c`（`feat(app): save L37 action media and muscle detail checkpoint`）。L38 在该基线上实现，本阶段本地检查点以 `feat(app): add L38 offline internationalization` 提交定位；未推送或发布。用户的 Air-Flare 和20项图标候选文件未纳入检查点，原文件保留。

具名包 `output/releases/Flare-v41-international-L38-20261011-arm64.apk` 构建时与通用APK一致，96,737,945字节，SHA-256 `0f71c0d2f86a93ba6d3cdaad24fa6ddd56dec6a07563cbd7ebc3e60f87ec983e`。包名/版本为 `dev.mhgd.flare` / `1.0.0+1`，原Debug证书SHA-256 `3761270a4764157f0e389014a9e5b800b05403bfddce0f4f7f8c039f6a53bdc7`。离线Web与ARM64 release构建通过；[包核对](../../output/drill-media-20261011/L38-package-check.json)22项内容/字体/场景及未改媒体清单源/Web/APK字节一致，4字体均在两端FontManifest声明。旧L37及Play P01原哈希保持。

全项目分析无问题，33项定向回归通过，scene构建及v33/v38/v41验证136案例通过。[资源检查](../../output/drill-media-20261011/L38-resource-check.json)14语言270界面/591内容键、占位符、数字token及字体字符覆盖通过。[浏览器记录](../../output/drill-media-20261011/L38-browser-ui-check.json)和边界见验证记录。翻译由GPT-6 Luna max完成，未经过母语者或医疗人员审核。L38已保留数据覆盖安装真机，用户自行验收、未iOS构建、未生产签名/商店提交。

2026-10-11后续：手机2602BRT18C连接后，`adb install -r` 成功，firstInstallTime仍为2026-10-08 17:53:04；冷启动指令Status ok、TotalTime 566ms。用户明确改为自行验收，已停止真机交互；不将安装/启动记作14语、视频、详情或长期计时验收。记录见 [安装回执](../../output/drill-media-20261011/L38-device-install.json)。

## 历史：2026-10-11 L37：肌群知识与双侧人台

首页Flare斜体字标配青绿细线/点及中文小副标，header仍44。详情标题与一句阶段作用固定，中间独立圆角柔背景知识区滚动；沿用17组已审核文字分两段，作用更亮半粗、知识12.5常规，切肌群回到滚动顶部。协同卡/footer固定，长标题用36px FittedBox，320×700采用紧凑卡片/48px按钮修复54px溢出。详情直立人台全图/小图均展示当前肌群双侧，动作演员与首页同步图仍按阶段左右侧。

构建当时源为master HEAD `96e1db00a6f1544d11ee12cc3502974034aace93`加工作树；该阶段现已保存为本地提交 `8c8ea19`。具名包 `output/releases/Flare-v41-muscle-knowledge-L37-20261011-arm64.apk`与通用APK相同，89,838,331字节，SHA-256 `6331414c1f073ed98c42f92e34a5079ee6fc191d32de771ea37559063dc8de00`。Web/ARM64 release构建及原Debug签名通过，包名/版本仍 `dev.mhgd.flare` / `1.0.0+1`，证书SHA-256 `3761270a4764157f0e389014a9e5b800b05403bfddce0f4f7f8c039f6a53bdc7`。[包核对](../../output/drill-media-20261011/L37-package-check.json)4项源/Web/APK一致，旧L36与Play P01哈希保持。

分析无问题，13项定向测试及scene构建/v33、v38、v41验证136案例通过。[真实GUI](../../output/drill-media-20261011/L37-browser-ui-check.json)390人台肱三头肌双臂粉色、演员单侧蓝色；390/552知识滚动20/17px时固定区域、736/801px舞台与暂停时刻保持，552深浅主题及320紧凑布局无溢出通过，console错误/警告0。CPU双侧检查不扩大为视觉验收，证据与边界见 [verification.md](verification.md)。L37构建时未安装/提交/push/发布；其后按用户要求保存本地提交8c8ea19，原生媒体/iOS/长期训练待验收；旧包、根目录dist与个人文件保留。

## 历史：2026-10-11 L36：界面精简与常驻搜索

包含L35常驻搜索、肌群名称预填与词/部位/场景联合检索。肌群详情去掉顶部阶段/暂停小字、拖动旋转提示及协助发力小标题，原header高度、舞台、底部卡片与按钮保持。首页标题为单行“Flare · 托马斯助手”，headingHeight仍44；同步phase-map卡宽180、视图高124（短高128/96），移除front/back视觉文字，保留两面含义的可访问标签。

源仍为master HEAD `96e1db00a6f1544d11ee12cc3502974034aace93`加未提交工作树。具名包 `output/releases/Flare-v41-lean-ui-L36-20261011-arm64.apk`与通用APK相同，89,772,795字节，SHA-256 `baac6c30a04be5e06404a265018e5b009ea8035896036716e463bd12620aea22`。Web/ARM64 release构建、原Debug签名及aapt2 `dev.mhgd.flare` / `1.0.0+1`通过；证书SHA-256仍 `3761270a4764157f0e389014a9e5b800b05403bfddce0f4f7f8c039f6a53bdc7`。旧L35/L34具名包保留。

全项目分析无问题，17项定向测试及scene构建/v33、v38、v41验证通过。[真实浏览器](../../output/drill-media-20261011/L36-browser-ui-check.json)390首页/详情精简、搜索预填/编辑/详情返回/场景切换及552清空/滚动常驻通过，console错误/警告均0。[包核对](../../output/drill-media-20261011/L36-package-check.json)场景入口/JS/CSS与未改媒体清单4项源/Web/APK一致，新具名/通用包相同，旧L35/L34哈希保持。验证边界见 [verification.md](verification.md)。L36未安装/提交/push/发布，原生媒体/iOS/长期训练待验收；Play P01、根目录dist与个人文件保留。

## 历史：2026-10-11 L35：常驻搜索与肌群名称预填

训练搜索框固定在标题下方常驻，去掉顶栏搜索/关闭开关与独立肌群标签。详情练习跳转预填肌群名称，按搜索词+部位+场景正常联合检索，不再保留隐藏groupId限制。编辑词或框内清除立即更新结果，切场景保留词，训练详情返回保留已编辑词，普通更多入口使用空词。有搜索词时不显示无关今日训练条目，store.todayIds保留；首页/模型与L34底部卡片/按钮布局保持。

源仍为master HEAD `96e1db00a6f1544d11ee12cc3502974034aace93`加未提交工作树，未提交、push或发布。具名包 `output/releases/Flare-v41-persistent-search-L35-20261011-arm64.apk`与通用APK已同步，89,772,795字节，SHA-256 `329e42b8898195e456a16ad5ceef1a0afff133047c277dc1810b652baa482c1e`。Web与ARM64 release构建、原Debug签名及aapt2 `dev.mhgd.flare` / `1.0.0+1`通过；证书SHA-256仍 `3761270a4764157f0e389014a9e5b800b05403bfddce0f4f7f8c039f6a53bdc7`。旧L34具名包保留原哈希。

全项目分析无问题，flow10+library4+muscle3共17项定向测试通过。L35独立浏览器验收尚未完成即继续L36，当前搜索浏览器结论见L36记录。L35未安装真机；旧包、Play P01、根目录dist与个人文件保留。

## 历史：2026-10-11 L34：协助发力卡片下对齐

协助发力整区移出标题/一句作用的纵向滚动区，固定在练习按钮上方，与按钮间距22px；标题和作用在上，中间保留弹性空间。协同卡片仍完整横滑，练习按钮固定，支撑/主力/左右等上方小字保持去除。精准训练、同帧返回与原媒体保持。

源仍为master HEAD `96e1db00a6f1544d11ee12cc3502974034aace93`加未提交工作树，未提交、push或发布。具名包 `output/releases/Flare-v41-muscle-footer-L34-20261011-arm64.apk`与通用APK已同步，89,903,867字节，SHA-256 `792ce4ae63ec097c2adfcb7226ee28a6e51267a1764c276525afea96b0e8d721`。包名/版本仍 `dev.mhgd.flare` / `1.0.0+1`；原Android Debug证书验证通过，SHA-256 `3761270a4764157f0e389014a9e5b800b05403bfddce0f4f7f8c039f6a53bdc7`。[L34包核对](../../output/drill-media-20261011/L34-package-check.json)通过，旧L33具名包保留原哈希。

分析无问题，3项针对卡区位置/横滑/返回的测试通过，历史30项保持自身范围、不相加。[实际浏览器](../../output/drill-media-20261011/L34-browser-ui-check.json)390/552宽卡片与footer间距均22px，横滑400px前后两者矩形一致；阶段12、暂停3.3秒及736/801px舞台保持，console错误0。L34未安装真机，原生媒体/iOS/长期训练待验收；旧包、Play P01、根目录dist与个人文件保留。媒体未改，L33资产证据只在原字节保持范围沿用。

## 历史：2026-10-11 L33：肌群详情与对应训练直达

肌群详情下半区去掉核心/主力/双侧小字及长知识/深层说明；肌群色条标题下保留当前阶段的一句作用，再展示完整协同肌群160px银色卡片横滑。练习按钮固定在独立滚动区域下方，直接进入该肌群精准训练列表，不再先弹场景选择。列表显示可清除肌群标签，场景/部位/搜索按AND筛选；切场景保留肌群，清标签保留部位，全部或冲突部位取消肌群。列表返回肌群保持选择、暂停时刻与模型。

源仍为master HEAD `96e1db00a6f1544d11ee12cc3502974034aace93`加未提交工作树，未提交、push或发布。具名包 `output/releases/Flare-v41-muscle-training-L33-20261011-arm64.apk` 与通用 `app/build/app/outputs/flutter-apk/app-release.apk`已同步，89,903,867字节，SHA-256 `21aa23ed9d52fab0a716f8d0364df834cc51ba898495b67a91184f393d03ad41`。包名/版本仍 `dev.mhgd.flare` / `1.0.0+1`；Android Debug开发证书SHA-256 `3761270a4764157f0e389014a9e5b800b05403bfddce0f4f7f8c039f6a53bdc7`验证通过。

全项目分析无问题，独立30项定向测试通过。[实际浏览器核对](../../output/drill-media-20261011/L33-browser-ui-check.json)与[最终包核对](../../output/drill-media-20261011/L33-delivery-check.json)全通过：390/552两尺寸精准筛选、卡片播放/暂停与同帧返回，协同卡横滑400px前后footer矩形相同，console错误0。aapt2确认 `dev.mhgd.flare`、versionCode 1/versionName 1.0.0，证书为原Debug。L33未安装真机，手机此前仅安装L29原型；iOS、51项原生媒体与长期训练仍待验收。旧L32/L31/L30、Play P01、根目录dist与个人文件保留，详细证据见 [verification.md](verification.md)。

## 历史：2026-10-11 L32：部位/场景联合筛选与子页居中标题

训练第一行直接提供全部部位/支撑/核心/腿部，第二行无器械/居家/健身房对应A/B/C，两维按AND筛选并叠加搜索，切换任一维保留另一维，今日训练独立保留。子页标题顶部居中，左右44px均衡留位；覆盖训练、路径、课程、测评、记录、设置与关于，系统许可页也居中。训练详情用固定顶部实际训练名，移除滚动大标题/磨砂叠条；肌群详情与计时页显示居中实际标题，阶段/暂停及组/侧/子动作信息保留，首页样式保持。

当前源仍为master `96e1db00a6f1544d11ee12cc3502974034aace93`加未提交工作树，未提交、push或发布。具名包 `output/releases/Flare-v41-body-scene-filters-L32-20261011-arm64.apk` 与通用 `app/build/app/outputs/flutter-apk/app-release.apk`一致，89,838,331字节，SHA-256 `7ddcc1ad44ac39cb16968931ef3c72279ac5e32281d98f8823bb389703ed5353`。包名/版本仍 `dev.mhgd.flare` / `1.0.0+1`，Android Debug开发证书SHA-256仍 `3761270a4764157f0e389014a9e5b800b05403bfddce0f4f7f8c039f6a53bdc7`。L32未安装真机，旧L31/L30及Play P01保留。

分析无问题，flow/timer/motion原20项与新增联合筛选/标题4项共24项通过；同子集的15项回归不重复相加。390×844浏览器已确认标题居中、两行筛选及核心+居家→无器械联合过滤。[子页浏览器核对](../../output/drill-media-20261011/L32-browser-ui-check.json)与[最终源/Web/APK核对](../../output/drill-media-20261011/L32-delivery-check.json)均通过；验证边界见 [verification.md](verification.md)。本轮未改场景/媒体资源，不重复场景验证；根目录dist与个人文件保留。

## 历史：2026-10-11 L31：训练卡片首帧与手机两列修复

手机短边<600或训练列表宽≤700时固定两列，手机横屏同样限制；桌面保留自适应。网格媒体取消Pressable缩放。点击后封面保留到实际首帧呈现，再用120ms淡出；减少动态时即时切换。素材封面对应48项1秒及 `deltoids-B`、`hip-abductors-B`、`rotator-cuff-B` 三项2秒，清单新增 `poster_time_seconds`，播放器先定位到该时刻、等seeked才ready，从封面相同姿态开始播放。视频/封面原字节保留。

当前源仍为master `96e1db00a6f1544d11ee12cc3502974034aace93`加未提交工作树，未创建L31提交/标签、未push或发布。具名包 `output/releases/Flare-v41-action-cards-L31-20261011-arm64.apk` 与通用 `app/build/app/outputs/flutter-apk/app-release.apk`相同，89,903,867字节，SHA-256 `1cae056b3ac59853ea4fa6916632d8e872d92a58797e3c681d9ba0d4362a0b62`。包名/版本仍 `dev.mhgd.flare` / `1.0.0+1`，Android Debug开发证书SHA-256仍 `3761270a4764157f0e389014a9e5b800b05403bfddce0f4f7f8c039f6a53bdc7`。

分析、定向25项测试、JS首帧/seek时序及51/51真实浏览器首帧检查通过；390×844、552×909与844×390横屏均两列，延迟加载期间封面保持、首帧后播放、单播放器互斥及暂停帧稳定通过，console error/warn均0，详见 [verification.md](verification.md)。[L31最终包核对](../../output/drill-media-20261011/L31-delivery-check.json)通过：102项原视频/封面保持，播放器3文件与清单在源/Web/APK一致，旧L30具名包保持。L31未安装真机，原生51项媒体与iOS仍待验收；旧L28、Play P01、根目录dist与个人数据保留。

## 历史：2026-10-11 L30：训练动作卡片

训练库、今日训练、课程与A/B/C选择中的图片统一换成51个视频的静态帧；点画面播放，再点暂停，全局只保留一个训练媒体。详情去掉视频时间轴与控制底栏，计时/计次页默认显示可收起示范，演示循环不自动计次。`deltoids-B`改名“半程土耳其起立（至高桥）”，原ID与剂量保留。来源、已知限制及接入见 [训练视频交付](drill-media-2026-10-11.md)、[媒体清单](../assets/data/drill-media-manifest.json) 和 [署名](../assets/licenses/Drill-media-ATTRIBUTION.md)。

当前源为master `96e1db00a6f1544d11ee12cc3502974034aace93`加未提交工作树，本轮未创建L30提交/标签、未push或发布。具名包 `output/releases/Flare-v41-action-cards-L30-20261011-arm64.apk` 与通用 `app/build/app/outputs/flutter-apk/app-release.apk` 相同，89,903,867字节，SHA-256 `e397f6b210bf700def573da63fabeceec1057d5ecc180f5d99256864111ca9ca`。包名/版本仍 `dev.mhgd.flare` / `1.0.0+1`；Android Debug开发证书SHA-256 `3761270a4764157f0e389014a9e5b800b05403bfddce0f4f7f8c039f6a53bdc7`，不是生产上传签名。

手机此前仅保留数据安装过L29旧控件原型，冷启动Status ok、849ms；未完成51项原生视频验收。手机现已被取走，L30未安装。浏览器51项媒体与互斥/详情/计次联动通过；定向36项测试、分析、场景验证及构建后烟雾证据见 [verification.md](verification.md)。[最终包核对](../../output/drill-media-20261011/final-delivery-check.json)全通过，51项视频/静态帧与源、APK、Web一致，旧L28及Play P01哈希保持；不扩大为真机验收。青绿图标、银色条目、根目录dist与个人数据保留。

## 历史：2026-10-11 L28：采用青绿色运动服 Flare 图标 B

用户选定新角度 B。当前源资源、通用/具名开发 APK 与离线 Flutter Web 已换用该图标，保留 L26 功能与银色肌群条目。34张品牌、Android、iOS和Web图标由同一选定原图导出；iOS仅同步资源，未进行Xcode构建。姿态来自用户的项目模型截图，imagegen调整图标人物、服装和光影；运行时人物、原服装、v41动画及加载剪影保持。

L28具名包 `output/releases/Flare-v41-teal-logo-20261011-arm64.apk` 与通用 `app/build/app/outputs/flutter-apk/app-release.apk` 相同，46,151,845字节，SHA-256 `c836a597ce7297dd09fb3c3e967595b6f26f31fbbde22b426651e5e37927624b`。使用既有 Android Debug 开发证书，包名/版本仍 `dev.mhgd.flare` / `1.0.0+1`；于12:07:18（北京时间）以 `adb install -r --no-streaming` 保留数据覆盖安装成功，初次启动Status ok、进程18394，定向错误日志为空。初次核对时手机PIN锁屏；用户随后解锁，于12:19补验桌面与应用信息页：青绿图标已生效，人物和两鞋完整未裁切。经桌面图标冷启动，原3D首页和同步人台正常显示，进程18954、按PID错误日志为空；该核对不扩大为完整设备或性能验收。

51项资源/包核对通过，41项既有场景、银色肌群图、加载/首页图片在新旧APK间逐字节一致；Web 7项HTTP资产与构建文件相同，浏览器加载无pageerror。图标与署名在源/APK/Web一致；记录 `output/releases/L28-teal-logo-delivery.json`，来源与导出见 [asset-sources.md](asset-sources.md)。旧图标/平台资源及通用L26包均独立备份。

用户确认真机效果并要求版本管理后，L28代码保存为 `3f0fda327a5e5716b89ba297447612148b542199`，标签 `app-l28-20261011` 指向同一提交。基线为L26提交 `632fdb673d50908083e9fb43440886f2e2ac5684`；保存34张生产图标、选定B原图与完整提示词、导出工具、署名、当前入口及验证文档，以及[真机桌面图标裁图](screenshots/2026-10-11/L28-home-icon.png)。用户于12:19补验后回复“可以了”，该确认适用于本次图标效果。初次保存仅在本地，随后用户明确授权文档收束及push；本次远端结果独立记在下方Git推送记录，不混同为商店发布。APK、完整本机检查报告、未选候选及原图参考继续留在E盘，Air-Flare用户素材不纳入提交。

Play P01 AAB仍为77,816,786字节，SHA-256 `9483f16054440cc7f76826f46f06befb3d141a6a0f6f2cb9dcaedb741e1d2119`，未替换。根目录dist原编辑器及个人数据保留。

## 历史：2026-10-11 L06–L26真机界面迭代

用户最终明确选择手机截图中的L26银色版：17张钛银金属人台摄影用于主力、其他参与及详情协同肌群条目，已接受此项外观。手机保持已安装的L26，源缩略图/清单及通用APK均恢复并核对为同一银色版；离线Flutter Web已同步回L26。L23卡片空间/平滑表现保持。本阶段代码、资源与入口文档归入10-11本地版本检查点，历史具名包保留。黄色L27仅作试制并构建，未安装到手机，其素材报告保留，不作为当前选择。

阶段基线 `812d948b49616d8edce20fd7ec46d70129e0fa27`；按用户版本整理要求，在master保存本地检查点，完整SHA由Git日志及临时交接回执定位，尚未push。L06统一由Flutter显示加载/错误/重试，用户确认双层图标消失；L07增加遮挡，L08调整首页3项重点肌群及局部收紧明暗。用户随后反馈空白首帧和底部闪动，L09补修。后续启动剪影、小卡、高亮与卡片/图文迭代的实际检查见 [验证记录](verification.md)；旧包、黄色试作和Play P01保留。

## 历史：PR7审核修复与交付（已合并）

已验证产品保存点 `d1c38860bdb64cf342b7ba221886cd085f2e52ae`，整合真实目标 `96cd9b125c52aeaada7dab0872258e67d662030d` 并解决冲突；详情连续投影、拖动中断、稳定画布、返回/重载已补修并完成定向验证。最终审核源 `b991aa316745fed22348df286938deccf218aea0` 已普通push到dev/hark；用户明确授权后于18:00:53（北京时间）合并为 `e42df21dbf4be273939ad9377d6f883ea9e75c95`。两者完整tree同为 `649b9f77189ec4830519825a1d730f54a638e088`，相对d1c3886产品目录差异0。主目录master快进并同步已验证Web/APK，当前包L05；初次candidate具名包保留，P01保持。审核、验证与真机限制见 [PR7审核](pr7-audit-2026-10-09.md)。

## 历史：PR6审核修复与交付（已合并）

原来源 `2b87db57a9589ba0fe92d6a0710506a36295d49c`，真实目标 `f1d526aba2fbfc7bebe10131e07d530beb1327b6`；隔离修复产品保存为 `4bc81b830f45279fbaa6631a269a590112f6ae96`，tree `3d35127c3fcb2ff13c2c56af1ce376a82901d840`。最终审核源 `d5c11e46bfdfd1c3e7dc87e71ffa851be3f9c843`，用户授权后17:05:14合并为 `aa3c726a66594c23cf66a1b4a7938366ea73dede`；两者完整tree同为 `213951ce7a2879366fafc4fe998db1b38354c365`。产品目录相对4bc81b8差异为0。App仍1.0.0+1/动作v41；当时主目录包为L04，Play P01保持。新机位交互、训练场景、知识与加载见 [PR6审核](pr6-audit-2026-10-09.md)。

隔离候选APK保留在 `E:/AII-3D/3D-Body-worktrees/pr-6-audit/output/releases/Flare-v41-PR6-candidate-20261009-arm64.apk`，同一包已同步到主目录L04及通用APK路径；字节/哈希均核对相等。隔离Web预览8858、直接场景8857是审核入口，主目录稳定App入口8820。末尾交付文档保存不改变已验证产品内容；文档提交完整SHA由Git定位。

## 历史：L41 身份快照（2026-10-11）

| 维度 | 当前值 | 判定依据与边界 |
| --- | --- | --- |
| Git 分支 / 源基线 | `master`；L40基线 `e084268f6bf7dfc1d917cad8e410d5cb0ad7ce63`；L41以本地提交 `feat(app): add L41 expandable muscle knowledge` 定位 | 本轮未push；下方12:52的L26/L28推送属于历史回执 |
| 当前本地产品 | L41展开阅读，无新增标签 | 无可见滚动条/原位动画全文；L40高清视图、14语/媒体保持 |
| 历史PR7合并检查点 | `e42df21dbf4be273939ad9377d6f883ea9e75c95` | 与最终审核源b991aa3完整tree同为 `649b9f77189ec4830519825a1d730f54a638e088`；PR7阶段已验证产品源d1c3886之后仅文档/截图 |
| 上一轮主分支交付保存点 | `96cd9b125c52aeaada7dab0872258e67d662030d` | PR6交付文档保存并push；本轮PR7真实目标。当前交付状态文档单独保存，不在提交内预填自身SHA |
| App 包版本 / Android 包名 | `1.0.0+1` / `dev.mhgd.flare` | `app/pubspec.yaml` 与 Android 源配置；`0.1.0+1` 仅属 Play 接入前历史版本 |
| 动作内容版本 | `v41` | 固定来源 `53d72b412840a942fefc818836b68ad2a2d7e0d1`；本轮没有另改动作、脸或衣物。v41 不等于 App 第 41 个发布版本 |
| 当前本地试用包 | 上方 L41，开发签名 APK | L41已保留数据覆盖安装并启动，用户自行验收。L28图标与L26银色条目认可属于历史范围 |
| Play 已上传包 | 下表 P01，上传密钥签名 AAB | 构建源 `92e459f54b620c6d72d2a920521e3e3a72b785e9`；是先前送审包，不等于本地最新产品 |
| 验收状态 | 定向软件验证通过；T01–T06 按路线继续 | 不把 APK 生成、文档提交或 Cockpit 检查点记成真机、教练或商店验收 |

## 代码与文档检查点

以下为已核对的 Git 提交事实，时间为北京时间。历史检查点保留原内容，不覆盖当前交付。

| 时间 / 检查点 | 完整提交 | 内容与状态 |
| --- | --- | --- |
| 10-09 09:04，PR2 合并 | `8537146d9168fdc95a86da802d7dabeeba64fbb4` | 全页面精简、深浅主题、穿衣详情及暂停/过关/跨午夜修正；历史整合 |
| 10-09 09:31，v41 保存 | `e27f4cd8ff7b6848de50da2377e76cb00542dabb` | 默认动作同步网页/App；保留原编辑器、个人正式选择、K、路线及备份 |
| 10-09 09:47，PR4 合并 | `bb94d849099d6a2985aa72c00373ce17d81a9993` | 51 套浅色训练图；源 `3b25f13075dcf4aa0bec918cdbf2947c5a8bb8a3`；历史包 L02 |
| 10-09 09:50，PR4 证据保存 | `b20bd33c4635c8d8a9c59990e2587036afc197e8` | PR4 文档与实景保存；产品内容同 PR4 合并，不是当前最新包 |
| 10-09 12:25，Play 包版本 | `92e459f54b620c6d72d2a920521e3e3a72b785e9` | 包版本升为 `1.0.0+1`，签名配置；AAB P01 的构建源，tree `513713c6e11227928d38759b03b45a7c751b8b2b` |
| 10-09 12:25，送审台账 | `6e99c05ed04fb426d84d88acd1f881ecc7c07ab5` | Play 封闭测试送审的当时记录 |
| 10-09 13:08，本轮接力基线 | `f87881ca29588b983f8c96126cbed4e8a514009a` | 已有 Play 文档对齐；#5/#3 整合前的主分支起点 |
| 10-09 13:24，PR5 审核修复源 | `4e434c29add93b9cf0a992090ba4dfc270b7f1d1` | 动效/交互；修复快速交换详情机位、主题销毁异常及原主分支 Web 倒数停 3 秒 |
| 10-09 13:35，PR5 合并 | `3fcf859b44f8b1b45736f5faaa8fff3cb82512ec` | GitHub 已 MERGED；完整 tree 与上述修复源同为 `eb853c24c5ea58b754753afd591c2ee3b5616c47` |
| 10-09 13:36，PR3 最终审核源 | `53d788bf3bf8817907453234136e6f1bb90f04a7` | 在已合并 PR5 基线上整合网页界面；修复全屏肌群键盘穿透、焦点与交错关闭背景锁 |
| 10-09 13:36，PR3 合并 | `f44f5922f8aaba76bbc82adfd6c618b4a06ce706` | GitHub 已 MERGED；与审核源完整 tree 相同，历史产品检查点 |
| 10-09 13:40，交付记录 | `1b94e9614dc5d1c035ecb056554c7e11015b0b07` | 主目录已同步并 push；仅文档，产品内容同 PR3 合并 |
| 10-09，版本台账收束 | `f1d526aba2fbfc7bebe10131e07d530beb1327b6` | PR5/PR3文档对齐并push，不改变当时产品 |
| 10-09，PR6审核修复 | `4bc81b830f45279fbaa6631a269a590112f6ae96` | 5项补修；定向36项测试、场景/v41、离线Web及APK构建通过 |
| 10-09，PR6最终审核源 | `d5c11e46bfdfd1c3e7dc87e71ffa851be3f9c843` | 修复源后仅12项文档/截图；普通push到dev/hark |
| 10-09 17:05，PR6合并 | `aa3c726a66594c23cf66a1b4a7938366ea73dede` | MERGED，完整tree与最终审核源相同；主目录快进同步及L04交付 |
| 10-09，PR6交付文档 | `96cd9b125c52aeaada7dab0872258e67d662030d` | PR6主目录交付状态保存并push；本轮PR7真实目标 |
| 10-09，PR7审核修复 | `d1c38860bdb64cf342b7ba221886cd085f2e52ae` | 固定舞台补修5项问题，分析/44项定向测试、场景/镜头/构图、离线Web/开发APK及实际浏览器通过 |
| 10-09，PR7最终审核源 | `b991aa316745fed22348df286938deccf218aea0` | 已验证产品后仅文档/截图；普通push到dev/hark |
| 10-09 18:00:53，PR7合并 | `e42df21dbf4be273939ad9377d6f883ea9e75c95` | MERGED，完整tree与最终审核源相同；主目录快进及L05/Web同步 |
| 10-11，L26界面保存点 | `632fdb673d50908083e9fb43440886f2e2ac5684` | 87路径；启动/肌群/卡片/银色图文迭代，定向软件与资产核对，详见验证记录 |
| 10-11，L28青绿图标保存点 | `3f0fda327a5e5716b89ba297447612148b542199` | 49路径；图标原图、34项导出、工具/来源/台账及真机裁图，标签app-l28-20261011 |
| 10-11 12:52，L28文档收束 | `f89db3fa3fa227071b0dfccafa2d6778a65a4413` | 3份文档修正；170个本地链接/既有验证正文及有限产品delta检查通过；普通push到master并远端核对成功 |
| 10-11，L37版本保存 | `8c8ea19d89c5a64a7b226e5239379cd974107c8c` | 用户要求先保存已有工作；L29–L37动作媒体/肌群界面与文档，本地master，未push |
| 10-11，L38国际化保存 | `2648cb8d260777805d1cf70cb56c411af5c8b654` | 14语言、字体、目录/3D文案、偏好及33项定向回归；本地保存，未push/发布 |

| 10-11，L39紧凑标签保存 | 以本地Git主题 `feat(app): refine L39 compact localized labels` 定位 | 14×17短名、窄屏布局、12定向回归/实景与包证据；未push/发布 |

| 10-11，L40高清渲染保存 | 以本地Git主题 `feat(app): sharpen L40 high-density rendering` 定位 | 画布密度与标签、三个视图/站立缩放手势；本地保存/安装，用户验收，未push |

| 10-11，L41展开阅读保存 | 本地Git主题 `feat(app): add L41 expandable muscle knowledge` | 无条全文动画、9定向测试/限定GUI及安装；未push/发布 |

[PR5 审核与回归](pr5-audit-2026-10-09.md)、[PR3 审核与回归](pr3-audit-2026-10-09.md) 保留源/目标、修复、实际操作及合并树证据。两项 PR 的 AI 审核、GitHub 实际合并与作者自报测试分别记录，不合并成“全仓全量通过”。10-09历史台账收束没有创建标签或空提交；10-11既有L28标签单独指向已保存的图标版本，本次closeout不另建标签。

## 安装包与本地预览

当前为L41；通用/具名包身份见上方L41记录，已保留数据安装并启动，用户自行验收。离线Web稳定预览为 `http://127.0.0.1:8820/`。下面L37及更早包的构建、进程与验收均为保留历史证据，不覆盖L38安装或原生播放验收。

L26具名包与通用APK一致；场景使用 `index-DBRgBX7q.js` / `index-1IjNUedj.css`，APK内JS与源构建SHA-256均为`80a439211f0f4d12582dab1d8b8fd40b15d5f065aebde77b70cbf0b09822f3f8`。17张银色肌群图片逐项核对包内哈希与摄影报告相同，共592,628字节，并按用户最终选择从同一APK恢复到源资产；L24图文/点击证据保留。手机进程17949及启动日志抽样无异常；没有安装黄色试作。交付/运行/选择记录为 `output/releases/L26-metal-muscle-image-items-delivery.json`、`L26-runtime-check.json`、`L26-silver-selection.json`。原L05–L25具名包与试作报告保留，Play包保持。

历史L07增加 Flutter 加载遮挡并取消交叉淡出，沿用 L06 的开发证书覆盖安装；当时具名包与通用 APK 一致，Web产物仍为L06，以下L06/L05核对不代表L07界面验收。

L06 从当前主目录构建，使用与手机原安装相同的开发证书重新签名后覆盖安装；证书 SHA-256 为 `3761270a4764157f0e389014a9e5b800b05403bfddce0f4f7f8c039f6a53bdc7`。具名包与通用 APK 字节/哈希一致；APK 内场景 HTML 与本次场景/Web 构建一致。当前离线 Web 也包含加载修复，下面 L05 的同步核对属于 10-09 交付事实。

L05沿用本机PR7审核已绑定source state的构建与签名证据，交付时重新核对主目录具名PR7/candidate/通用APK的字节/哈希相同，并核对282份Web文件的集合及逐文件SHA-256一致；P01核对原哈希保持相同。交付同步没有重建、上传或部署。证据保存在本机 `output/releases/PR7-delivery-check.json`。`build/`、`dist/`、`output/` 被 Git 忽略，仅 E 盘本机保存；远端代码不包含这些包，换机器需按来源构建。

| ID / 状态 | 来源、用途与根项目路径 | 字节 / SHA-256 |
| --- | --- | --- |
| L41 当前展开阅读 APK | L40基线e084268加本轮源码；`output/releases/Flare-v41-expand-knowledge-L41-20261011-arm64.apk`，通用APK相同；原Debug开发签名1.0.0+1，23:50:59保留数据安装，待用户验收 | 96,747,542；`3bff78ac35dd20cee52b80efa7525b30577ed0bb510dee90485f09d05b872bbf` |
| L40 历史高清渲染 APK | L39基线51b1e02加本轮源码；`output/releases/Flare-v41-crisp-render-L40-20261011-arm64.apk`，与通用APK相同，原Debug开发签名、1.0.0+1；23:22:18保留数据安装，待用户验收 | 96,747,542；`12b53b916f992b5905a1045bb6c80d785d27e519b1aae95271d7c7da3eb5f822` |
| L39 历史紧凑标签 APK | L38基线2648cb8加本轮源码；`output/releases/Flare-v41-compact-labels-L39-20261011-arm64.apk`，与通用APK相同；原Debug开发签名、1.0.0+1、arm64；23:04:32保留数据安装，启动350ms，待用户验收 | 96,747,542；`bdd84b36447102e3cc0a7c198bef41197bc3155f357c209df2bba58232c66511` |
| L38 历史国际化 APK | 本地2648cb8；`output/releases/Flare-v41-international-L38-20261011-arm64.apk`；已保留数据安装、用户自行验收 | 96,737,945；`0f71c0d2f86a93ba6d3cdaad24fa6ddd56dec6a07563cbd7ebc3e60f87ec983e` |
| L37 历史肌群知识 APK | HEAD 96e1db0加未提交工作树；`output/releases/Flare-v41-muscle-knowledge-L37-20261011-arm64.apk`，通用APK相同。Android Debug开发签名、1.0.0+1、arm64；未安装手机 | 89,838,331；`6331414c1f073ed98c42f92e34a5079ee6fc191d32de771ea37559063dc8de00` |
| L36 历史界面精简 APK | HEAD 96e1db0加当时工作树；`output/releases/Flare-v41-lean-ui-L36-20261011-arm64.apk`保留，通用路径现为L37。Android Debug开发签名、1.0.0+1、arm64；未安装手机 | 89,772,795；`baac6c30a04be5e06404a265018e5b009ea8035896036716e463bd12620aea22` |
| L35 历史常驻搜索 APK | HEAD 96e1db0加当时工作树；`output/releases/Flare-v41-persistent-search-L35-20261011-arm64.apk`保留，通用路径现为L37。Android Debug开发签名、1.0.0+1、arm64；未安装手机 | 89,772,795；`329e42b8898195e456a16ad5ceef1a0afff133047c277dc1810b652baa482c1e` |
| L34 历史协助发力下对齐 APK | HEAD 96e1db0加当时工作树；`output/releases/Flare-v41-muscle-footer-L34-20261011-arm64.apk`保留，通用路径现为L37。Android Debug开发签名、1.0.0+1、arm64；未安装手机 | 89,903,867；`792ce4ae63ec097c2adfcb7226ee28a6e51267a1764c276525afea96b0e8d721` |
| L33 历史肌群详情/训练直达 APK | HEAD 96e1db0加当时工作树；`output/releases/Flare-v41-muscle-training-L33-20261011-arm64.apk`保留，通用路径现为L34。Android Debug开发签名、1.0.0+1、arm64；未安装手机 | 89,903,867；`21aa23ed9d52fab0a716f8d0364df834cc51ba898495b67a91184f393d03ad41` |
| L32 历史部位/场景筛选与标题 APK | HEAD 96e1db0加当时工作树；`output/releases/Flare-v41-body-scene-filters-L32-20261011-arm64.apk`保留，通用路径现为L33。Android Debug开发签名、1.0.0+1、arm64；未安装手机 | 89,838,331；`7ddcc1ad44ac39cb16968931ef3c72279ac5e32281d98f8823bb389703ed5353` |
| L31 历史训练卡片首帧/两列 APK | HEAD 96e1db0加当时工作树；`output/releases/Flare-v41-action-cards-L31-20261011-arm64.apk`保留，通用路径现为L32。Android Debug开发签名、1.0.0+1、arm64；未安装手机 | 89,903,867；`1cae056b3ac59853ea4fa6916632d8e872d92a58797e3c681d9ba0d4362a0b62` |
| L30 历史训练动作卡片 APK | HEAD 96e1db0加当时工作树；`output/releases/Flare-v41-action-cards-L30-20261011-arm64.apk`保留，通用路径现为L31。Android Debug开发签名、1.0.0+1、arm64；未安装手机 | 89,903,867；`e397f6b210bf700def573da63fabeceec1057d5ecc180f5d99256864111ca9ca` |
| L28 历史青绿色Flare图标 APK | L26功能/银色条目加用户选定B图标；`output/releases/Flare-v41-teal-logo-20261011-arm64.apk`，当时与通用APK相同，通用路径现为L30。Android Debug开发签名、1.0.0+1、arm64；12:07:18保留数据安装，12:19桌面/应用信息图标与桌面启动实景核对通过 | 46,151,845；`c836a597ce7297dd09fb3c3e967595b6f26f31fbbde22b426651e5e37927624b` |
| L26 历史银色肌群图文 APK | 钛银金属/细拉丝与原色肌群，17图片；当时已保留数据安装并冷启动，用户接受银色条目外观；`output/releases/Flare-v41-metal-muscle-image-items-20261011-arm64.apk`。Android Debug开发签名、1.0.0+1、arm64；通用路径已由L28更新，银色条目在L28保持 | 45,615,269；`b1c83d7ccadcabbbaa60bf7fa1b145176ce72abdc161f83b31e40dae54a0ca98` |
| L25 历史米白肌群图文 APK | 截图专用米白哑光/柔光，17图片；用户反馈质感不足，最终采用L26；`output/releases/Flare-v41-ivory-muscle-image-items-20261011-arm64.apk`保留。Android Debug开发签名、1.0.0+1、arm64；通用路径由L26更新 | 45,443,237；`0e5e9ce330143f62904bc3cadf4d1e8d2c897f3f8bf5840c5116882c3a255e3c` |
| L24 历史肌群图文条目 APK | 17张灰色人台渲染图用于主力/次要/详情协同肌群条目；图文入口保留，摄影材质由L25调整；`output/releases/Flare-v41-muscle-image-items-20261011-arm64.apk`保留。Android Debug开发签名、1.0.0+1、arm64；通用路径由L25更新 | 45,426,853；`c3f67e3236284bfa3baed458a0d6024f84342b3c5fdca2b548603264331f7a1b` |
| L23 历史可见平滑卡片 APK | L22基础上保护完整卡片不穿地面、不出宿主可见舞台；场景修复保留在L24；`output/releases/Flare-v41-visible-smooth-muscle-cards-20261011-arm64.apk`保留。Android Debug开发签名、1.0.0+1、arm64；通用路径由L24更新 | 45,011,424；`52cbb97123ebaec10096e6bc08248c4f2f6c2ca7a18f2eeec067206164e30750` |
| L22 历史平滑卡片 APK | 取消淡入闪切，连续世界位置插值；圆点和细线、同侧卡片、双侧选择及身体避让保留；由L23补充边界保护；`output/releases/Flare-v41-smooth-adaptive-muscle-cards-20261011-arm64.apk`保留。Android Debug开发签名、1.0.0+1、arm64；当前通用路径为L28 | 45,011,424；`4d7c0ef74d5b484b2f7aef21d87289c4283ba75537d47d3d3fc708cc7b010b9a` |
| L21 历史同侧卡片 APK | 旋转挑选方便展示侧，同侧卡片和身体避让初版；由L22改为连续位置动画；`output/releases/Flare-v41-adaptive-muscle-cards-20261011-arm64.apk`保留。Android Debug开发签名、1.0.0+1、arm64；当前通用路径为L28 | 45,011,424；`4e517f888d68b1e8b011e1fa5a6d2228f3f2686b2c9e9de6f1da83dbddef993b` |
| L20 历史远距细线 APK | 圆点关闭身体深度遮挡，卡片移远并加入同色细引导线；后续L21–L23进一步修复；`output/releases/Flare-v41-guided-muscle-cards-20261011-arm64.apk`保留。Android Debug开发签名、1.0.0+1、arm64；当前通用路径为L28 | 45,011,424；`ef3f3cf5b0cc5fe9e4b24d284fd7aa3e82f1a5217cb91b76747d111af16b81d3` |
| L19 历史3D卡片 APK | 固定表面附近的3D卡片、自然深度；`output/releases/Flare-v41-world-muscle-cards-20261011-arm64.apk`保留，通用路径由L23更新。Android Debug开发签名、1.0.0+1、arm64；固定偏移规则由用户后续要求覆盖 | 45,003,232；`1b24ebef1af7925f5b847fdadb8ac956bc412acf6e178c7945612314fd087523` |
| L18 历史优先肌群 APK | 最多3项与人体图统一；`output/releases/Flare-v41-priority-muscle-markers-20261011-arm64.apk`保留，通用路径由L19更新。Android Debug开发签名、1.0.0+1、arm64；屏幕布局由L19真实3D卡片替代 | 45,007,328；`c71fdbf581b8b998a9ed4e2e8a979a93860924d6eb050a84a20be8f2530b0f42` |
| L17 历史主力圆点 APK | 812d948基线加此前修复，暂停展示全部主力肌群圆点及附近同色名称卡；`output/releases/Flare-v41-primary-muscle-markers-20261011-arm64.apk`保留，通用路径由L18更新。Android Debug开发签名、`1.0.0+1`、arm64；数量由L18精简 | 45,007,328；`8aef66f503e597b3499cf9397353265e6239b9cecfb33a43c1f2cdff42ebf293` |
| L16 历史近身气泡 APK | 812d948基线加L06–L15，短尖角气泡、局部身体避让与轻微景深；`output/releases/Flare-v41-close-bubble-cards-20261011-arm64.apk`保留，通用路径由L17更新。Android Debug开发签名、`1.0.0+1`、arm64；气泡及距离视觉效果由L17替代 | 45,007,328；`e3605e44fd31c95403e8b72f2fa2d922eed5a66b3d05d32d2c74741edf12b2ec` |
| L15 历史距离明暗 APK | 812d948基线加L06–L14，卡片按距离连续变色和缩放；`output/releases/Flare-v41-distance-tone-cards-20261011-arm64.apk`保留，通用路径由L16更新。Android Debug开发签名、`1.0.0+1`、arm64；距离明暗保留在L16，连线按用户要求替换为短尾气泡 | 45,007,328；`fc5d7a19e4d80a8f4f66508ee89a330a1129c8ee8140e63c4e9009693e607807` |
| L14 历史深度标签 APK | 812d948基线加L06–L13及单行肌群卡片/真实表面远近与遮挡提示；`output/releases/Flare-v41-depth-muscle-labels-20261011-arm64.apk`保留，通用路径由L15更新。Android Debug开发签名、`1.0.0+1`、arm64；表面定位保留在L15，视觉反馈按用户要求调整 | 45,007,328；`2277839faf3a741d28aae4c553f3931d20927b85ab5b70adeace6897551285a5` |
| L13 历史空间标签 APK | 812d948基线加L06–L12及暂停肌群标签/空间避让；`output/releases/Flare-v41-camera-facing-labels-20261011-arm64.apk`保留，通用路径由L14更新。Android Debug开发签名、`1.0.0+1`、arm64；空间避让保留在L14，卡片按用户反馈精简 | 45,003,232；`cbd5a043c85c94c804a637fcd8e75f3fdc2a4a91be0f1740c227d056a0fc58bd` |
| L12 历史平滑高亮 APK | 812d948基线加L06–L11及动作人物逐像素肌群柔边；`output/releases/Flare-v41-smooth-muscle-highlight-20261011-arm64.apk`保留，通用路径由L13更新。Android Debug开发签名、`1.0.0+1`、arm64；修复包含在L13中 | 44,999,136；`e4a5f33d877999f2d8645a1bebea696a3e80fbfa7f1ff5d695e5c0bde8ccbc3f` |
| L11 历史剪影启动 APK | 812d948基线加L06–L10及启动预加载/真实动作剪影；`output/releases/Flare-v41-silhouette-startup-20261011-arm64.apk`保留，通用路径由L12更新。Android Debug开发签名、`1.0.0+1`、arm64；修复包含在L12中 | 44,995,040；`86c735bb321ce179a6849327a79f2a9e2253881610d7c1e509c58494276abe38` |
| L10 历史高清全身小卡 APK | 812d948基线加L06–L09及详情小卡高清/全身构图修复；`output/releases/Flare-v41-sharp-fullbody-mini-20261011-arm64.apk`保留，通用路径由L11更新。Android Debug开发签名、`1.0.0+1`、arm64；修复包含在L11中 | 44,167,444；`e7b148ca3dc0f7994f8d0be71b68cae9e5c84f829c1ac61a54e6f30aa01ca0d3` |
| L09 历史首帧过渡 APK | 812d948基线加L06–L08及真实首帧/渐变揭幕修复；`output/releases/Flare-v41-smooth-reveal-20261011-arm64.apk` 保留，通用路径由L10更新。Android Debug开发签名、`1.0.0+1`、arm64；修复包含在L10中 | 44,167,444；`0888d70014170801dfbe21c4d608f638f72a8a511b6faa6987518b19df3ed442` |
| L08 历史肌群表现 APK | 812d948基线加加载修复及首页肌群表现；`output/releases/Flare-v41-muscle-emphasis-20261011-arm64.apk` 保留，通用路径由L09更新。Android Debug开发签名、`1.0.0+1`、arm64；肌群表现包含在L09中 | 44,167,444；`35a85bca6f3a1c0585df5afc57df74a11caeafc24212f11defb2d8c592c1e4b4` |
| L07 历史加载切换 APK | 812d948基线加双层加载/遮挡修复；`output/releases/Flare-v41-loading-transition-20261011-arm64.apk` 保留，通用路径由L08更新。Android Debug开发签名、`1.0.0+1`、arm64；加载切换修改包含在L08中 | 44,163,348；`ae032c55fabd874ac969626a059c9441933d853c94d009bc93e61a76bc23452a` |
| L06 历史加载修复 APK | 812d948 基线加双层加载修复；`output/releases/Flare-v41-loading-fix-20261011-arm64.apk` 保留，通用路径已由L07更新。Android Debug开发签名、`1.0.0+1`、arm64；用户已确认双图标消失，另反馈过渡需补修 | 44,163,348；`850b12f249fcc4dfce635fc8942354aca83ea409a87fc53cfaf5daf2ae2c9cfa` |
| L05 历史 PR7 APK | 已验证产品源d1c3886，后续文档/合并不改变产品；`output/releases/Flare-v41-PR7-20261009-arm64.apk`、`output/releases/Flare-v41-PR7-candidate-20261009-arm64.apk` 保留。通用路径已由L06更新。Android Debug开发签名、`1.0.0+1`；Flutter目标arm64，插件含其ABI | 44,115,257；`b87e654235683ea639e55031471217b7057e687a4ba79a5c34c85346ec1d51f6` |
| L04 历史 PR6 APK | 已验证产品源4bc81b8；`output/releases/Flare-v41-PR6-20261009-arm64.apk` 保留，原通用APK另备份在 `output/releases/before-pr7-20261009/app-release.apk`。开发签名、`1.0.0+1`；Flutter目标arm64，插件含其ABI | 44,114,581；`cb14cc10fc40f288fd692b7202e496dd644141390a32ef22577319593925ad7b` |
| L01 历史 PR5+PR3 APK | 已验证 tree `107d301bf6fa5edc83d27c06f1d10ffeed83ebb5`；`output/releases/Flare-v41-PR5-PR3-20261009-arm64.apk` 保留。通用路径已依次被L04/L05更新；另备份在 `output/releases/before-pr6-20261009/app-release.apk`。开发签名、`1.0.0+1`；Flutter目标arm64，插件含其ABI | 44,046,265；`00bddde38ab954068f85428e398a0de83f5e336f82cc09403e9f3a863468da86` |
| L02 历史 v41+PR4 APK | 已验证 tree `cbf81746bca8eb4146c0f99b7b3744db02cb89cf`；具名副本 `output/releases/Flare-v41-light-20261009-arm64.apk`。开发签名、当时 `0.1.0+1`；原通用路径后来被 L01 更新，不能再用通用路径定位旧包 | 44,045,329；`4040188f0c6dfad56e77afb7b99e6878bfefc51e0103e875ef66df5efeb7bfe5` |
| L03 历史 v41、PR4 前 APK | e27 保存点；`output/releases/Flare-v41-before-pr4-20261009-arm64.apk`。开发签名、当时 `0.1.0+1` | 42,836,141；`5c579985b1ed6b7db3ba988400bd2a3d88065e102f2cf83f12d883b6f430a9c7` |
| P01 已上传 Play 封闭测试 AAB | 构建源 `92e459f54b620c6d72d2a920521e3e3a72b785e9` 加本机 gitignored 签名材料；`app/build/app/outputs/bundle/release/app-release.aab`。上传密钥签名、`1.0.0+1`；本轮未替换或重传 | 77,816,786；`9483f16054440cc7f76826f46f06befb3d141a6a0f6f2cb9dcaedb741e1d2119` |

该 2026-10 历史批次的网页静态输出是 `dist/`，网页主入口为 `main-CIbWtwFq.js`。当期 Flutter Web 的 `app/build/web/` 曾生成 L41 展开阅读（保留L40高清渲染、多语言与双侧人台），保留L36精简/L35搜索及L34卡片/footer布局、L32联合筛选/标题、L31训练首帧/手机两列、L28青绿图标与L26银色条目，场景入口为 `index-C6GykFmW.js` / `index-D1CmUuBK.css`。稳定本地入口为App `http://127.0.0.1:8820/`、网页 `http://127.0.0.1:8810/`，服务须运行；App预览服务已补视频MIME与Range响应。8855/8856是先前审核预览，8857/8858为PR6隔离审核入口，8860为PR7隔离预览。PR7更新前Web/APK备份在 `output/releases/before-pr7-20261009/`，PR6更新前备份在 `output/releases/before-pr6-20261009/`，更早dist/Web/APK备份在 `output/releases/before-pr5-pr3-20261009/`；没有清理旧资产、个人数据或Air-Flare。

<a id="play-发布观察"></a>

## 历史：2026-10-09 Play 封闭测试观察

以下记录 2026-10-09 封闭测试送审时的 [外部观察](verification.md)。现行发布状态见本文顶部。

| 项目 | 当时已记录的事实 | 当时待补的证据 |
| --- | --- | --- |
| 应用与轨道 | `dev.mhgd.flare`「Flare托马斯全旋-3D动作分解」；Alpha 封闭测试上传 P01，178 国家/地区，测试者列表 Flare Closed Testers | 审核结果及测试分发状态 |
| 签名 | 当时上传密钥签名已验证；Play App Signing 随首个 AAB 注册。本机签名材料被 Git 忽略，缺材料时源配置回退 debug | 每个新包都实际核对签名，不能只看 `--release` 或文件名 |
| 送审 | 发布概览 15 项更改已送审，页面当时显示“正在审核中” | 新的带时间平台观察；没有新观察就保留“送审时”限定 |
| 商品与声明 | 当时完成 11 项应用内容声明、zh-CN 详情、7 张 475×844 截图、512 图标及 1024×500 大图；素材在 `output/store/` | 来源条款、真实设备截图及 T05 其余验收 |
| 隐私政策 | Worker `https://flare-privacy.294851575.workers.dev` 已在送审阶段部署；App/网页预览没有远程部署 | 隐私事实有变更时核对；本轮不部署 |
| 当时生产门槛 | 页面要求 ≥12 名测试者选择加入连续 14 天后申请正式版权限；加入地址 `https://play.google.com/apps/testing/dev.mhgd.flare` | 测试人数/时长及权限申请结果，后续操作时重新核对平台要求 |
| 当时本地修复与送审包差异 | P01构建在PR5/PR3/PR6/PR7整合前，不含Web计时、详情交换/旋转/连续构图、训练场景、知识、加载等后续修复 | 后续另行构建并核对新versionCode、签名、哈希与上传授权。当时保留 P01 |

## 验收与后续记账规则

T01 长期计时、T02 Android 真机/iOS 性能与手势、T03 内容/数据、T04 动作及图片限制、T05 商店审核，唯一待验收状态见 [实施路线](development-roadmap.md#待验收台账与下一轮顺序)。2026-10 的 Web 计时修复有 dart2js 与浏览器证据。当时的旧 `verify-official-poses.mjs` 两边同有 23 项基线失败，v41 定向检查通过。

以后记录一项版本成果时，同时填写日期、包版本/动作版本、完整源 SHA（或明确工作树状态）、必要时 tree、验证命令及适用范围、包路径/字节/哈希/实际签名、Git 保存与外部发布状态。通用输出路径会被下一次构建更新，历史包用具名副本和哈希定位。文档提交可复用前一次产品证据，但须证明有限 delta 不影响被验证内容；构建成功、提交、push、送审与正式验收分别记账。

此前PR5/PR3收束Preflight见 [版本台账收束记录](verification.md#2026-10-09-版本台账文档收束)，历史PR6交付见 [PR6审核](pr6-audit-2026-10-09.md)，历史PR7整合见 [PR7审核](pr7-audit-2026-10-09.md)。历史 L28 交付及 2026-10-11 的文档收束见 [验证记录](verification.md)。

## 2026-10-11 Git推送记录

预检时间12:48（北京时间）：git ls-remote返回远端master为 `812d948b49616d8edce20fd7ec46d70129e0fa27`，本地为master，origin对应 `https://github.com/mhgd3250905/3D-Body.git`。远端提交是本地HEAD祖先，待推送的既有版本为L26和L28；远端当时无 `app-l28-20261011`。用户已明确授权push，该预检单独保留，实际结果如下。

12:52实际执行 `git push --atomic origin HEAD:refs/heads/master refs/tags/app-l28-20261011:refs/tags/app-l28-20261011`，退出0：master从812d948正常快进至 `f89db3fa3fa227071b0dfccafa2d6778a65a4413`，同时新增原有L28标签，没有force或合并。随后 `git ls-remote` 独立核对远端master为同一完整SHA；标签对象为 `79d8d7d196a7a1c3cb3e9e141d86b02204f02139`，解引用提交为 `3f0fda327a5e5716b89ba297447612148b542199`。L26/L28及源资源已进入远端；APK、构建目录、签名及21项未跟踪用户/候选文件没有上传。

本段实际回执与验证补记另行保存为仅文档提交并普通push；该提交不预填自身SHA，由Git与最终远端核对定位。上传代码和标签不改变L28安装包、Play P01送审状态或T01–T05验收边界。

---

## 历史：iOS v1 候选（Mac，2026-10-10）

以下保留独立iOS分支的Mac产物及Apple状态历史。本轮2026-10-12已与L43和master80298ce整合，公共版本仍1.0.0+1，没有替换或重新上传S4包；代码取舍/验证及原生待验见 [整合审核](ios-main-integration-audit-2026-10-12.md)。本节中的本地候选指当时Mac产物，不是本轮Windows工作副本的构建。

| 字段 | 已核对结果 |
|---|---|
| 分支 / 基线 | `ios/main` / PR #8 `ad72f1cc481080072526be918e48748dbec20794`；用户授权后首次普通 push `cb6aabbcca4689ea5b66611db92943c8f6dbed49`，远端已核对；主目录 master 与原网页服务保留 |
| Apple 当前产品源 | `7ffa5e6c1d06ef78ee7ff537a3b18b3389793726`；S4 清理关于页旧版本和过期授权提示，完整署名保留；已上传、内部测试并绑定商店草稿 |
| 最新本地产品源 | 同为 `7ffa5e6c1d06ef78ee7ff537a3b18b3389793726`，Build 3；后续仅维护验证/发布文档，不重导出或改变获准 IPA |
| 应用身份 | `dev.mhgd.flare`，营销版本 `1.0.0`；当前 S4 Build 3，S2 Build 1 保留历史；Flare 托马斯，最低 iOS 15.0，仅 iPhone，竖屏及左右横屏 |
| C01 历史本机归档 | 源 `63e45e8`；215,767,270 字节、305 个普通文件，arm64；本机 `~/ios-release-artifacts/flare-v1-20261009/candidate/Flare-1.0.0-build1-unsigned.xcarchive` 与 `candidate-manifest.json` 保留 |
| C02 历史本机归档 | 源 `3a85bd9`；215,767,406 字节、305 个普通文件，arm64；本机 `~/ios-release-artifacts/flare-v1-20261009/candidate/Flare-1.0.0-build1-unsigned-r2.xcarchive` 与 `candidate-manifest-r2.json` 保留 |
| C03 未签名检查点 | 源 `83f0920`；`UNSIGNED_ARCHIVE_LOCAL_VALIDATED`；215,768,913 字节、305 个普通文件，arm64；本机 `~/ios-release-artifacts/flare-v1-20261009/candidate/Flare-1.0.0-build1-unsigned-r3.xcarchive` 保留 |
| S1 历史分发候选 | 源 `83f0920`；本机静态验包通过，但 Apple 上传前验证因 `assets/data/import_content.py` 未签名报 90035，未上传；50,095,200 字节，SHA-256 `cd280f67d66858f4f15570a426a048ab1a77e88ce9db7e0218b369ae6e8c861c`，原 IPA 与清单保留 |
| S2 历史 Apple 分发候选 | 源 `a4ef59f`，Apple Distribution；50,642,770 字节，SHA-256 `87d58c73f058ab6ef5f4fd4030af4b602bea65c93971c69db9978774cd40129f`；本机 `candidate/Flare-1.0.0-build1-app-store-S2.ipa`，Apple 上传前验证退出 0；用户分别授权精确上传与内部测试，已处理为 VALID，作为历史构建保留在内部组 |
| S3 历史本地候选 | 源 `b81026a`，`1.0.0 (2)`，Apple Distribution；50,089,766 字节，SHA-256 `e6d4a856302df2a30a5498ccfa0a0cd2bf08540c8f1f7376ce788fd04a0d09ba`；本机 `candidate/Flare-1.0.0-build2-app-store-S3.ipa`；10 项相关 UI 测试、analyze、签名与 Apple 验证通过，已被本地 S4 取代，未上传/分发 |
| S4 当前 Apple 候选 | 源 `7ffa5e6`，`1.0.0 (3)`，Apple Distribution；50,089,798 字节，SHA-256 `8cf1ec14b009dce4120edde85574ac732d2445128767bb41bd0d848c11b9493f`；本机 `candidate/Flare-1.0.0-build3-app-store-S4.ipa`；10 项 UI 测试、analyze、严格验签、Apple 验证和同源调试版关于页复查通过。用户精确授权后原文件上传，上传后哈希不变，已处理为 VALID / APP_STORE_ELIGIBLE；当前内部测试及商店草稿均使用 Build 3，真机待验 |
| 候选核查 | S2 严格深度验签、三个 arm64 执行文件、描述文件/实际证书/授权 Team、`get-task-allow=false` 及四份隐私清单通过；Flutter 资源 249 份，排除两个生成源码，245 份与 S1 哈希一致，资产清单与生成 MaterialIcons 字体变化。本机 `candidate-manifest-s2.json`、`s2-signing-checks.json` 与 `s2-asset-comparison.json` 留证 |
| S3 补充核查 | 同样的签名、证书/描述文件绑定、三个 arm64 执行文件与隐私检查通过；四份隐私清单与 S2 字节一致，249 份 Flutter 资源中 248 份哈希相同，仅 MaterialIcons 改为构建生成子集，源码 28 种图标所需字形全部存在；本机 S3 manifest、signing/asset/icon/Apple validation 记录留证 |
| 截图 | 四种 iPhone 模拟器、两主题、五页面，共 40 张；来自 `63e45e8` 就绪页面，后续加载与系统动效修复另以原生流程/录像核对，默认动效下的就绪页面素材继续复用；PNG 原件/无透明 JPEG及本机 `screenshot-manifest.json` 不入 Git |
| Apple 状态 | [Flare 托马斯 App](https://appstoreconnect.apple.com/apps/6821186142/distribution/info) 为 `1.0.0`、准备提交；既有文案/分类/网址、10 张 COMPLETE 截图和审核/供应配置保留。S4 VALID、APP_STORE_ELIGIBLE，草稿重新加载仍绑定 Build 3；原内部组“Flare iOS v1”仅 1 名指定账号，保留 S2 与 S4 两个构建，自动分发关闭、S4 正在测试、账号已邀请。构建通知允许，邮件送达及真实安装未确认；正式提审未执行 |
| 验收边界 | 初始 96 项、83f0920 的 60 项相关 UI/原生减弱动效、S2 的 6 项内容测试及 S3/S4 各 10 项相关 UI 测试分别留证；S2/S3/S4 analyze、签名与 Apple 验证通过，未重跑全套原生流程。S4 同源调试版关于页复查通过、偏好保留；公开政策修订已部署。用户要求等其回来连接 iPhone 后继续内部邀请接受/安装、真机、最终合规及审核 |
| 公开隐私页 | 现有 [flare-privacy](https://flare-privacy.294851575.workers.dev/) 已按单独授权更新为 2026-10-10 文案；生产模块 3,060 字节、SHA-256 `efa675a77737fc1380426a3721de65567e5ad9d77128759b102c02697c4721f0`，公开 HTML 2,805 字节、SHA-256 `1ddfc8ca7bb23d70d92dcb2098aac6181cf58c1b10ba832bc3c8b0e2180c9306`，均与批准文件一致；联系段落及现有配置保留 |
| 合规复核草稿 | [26 个年龄字段及版权/隐私/医疗设备提案](ios-compliance-v1-draft.md)已在本机准备；四类实际对话框只读核对后关闭，未保存或发布。补入健康健美分类所需的受监管医疗设备声明；现有 App 页面为非交易商状态，ICP 未见已保存号，最终声明和适用地区许可仍待复核 |

详细命令和设备证据见 [iOS 验证](ios-verification-2026-10-10.md)，逐项结果见 [iOS 执行台账](ios-plan-2026-10-09.md)，可审阅的描述、隐私与截图说明见 [商店材料](ios-app-store-v1.md)。注册、签名、App 创建、普通 push、精确 S2 上传/内部测试及新增商店字段保存分别来自用户明确授权；S1 验证失败后未上传。S4 精确上传/草稿绑定/原单账号内测更新及现有公开隐私页更新已分别获得授权并完成；外部测试、最终合规、正式提审与公开发布继续按对应授权推进。文档保存点由 `git log` 定位，不预填自身 SHA。以下保留 Android/Web 交付台账。
