+++
title = "关于我"
date = 2019-04-16T00:05:00+08:00
weight = -1

[featured_image]
src = "/assets/images/article-covers/64035231_p0.webp"
position = "top"

[featured_image.credit]
title = "そらたび"
author = "凪白みと"
url = "https://www.pixiv.net/artworks/64035231"
+++

## :briefcase: 工作经历

| 公司 / 部门                       | 岗位               | 方向                                           |              时间 |
| :-------------------------------- | :----------------- | :--------------------------------------------- | ----------------: |
| [佳期投资] / Tech                 | Core Engineer      | 量化数据基建、全栈数据与认证平台、AI 工程提效  |    2024-05 ~ 至今 |
| 腾讯 / IEG / 天美 T1 / [元梦之星] | 游戏服务端开发     | Java 后端、压测                                | 2023-07 ~ 2024-05 |
| 腾讯 / IEG / 天美 T1 / [刺客信条] | C++ 游戏服务端开发 | C++ 业务、Go 基础设施与监控、Python 自动化测试 | 2021-07 ~ 2023-07 |
| 字节跳动 / 飞书 / RTC             | 后台开发（实习）   | Vue 3 / TypeScript 全栈                        | 2021-03 ~ 2021-06 |

[佳期投资]: https://www.jqinvestments.com
[元梦之星]: https://ymzx.qq.com
[刺客信条]: https://www.assassinscreedjade.com

## :mortar_board: 教育经历

| 学校           | 专业 / 班级                    |              时间 |
| :------------- | :----------------------------- | ----------------: |
| 复旦大学       | 计算机科学与技术（[拔尖计划]） | 2018-09 ~ 2022-07 |
| 华东师大二附中 | 基础科学实验班                 | 2015-09 ~ 2018-06 |

[拔尖计划]: https://cs.fudan.edu.cn/15/97/c24752a267671/page.htm

## :star2: 荣誉与成绩

| 荣誉 / 测试                          | 说明                                                          |    时间 |
| :----------------------------------- | :------------------------------------------------------------ | ------: |
| 腾讯天美工作室群 2022 年度最佳新锐奖 | 部门内仅 2 人                                                 |    2022 |
| CET-6                                | 678 / 710（裸考一次），听力满分 249 + 阅读 243 + 写作翻译 186 | 2019-06 |
| #34 CPhO                             | 上海赛区 省一，并列 #15，当年省队名额 12 人                   | 2017-09 |

## :rocket: 开源项目

活跃项目维护在 [Hakula Lab]，归档项目存放于 [Hakula Attic]。

### AI Agent 工程

- **[oxide-code]**：极简内核、一切皆插件的 Rust Coding Agent Harness。

  - 面向快速演进的 AI 模型与工作流，摆脱单体 Harness 的历史包袱：核心工具、上下文压缩、安全护栏与记忆系统均运行在语言无关的 [进程外 JSON-RPC 2.0 边界][oxide-protocol] 之外，各层皆可随最佳实践独立替换。
  - 将 Claude Code、Codex 等各类 Harness 中十余种碎片化概念（从 `AGENTS.md`、Skills、Workflows 到 Modes、Hooks、Subagents 与 Agent Teams）收束为 [6 个正交原语][oxide-principles]。
  - [约 14 MiB 原生二进制][oxide-performance]，< 10 ms 启动，零遥测、无后台守护进程，原生支持 [ACP][oxide-acp] 与 Nix Flake（只读 XDG 配置）以及无损 SQLite 会话树。

### 声明式 Nix 与 DevOps

- **[nixos-config]**：统一管理 NixOS 服务器、macOS / WSL 工作站与离线 Docker 开发容器的单 Flake 基础设施。

  - 基于 [Colmena 与 disko 部署][nixos-arch]，内置 CI 与部署 derivation 一致性校验、Tailscale 远程构建节点与自建 OIDC 二进制缓存。
  - 承载 [10 余项加固自托管服务][nixos-services]，配合 `sops-nix` 加密密钥与接收方自动审计。

- **[agents.nix]**：基于 Home Manager 与 `nix-darwin` 的声明式多 Harness AI Agent 编排层。

  - 在 Claude Code、Codex、Antigravity、OMP 与 Oxide Code 之间复用同一份声明式配置，统一解决 Profile / 渠道切换、按能力路由模型与 [分角色多 Agent 编排][agent-company]。
  - 求值期校验权限策略、Nushell Hook、运行时密钥路径与 [跨客户端技能分发][hakulab-plugins]。

- **[devkit]** & **[flake-catalog]**：面向 20+ 仓库的 DRY 团队级工程 Preset 与包目录。

  - 统一复用 GitHub Actions 工作流（CI、OIDC 二进制缓存、发布与 Renovate）以及共享 Nix devShell、类型化 Nushell 工具链、pre-commit / linter 配置预设与锁定包目录。

### 全栈与 Web 工程

- **[HAKULA†CHANNEL]**：基于自研静态与边缘技术栈构建的个人站。

  - **[kiln]**：面向中文技术写作的 Rust 静态站点生成器，支持 [Pandoc 属性与可嵌套、数据驱动的 `:::` 指令][kiln-syntax]、页面级 CSS / Tailwind 打包、内容哈希指纹与 WebP LQIP 占位图。
  - **[IgnIt]**：基于 Tailwind CSS v4 的毛玻璃主题，提供语义化设计 Token、按需资源加载与中文排版优化。
  - **[twikoo-api-worker]** & **[b2-worker]**：运行在 Cloudflare Workers 上的 D1 / R2 评论后端，以及 Backblaze B2 零出网流量代理。

## :hammer_and_wrench: 技术

[![wakatime](https://wakatime.com/badge/user/f4a35a1f-0e29-4093-a647-e66aad164737.svg){height=20}](https://wakatime.com/@f4a35a1f-0e29-4093-a647-e66aad164737)

- **编程语言**：C++, Python, TypeScript, Rust, Nix, Nushell。
- **AI 工程**：CLI-first Agent Harness、上下文与 Prompt Cache 工程、确定性权限边界、声明式多 Agent 工作流。
- **数据与存储**：Apache Arrow, Parquet, DuckDB, PostgreSQL。
- **基础设施与 DevOps**：Nix / NixOS, Kubernetes, GitOps, Docker, Cloudflare Workers, Prometheus, Grafana。
- **Web**：Vue, Tailwind CSS。

## :desktop_computer: 设备

### 家用

| 硬件   | 设备                                      |
| :----- | :---------------------------------------- |
| PC     | MacBook Pro (14-inch, Apple M1 Pro, 2021) |
| 键盘   | NiZ S104 EC 35G White                     |
| 鼠标   | Razer Basilisk V3 35K                     |
| 显示器 | LG 27GP95R                                |
| 音响   | Dynaudio Emit 20 + NAD C 338              |
| 椅子   | Herman Miller Aeron 2                     |

### 公司

| 硬件 | 设备                                 |
| :--- | :----------------------------------- |
| 键盘 | NiZ Plum X108 EC-Bluetooth 35G Black |
| 鼠标 | Razer Basilisk V3                    |

## :video_game: 游戏

![不为所动，做更专业的自己](assets/you-need-more-practice.webp)

### 音游

| 游戏名                 | ID                             | 段位 / 实力                                               |              时间 |
| :--------------------- | :----------------------------- | :-------------------------------------------------------- | ----------------: |
| [Arcaea][arcaea]       | Hakula (047 570 647)           | ptt: [12.065][arcaea-ptt]                                 | 2024-07 ~ 2025-01 |
| [発狂 BMS][lr2ir]      | [Hakula♪ (122423)][lr2ir-me]   | 准 SP★06 / Walkure: [★13.26][walkure] / [点灯情况][lamps] | 2016-09 ~ 2019-02 |
| [LLSIF :jp:][llsif]    | はくら (235609666)             | 全曲无判 FC，☆12 平均 P 率 ≈ 95%                          | 2015-11 ~ 2018-01 |
| [BeatStage][beatstage] | [hakula_1234567][beatstage-me] | 最高 #1                                                   | 2013-08 ~ 2018-08 |

[arcaea]: https://arcaea.lowiro.com
[arcaea-ptt]: https://www.bilibili.com/video/BV1pXwkesEs4
[lr2ir]: http://www.dream-pro.info/~lavalse/LR2IR/search.cgi?mode=search&type=insane
[lr2ir-me]: http://www.dream-pro.info/~lavalse/LR2IR/search.cgi?mode=mypage&playerid=122423
[walkure]: http://walkure.net/hakkyou/recommended_mypage.html?playerid=122423
[lamps]: https://www.notepara.com/bms_table/insane1/122423
[llsif]: https://lovelive-sif.bushimo.jp
[beatstage]: https://www.beatstage.com
[beatstage-me]: https://www.beatstage.com/profile/16666

### Galgame

- [AVG 个人评测数据](/posts/avg/impressions/)
- [AVG 评测 - 哔哩哔哩专栏](https://www.bilibili.com/read/readlist/rl228822)
- [Bangumi 番组计划](https://bgm.tv/user/hakula_1234567)

### 立直麻将

| 游戏名               | ID                              | 段位                      |              时间 |
| :------------------- | :------------------------------ | :------------------------ | ----------------: |
| [雀魂 :cn:][majsoul] | [Hakula (68993162)][majsoul-me] | 四麻 雀圣一 / 三麻 雀豪二 | 2019-01 ~ 2022-10 |

[majsoul]: https://www.maj-soul.net
[majsoul-me]: https://amae-koromo.sapk.ch/player/697658

### 德州扑克

| 游戏名                 | ID                | 筹码                  |              时间 |
| :--------------------- | :---------------- | :-------------------- | ----------------: |
| [PokerFate][pokerfate] | Hakula (10410931) | 最高 150M（不氪筹码） | 2026-05 ~ 2026-10 |

[pokerfate]: https://pokerfate.com

### 手游

| 游戏名                            | ID             |              时间 |
| :-------------------------------- | :------------- | ----------------: |
| [明日方舟 :cn: (官服)][arknights] | Hakula (#2397) | 2019-06 ~ 2026-04 |

[arknights]: https://ak.hypergryph.com

## :headphones: 音乐

<!-- cspell:disable-next-line -->

::: music {server="apple" name="favorite-songs" id="pl.u-AkAmPlpf2YvL2d9" country="jp"}
:::

| 平台             | 账号                     |
| :--------------- | :----------------------- |
| Apple Music :jp: | [hakula139][apple-music] |
| ListenBrainz     | [Hakula][listenbrainz]   |

[apple-music]: https://music.apple.com/profile/hakula139
[listenbrainz]: https://listenbrainz.org/user/Hakula

## :crystal_ball: 赛博算命

### 荣格八维

> [荣格八维认知动力测试 - Totypes](https://totypes.com)

![表层 MBTI - INTJ](assets/mbti/intj.webp)

![荣格八维](assets/mbti/jungian-cognitive-functions.webp)

[Hakula Lab]: https://github.com/hakulab
[Hakula Attic]: https://github.com/hakulattic
[oxide-code]: https://github.com/hakulab/oxide-code
[oxide-protocol]: https://ox.hakula.xyz/reference/plugins/protocol/
[oxide-principles]: https://ox.hakula.xyz/architecture/principles/
[oxide-performance]: https://ox.hakula.xyz/reference/core/performance/
[oxide-acp]: https://ox.hakula.xyz/reference/extensions/acp/
[nixos-config]: https://github.com/hakulab/nixos-config
[nixos-arch]: https://github.com/hakulab/nixos-config/blob/main/docs/reference/architecture.md
[nixos-services]: https://github.com/hakulab/nixos-config/tree/main/modules/nixos
[agents.nix]: https://github.com/hakulab/agents.nix
[agent-company]: https://github.com/hakulab/agents.nix/blob/main/docs/agent-company.md
[hakulab-plugins]: https://github.com/hakulab/plugins
[devkit]: https://github.com/hakulab/devkit
[flake-catalog]: https://github.com/hakulab/flake-catalog
[HAKULA†CHANNEL]: https://github.com/hakulab/hakula.xyz-kiln
[kiln]: https://github.com/hakulab/kiln
[kiln-syntax]: https://github.com/hakulab/kiln/blob/main/docs/syntax.md
[IgnIt]: https://github.com/hakulab/IgnIt
[twikoo-api-worker]: https://github.com/hakulab/twikoo-api-worker
[b2-worker]: https://github.com/hakulab/b2-worker
