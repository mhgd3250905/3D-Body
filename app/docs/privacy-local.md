# 当前实现的本地数据说明

个人计划、训练会话和设置保存在本机。原生 App 支持会员订阅、目录更新和训练媒体下载。本文说明源码的数据流，具体安装包的功能与配置请对照[版本台账](version-ledger.md)。正式隐私条款另行维护。

## 保存什么

[LearningStore](../lib/control/learning_store.dart) 将 JSON 写入本机 SharedPreferences，版本键为 `flare.learning.v1`。内容包括安全确认、设置、上次动作时间、个人计划、训练会话、旧今日训练列表、课程、关卡和自评等。[个人计划](../lib/domain/training_plan.dart) 除 ID、名称和动作索引外，还可包含剂量、来源及完整的 SDK 计划。

训练记录 `sessions` 可包含动作、时间、有效练习秒数、完成与计划组数、完成状态和本人触发的疼痛标记。保存 SDK 训练结果时，`trainerSessions` 保留各项结果，含已跳过项目。跳过的动作按未完成处理，见 [训练记录测试](../test/domain/trainer_session_store_test.dart)。

语言偏好字段 `settings.language` 默认为 `system`，旧记录缺少该字段时跟随系统；手动选择保存在同一学习设置中，重启保留，切换语言不改变动作ID或训练记录。

浏览器预览保存在当前浏览器与网址对应的存储中，更换端口或浏览器会进入另一个存储范围。原生数据在 App 自己的存储范围内。当前未提供 App 级加密、跨设备迁移或云端恢复功能。

读取失败或检测到状态损坏时，存储层阻止自动覆盖原数据并提示问题。播放器按暂停、导航等节点保存时刻。

## 联网与缓存

- [公共目录和媒体](asset-sources.md)随包提供清单、封面和首帧。原生 App 可联网检查目录更新。训练视频和动作语音按需下载，已缓存的媒体可复用。
- 配置了计费服务的 Android 和 iOS 构建通过 [RevenueCat](../lib/platform/flare_revenuecat.dart) 查询会员权益、加载商品、购买及恢复订阅。[会员控制器](../lib/control/flare_membership.dart) 在本机缓存价格。支持离线恢复的版本还保存 RevenueCat 用户标识、权益到期时间、促销和邀请码试用信息，按当前身份读取。
- 开启[邀请码功能](../lib/coach/flare_invite_gateway.dart)时，查询试用状态会向 HTTPS 网关发送 RevenueCat 用户标识，兑换时还发送邀请码。[AI 聊天入口](ai-coach.md)目前隐藏，保留的历史对话与偏好使用[独立存储](../lib/coach/flare_coach_chat_storage.dart)。

## 本机 3D 通信

Android/iOS 在设备内启动仅绑定 `127.0.0.1` 的临时 HTTP 服务，为 WebView 提供 bundle manifest 白名单中的场景资产。路径不能越出白名单，服务不公开本机目录；WebView 导航限定当前本机来源，离开视图时关闭服务。该服务用于本地模块和 GLB，不向远程服务器发送训练记录。

Android 的 `INTERNET` 权限用于本机服务和远程请求。[明文 HTTP 例外](../android/app/src/main/res/xml/network_security_config.xml)仅配置给 localhost/127.0.0.1。iOS 使用 `NSAllowsLocalNetworking`。Web 使用同源 iframe，并同时检查消息窗口与来源。

App 或浏览器进入后台时，首页 3D 动画暂停并保留当前时间。[训练页](../lib/ui/trainer_page.dart)使用独立的 SDK 播放器，后台计时和通知表现需按平台实测。

## 备份与删除的现状

设置中的[复制本地备份](../lib/ui/app_shell.dart)将 `flare.local.backup.v1` JSON 写入系统剪贴板。包含安全确认、设置、动作时间、旧今日训练、个人计划、训练记录 `sessions`、SDK 结果 `trainerSessions`、课程完成 ID、关卡、自评和导出时间。会员缓存、聊天历史和媒体文件不在导出范围内。剪贴板和另存文件由操作系统与用户管理。

当前没有清空全部本机数据或导入备份的 App 内入口。卸载原生 App、清理浏览器站点存储或重装前，应先保留想要的记录。
