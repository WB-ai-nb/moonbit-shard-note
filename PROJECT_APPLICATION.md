# MoonBit 八月黑客松项目申报书

## 一、项目基本信息

- 项目名称：moonbit-shard-note
- 参赛者：张雨婷
- 手机号：18055751416
- 邮箱：2869383487@qq.com
- GitHub 仓库：https://github.com/JJ-ai-nb/moonbit-shard-note
- mooncakes 包名：JJ-ai-nb/moonbit-shard-note
- 主要实现语言：MoonBit
- 许可证：Apache-2.0
- 当前版本：0.1.0

## 二、项目简介

`moonbit-shard-note` 是一个 MoonBit 原生的离线短消息分片恢复库。它把短 payload 转成若干张可人工抄写的分片卡，并额外生成一张 parity 卡。每张卡带有 deck id、序号、宽度、原始长度、校验值和十六进制数据，适合纸质备份、截图转存、离线传递等场景。

项目重点不是检查仓库或审核报名材料，而是解决“短消息离线复制时容易丢一段或抄错一段”的问题。

## 三、主要功能

- 将 `Array[Int]` payload 切分成固定宽度数据卡。
- 生成一张 XOR parity 卡，可恢复一张丢失的数据卡。
- 为每张卡生成 checksum，识别抄写错误。
- 输出可读的 `SN1|...` 卡片格式。
- 在卡片不足时返回缺失索引，不盲目恢复。
- 提供 CLI 示例、黑盒测试、白盒测试和设计文档。

## 四、使用方法

本地运行：

```bash
moon check
moon build
moon test
moon run cmd/main
```

示例会生成 `MOONBIT` payload 的卡片，并模拟丢失一张数据卡后用 parity 卡恢复。

## 五、原创性说明

本项目与此前被拒的“报名/项目验收自检”方向完全切开。新项目不做仓库检查、不做 README 审核、不做提交评分，而是实现离线短消息分片、校验和恢复。

项目原创性体现在：

- 自定义 `SN1|...` 卡片格式；
- MoonBit 实现的单片丢失恢复算法；
- 面向纸质/截图/人工抄写场景的校验模型；
- 真实可运行 CLI 示例；
- 覆盖算法边界的黑盒与白盒测试；
- 独立 API、设计和原创性文档。

## 六、持续集成与测试

项目配置 GitHub Actions：`.github/workflows/ci.yml`。CI 执行：

- `moon version --all`
- `moon update`
- `moon check`
- `moon build`
- `moon test`
- `moon run cmd/main`
- `moon check --deny-warn`
- `moon fmt --check`

## 七、后续维护计划

- 增加从 ASCII/UTF-8 文本到 byte payload 的辅助函数。
- 增加卡片字符串解析能力。
- 增加两张卡丢失时的更强恢复方案。
- 增加 QR/export 适配层。
- 增加 Web IDE 交互示例。

## 八、许可证与依赖合规

项目使用 Apache-2.0 许可证，仅使用 MoonBit core，不包含第三方素材、图片、字体或外部代码片段。
