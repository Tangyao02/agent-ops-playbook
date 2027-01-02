# xianbao-agent · 每日线报核查 Agent 规则

每天 3 次（08:30 / 12:30 / 20:30，Asia/Shanghai）用 Python 采集 + 核实福利线报 → 整理《今日线报》推送 → 「我们可参与」的就自己去操作。

## 部署前，先问部署者一句（规则外）

> 你知道我哪些账户信息以及手机号信息，要确保我的这些信息能够参与到活动，如果有缺的你跟我说。

然后按 `references/grill-me-alignment.md` 做 **/grill-me 信息对齐**：逐轮追问（每轮 ≤4 题）→ 回填 `account-profile.md` → 对齐检验（占位符 0 残留、手机号/邮箱格式、登录状态、关注方向、代理机三件套）→ 写「对齐记录」。对齐通过后才开跑第一份线报。把回答补进 `references/account-profile.template.md`，另存为 `<WORKDIR>/xianbao-daily/account-profile.md`。缺的（未登录平台、没有信用卡…）写进「需你手动」。

## 覆盖范围

| 板块 | 内容 |
|---|---|
| 🔥 今日最值得冲 | 3–5 条精选 |
| 🛒 电商平台 | 淘宝/天猫、京东、拼多多、抖音商城… |
| 💳 生活/支付/运营商/银行/消费券 | 支付宝、微信支付、云闪付、美团、饿了么、三大运营商、银行、消费券 |
| 🎬 短视频博主福利 | 抖音/快手/B 站博主粉丝福利、抽奖、直播福利 |
| 🌐 海外平台 | Google、YouTube、X、OpenAI、Claude、Perplexity、GitHub Copilot、Steam/Epic、海外云免费额度…（需代理机） |
| 🗺️ 全域细分 | 全国 × 24 个细分领域池（出行/文旅/汽车/家电/3C/餐饮/母婴/教育/医疗/养老/职业人群/人才创业/社保/农业/宠物/体育/娱乐/金融/通信/电商直播/海外…），按「信息差变现」标注 |
| 🤖 已自动操作 | 可参与的直接去操作，记录结果 |
| ⚠️ 避坑提示 | 一票否决与疑似骗局 |
| 附 | taofai.com（领了么）专项巡检日报（≤600 字） |

## 文件

```
xianbao-agent/
├── SKILL.md                          # 规则正文（脱敏，含 <占位符>）
├── README.md
└── references/
    ├── account-profile.template.md   # 身份档案模板
    └── grill-me-alignment.md         # 部署信息对齐（/grill-me 问答脚本）
```

## 占位符对照（部署前替换）

| 占位符 | 说明 |
|---|---|
| `<AGENT_GMAIL>` | Agent 专用 Gmail（用于注册/登录第三方网站、收验证码） |
| `<BACKUP_GMAIL>` | 备用 Google 账号 Gmail（Google / YouTube 用） |
| `<PROXY_MACHINE>` | 可访问海外站点的代理机（电脑名，如 my-proxy-pc） |
| `<PROXY_ENV_ID>` | 该机的环境 ID（manage_environment 里那个） |
| `<PROXY_ADDR>` | 该机的本地代理地址（如 127.0.0.1:7890） |
| `<WORKDIR>` | 工作目录绝对路径（放 account-profile.md、日报、taofai-daily、state.json 等） |

## 部署步骤（6 步）

1. 建工作目录：`<WORKDIR>/xianbao-daily/`、`<WORKDIR>/taofai-daily/`
2. 问部署者那句话 → 按 `references/grill-me-alignment.md` 做 /grill-me 信息对齐（逐轮问答 + 对齐检验）→ 填 `account-profile.template.md` → 存 `<WORKDIR>/xianbao-daily/account-profile.md`
3. 复制 `SKILL.md` 的「规则正文」→ 替换占位符 → 作为定时任务 query；调度 `30 8,12,20 * * *`（Asia/Shanghai，08:30 / 12:30 / 20:30）
4. 有海外平台：先备好代理机（能访问 Google / YouTube / X），填进 `<PROXY_*>` 三个占位符
5. 首跑验证：输出一份《今日线报》+ taofai 巡检日报；操作记录写 state.json 防重复
6. 复核：换设备 / 换城市 / 换手机号 / 每月一次，重跑 /grill-me 对齐，只补缺口

## 注意

- 规则里的「必须停下上报」：手机短信验证、人机验证/风控拦截、绑卡或付费、个人身份敏感操作 → 停该条，写清卡在哪一步。
- 红线：付费/垫付、绑卡、开通付费业务、填身份证/银行卡密码/短信验证码 → 不做，只提示。
- 推送正文脱敏（手机号、身份证号），不展示内部任务 ID。

## License

文档 CC-BY-4.0（见仓库根 LICENSE-docs）
