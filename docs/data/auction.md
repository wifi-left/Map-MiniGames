# 盲盒拍卖会（auction）数据

> 正确性与免责声明：[docs/DISCLAIMER.md](../DISCLAIMER.md)

> 数据文件：`docs/data/auction.md`（对应玩法文档：`docs/games/auction.md`）
> 更新时间：2026-12-28

## 一、基础配置（默认值，可在实现中集中配置/告示牌调整）

| 项目 | 默认值 | 备注 |
|---|---|---|
| 初始金币 | 100 | 告示牌可切换 50/100/150/200/300/500 |
| 拍卖轮数 | 5 | 告示牌可切换 1/3/5/7/10/15/20 |
| 当前价起步 | 0 | 第一次加价 +5 起拍；无人出价全部放弃则流拍 |
| 加价方式 | 自由竞价 | 所有参与者随时可右键举牌物品加价；最高出价者不再持有加价牌 |
| 加价档位 | +5 / +10 / +25 / +50 | 一次性举牌物品，使用后自动刷新全场可出价玩家的举牌物品 |
| 定音倒计时 | 每次加价后 10 秒 | 10 秒内无人加价即定音；若其他玩家全部放弃/无法出价，只剩最高出价者时立即成交；开局 10 秒无人出价则流拍 |
| 放弃牌 | 放弃本轮竞价机会 | 使用后退出本轮，本轮不再参与出价 |
| 金币不足 | 自动退出本轮 | 无法支付当前价 +5 时自动退出本轮 |
| 最低人数 | 2 人 | 竞技休闲类 |
| 稀有度标签 | 普通 / 稀有 / 史诗 / 传说 / 神话 | 外观颜色可区分 |
| 价值区间（金币） | 普通 10~25；稀有 26~45；史诗 46~70；传说 71~100；神话 101~150 | 物品固定价值（金币）落在本档区间内 |
| 出价限制 | 金币不足不能出价 | 金币不足以支付新价时不发放/不能使用对应加价牌 |
| 最终排名 | 金币数量最多者胜 | 拍得盲盒时扣成交价并加盲盒价值金币；同金币并列 |

### 错误包装概率（与稀有度标签比较）

| 情况 | 概率 | 说明 |
|---|---|---|
| 标签正确 | 55% | 实际稀有度 = 标签稀有度 |
| 相邻档错误包装 | 30% | 实际稀有度与标签相差 1 档（非边界档高/低各半；普通只能向上一档、神话只能向下一档） |
| 完全随机错误 | 15% | 实际稀有度为标签之外其余 4 档中均匀随机 1 档 |
| 类别线索 | 始终真实 | 类别线索不参与错误包装；仅稀有度标签可能错误 |

- 揭示时若实际稀有度 ≠ 标签稀有度，明确标注“错误包装”。
- 实际物品从「实际稀有度 × 类别」对应的 3 件物品中随机 1 件，价值取该物品的固定金币价值。

## 二、盲盒物品库（5 类别 × 5 稀有度 × 3 件 = 75 件）

### 食物（Food）

| 编号 | 稀有度 | 物品显示名 | 物品 ID | 价值（金币） |
|---|---|---|---|---|
| F-C-01 | 普通 | 面包 | `minecraft:bread` | 15 |
| F-C-02 | 普通 | 苹果 | `minecraft:apple` | 12 |
| F-C-03 | 普通 | 曲奇 | `minecraft:cookie` | 10 |
| F-R-01 | 稀有 | 蛋糕 | `minecraft:cake` | 34 |
| F-R-02 | 稀有 | 金苹果 | `minecraft:golden_apple` | 42 |
| F-R-03 | 稀有 | 烤鸡 | `minecraft:cooked_chicken` | 28 |
| F-E-01 | 史诗 | 兔肉煲 | `minecraft:rabbit_stew` | 52 |
| F-E-02 | 史诗 | 南瓜派 | `minecraft:pumpkin_pie` | 48 |
| F-E-03 | 史诗 | 干海带块 | `minecraft:dried_kelp_block` | 46 |
| F-L-01 | 传说 | 附魔金苹果 | `minecraft:enchanted_golden_apple` | 92 |
| F-L-02 | 传说 | 金胡萝卜 | `minecraft:golden_carrot` | 75 |
| F-L-03 | 传说 | 紫颂果 | `minecraft:chorus_fruit` | 72 |
| F-M-01 | 神话 | 谜之炖菜 | `minecraft:suspicious_stew` | 105 |
| F-M-02 | 神话 | 甜菜汤 | `minecraft:beetroot_soup` | 110 |
| F-M-03 | 神话 | 蜂蜜瓶 | `minecraft:honey_bottle` | 112 |

### 矿物（Mineral）

| 编号 | 稀有度 | 物品显示名 | 物品 ID | 价值（金币） |
|---|---|---|---|---|
| M-C-01 | 普通 | 煤炭 | `minecraft:coal` | 12 |
| M-C-02 | 普通 | 粗铁 | `minecraft:raw_iron` | 14 |
| M-C-03 | 普通 | 铜锭 | `minecraft:copper_ingot` | 16 |
| M-R-01 | 稀有 | 金锭 | `minecraft:gold_ingot` | 35 |
| M-R-02 | 稀有 | 青金石 | `minecraft:lapis_lazuli` | 30 |
| M-R-03 | 稀有 | 钻石 | `minecraft:diamond` | 44 |
| M-E-01 | 史诗 | 下界合金碎片 | `minecraft:netherite_scrap` | 58 |
| M-E-02 | 史诗 | 绿宝石 | `minecraft:emerald` | 50 |
| M-E-03 | 史诗 | 紫水晶簇 | `minecraft:amethyst_cluster` | 64 |
| M-L-01 | 传说 | 下界合金锭 | `minecraft:netherite_ingot` | 85 |
| M-L-02 | 传说 | 下界之星 | `minecraft:nether_star` | 98 |
| M-L-03 | 传说 | 远古残骸 | `minecraft:ancient_debris` | 80 |
| M-M-01 | 神话 | 下界合金块 | `minecraft:netherite_block` | 150 |
| M-M-02 | 神话 | 钻石块 | `minecraft:diamond_block` | 125 |
| M-M-03 | 神话 | 绿宝石块 | `minecraft:emerald_block` | 118 |

### 工具（Tool）

| 编号 | 稀有度 | 物品显示名 | 物品 ID | 价值（金币） |
|---|---|---|---|---|
| T-C-01 | 普通 | 木镐 | `minecraft:wooden_pickaxe` | 12 |
| T-C-02 | 普通 | 石斧 | `minecraft:stone_axe` | 18 |
| T-C-03 | 普通 | 铁锹 | `minecraft:iron_shovel` | 22 |
| T-R-01 | 稀有 | 铁镐 | `minecraft:iron_pickaxe` | 32 |
| T-R-02 | 稀有 | 钻石锹 | `minecraft:diamond_shovel` | 38 |
| T-R-03 | 稀有 | 剪刀 | `minecraft:shears` | 28 |
| T-E-01 | 史诗 | 钻石镐 | `minecraft:diamond_pickaxe` | 62 |
| T-E-02 | 史诗 | 铁砧 | `minecraft:anvil` | 55 |
| T-E-03 | 史诗 | 钻石斧 | `minecraft:diamond_axe` | 58 |
| T-L-01 | 传说 | 下界合金镐 | `minecraft:netherite_pickaxe` | 86 |
| T-L-02 | 传说 | 信标 | `minecraft:beacon` | 90 |
| T-L-03 | 传说 | 潮涌核心 | `minecraft:conduit` | 78 |
| T-M-01 | 神话 | 下界合金锹 | `minecraft:netherite_shovel` | 115 |
| T-M-02 | 神话 | 下界合金斧 | `minecraft:netherite_axe` | 120 |
| T-M-03 | 神话 | 下界合金锄 | `minecraft:netherite_hoe` | 108 |

### 战斗（Combat）

| 编号 | 稀有度 | 物品显示名 | 物品 ID | 价值（金币） |
|---|---|---|---|---|
| B-C-01 | 普通 | 木剑 | `minecraft:wooden_sword` | 13 |
| B-C-02 | 普通 | 皮革帽子 | `minecraft:leather_helmet` | 15 |
| B-C-03 | 普通 | 石剑 | `minecraft:stone_sword` | 19 |
| B-R-01 | 稀有 | 铁剑 | `minecraft:iron_sword` | 34 |
| B-R-02 | 稀有 | 弓 | `minecraft:bow` | 30 |
| B-R-03 | 稀有 | 盾牌 | `minecraft:shield` | 28 |
| B-E-01 | 史诗 | 钻石剑 | `minecraft:diamond_sword` | 64 |
| B-E-02 | 史诗 | 弩 | `minecraft:crossbow` | 52 |
| B-E-03 | 史诗 | 三叉戟 | `minecraft:trident` | 68 |
| B-L-01 | 传说 | 下界合金剑 | `minecraft:netherite_sword` | 88 |
| B-L-02 | 传说 | 不死图腾 | `minecraft:totem_of_undying` | 95 |
| B-L-03 | 传说 | 重锤 | `minecraft:mace` | 82 |
| B-M-01 | 神话 | 下界合金胸甲 | `minecraft:netherite_chestplate` | 135 |
| B-M-02 | 神话 | 下界合金护腿 | `minecraft:netherite_leggings` | 128 |
| B-M-03 | 神话 | 下界合金头盔 | `minecraft:netherite_helmet` | 122 |

### 杂项（Misc）

| 编号 | 稀有度 | 物品显示名 | 物品 ID | 价值（金币） |
|---|---|---|---|---|
| X-C-01 | 普通 | 线 | `minecraft:string` | 10 |
| X-C-02 | 普通 | 羽毛 | `minecraft:feather` | 11 |
| X-C-03 | 普通 | 黏土球 | `minecraft:clay_ball` | 13 |
| X-R-01 | 稀有 | 命名牌 | `minecraft:name_tag` | 36 |
| X-R-02 | 稀有 | 马鞍 | `minecraft:saddle` | 32 |
| X-R-03 | 稀有 | 末影珍珠 | `minecraft:ender_pearl` | 40 |
| X-E-01 | 史诗 | 鞘翅 | `minecraft:elytra` | 66 |
| X-E-02 | 史诗 | 龙蛋 | `minecraft:dragon_egg` | 60 |
| X-E-03 | 史诗 | 附魔之瓶 | `minecraft:experience_bottle` | 48 |
| X-L-01 | 传说 | 龙首 | `minecraft:dragon_head` | 74 |
| X-L-02 | 传说 | 末地水晶 | `minecraft:end_crystal` | 76 |
| X-L-03 | 传说 | 音乐唱片（猪步） | `minecraft:music_disc_pigstep` | 79 |
| X-M-01 | 神话 | 沉重核心 | `minecraft:heavy_core` | 145 |
| X-M-02 | 神话 | 海洋之心 | `minecraft:heart_of_the_sea` | 120 |
| X-M-03 | 神话 | 追溯指针 | `minecraft:recovery_compass` | 112 |

## 三、状态与离场/掉线档案

- **档案存储**：`storage auction:state players` 按开局分配的 `auction.idx` 保存每位上场玩家的档案（`u0..u3` 为 UUID 四段、`gold` 金币、`wins` 拍得件数、`rank` 预留）；`resetover` 初始化，`flow/deal` 成交后经 `state/winner_update` → `state/entry_snapshot` 同步，`over/over` 再刷新在线参与者。
- **档案 marker**：`resetover` 在 overworld `(-452, -44, 376)` 为每位参与者生成 `minecraft:marker`（`Tags:["auction.marker"]`，`data.name` 保存玩家名，计分板 `auction.idx/gold/wins/rank`）；`state/snapshot` 把在线玩家金币/拍得件数同时写入存储与同 `idx` 的 marker。离场/掉线者的 marker 保留，最终排名（前 5 名与个人名次）按全部 marker 计算，因此仍参与最终排名。
- **流程修复**：`auction/tick_round` 在 `state 3` 每 tick 调 `flow/check`，只依据仍在场且在 auction 队伍的 `@a[team=auction,tag=auction.in]` 重新判定：最高出价者不在场 → `flow/clear_high` 重新起拍；仅剩最高出价者 → `flow/deal`；无人在场 → `flow/void`。不读取离场玩家标签或 `auction.gold/idx` 计分（可被 `player:cleartags` 清理或离线无法访问）。
- **清理**：`reset`/`abort`/`over/tp` 删除全部 `auction.marker` 并移除区块强制加载（档案与场地所在区块 `-452 376`）；`over/tp` 同时清理玩家标签与计分。

## 四、校验规则

- 每档价值均在对应区间内（普通 10~25、稀有 26~45、史诗 46~70、传说 71~100、神话 101~150）。
- 每个「类别 × 稀有度」组合恰好 3 件物品，共 75 件；物品 ID 均不重复。
- 类别线索始终真实；稀有度标签按 55% / 30% / 15% 规则生成；错误包装揭晓时标注。
- 盲盒价值直接折算为金币（成交时扣成交价并加盲盒价值），不进入玩家背包，仅作展示与计分；盲盒物品表数据驱动，可扩充/调整但需维持价值区间与组合完整性。
