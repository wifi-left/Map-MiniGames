# 工坊大师（workshop）数据

> 玩法文档见 [`docs/games/workshop.md`](../games/workshop.md)。
> 数据配置集中在 `minecraft:workshop/config/orders` 与各函数内；初始值与订单可在验收后平衡调整。

## 一、场地与坐标（overworld）

| 项目 | 坐标/公式 | 说明 |
|---|---|---|
| 等候大厅出生点 | `(-503, -45, 414)`，朝向 `(0, 0)` | 加入后传送与设置重生点 |
| 单间工坊源模板 | `(-530,-57,405) ~ (-512,-41,423)` | 19×17×19；由 `minecraft:dev/clone_workshop_stations` 克隆，不纳入 4×4 网格 |
| 4×4 阵列锚点 | `(-535, -57, 405)` | 第 1 台 x 最大 / z 最小边界 |
| 各台最小角 | `(-553-23c, -57, 405+23r)`，c,r=0..3 | 列向 x 步进 -23、行向 z 步进 +23；最后一台最小角 `(-622,-57,474)` |
| 各台玩家站位 | `(-544-23c, -53, 414+23r)`，朝向 `(-90, 0)` | slot = r*4+c |
| 各台交付台 | `(-537-23c, -52, 419+23r)` | 交互实体（中心 `x+0.5/z+0.5`）+ 文本展示实体（y=-51） |
| 各台展示台 | `(-537-23c, -52, 414+23r)` | 物品展示实体（`dx+0.5,-51.5,dz+0.5`，`billboard:"vertical"`，无 transformation）+ 文本展示实体（`dx+0.5,-51,dz+0.5`） |
| 旁观/排队中心 | `(-578.5, -30, 448.5)` | spectator；矩阵中心 |
| forceload | `add/remove -622 405 -535 492` | 仅覆盖 4×4 网格；start 自动 add、over/tp 自动 remove |

工坊锚点 marker 生成在各台最小角 `(-553-23c,-57,405+23r)`，标签 `workshop.station` 与 `workshop.station.s<slot>`；各复位函数以 marker 为执行位置使用相对坐标。

## 二、模板资源与功能方块（相对工坊最小角）

| 类别 | 坐标（源模板坐标） | 相对最小角 | 说明 |
|---|---|---|---|
| 蜂箱 | `(-528,-53,420)` | `(2,4,15)` | `beehive[facing=east,honey_level=5]`，自动补满 |
| 紫水晶簇 | `(-528,-52,418)` | `(2,5,13)` | 破坏后自动恢复 |
| 红石/绿宝石/钻石矿 | `(-528,-53,417/416/415)` | `(2,4,12/11/10)` | 破坏后自动恢复 |
| 粗铜/青金石/粗金/粗铁/煤矿石 | `(-528,-53,414/413/412/411/410)` | `(2,4,9..5)` | 破坏后自动恢复 |
| 石头 | `(-528,-53,409)` | `(2,4,4)` | 挖得圆石，可在熔炉烧成石头 |
| 红/棕蘑菇 | `(-525,-52,421)` / `(-524,-52,421)` | `(5,5,16)` / `(6,5,16)` | 锄头可采，自动恢复 |
| 水炼药锅 | `(-517,-53,407)` | `(13,4,2)` | `water_cauldron[level=3]`，自动补满 |
| 铁砧 | `(-520,-52,419)` | `(10,5,14)` | 每次补充时恢复完整 `anvil[facing=east]` |
| 工具箱 | `(-520,-53,417)` | `(10,4,12)` | 铁镐×2（`#workshop:mineable_pick`）、铁锄×2（`#workshop:mineable_hoe`）、普通桶×2、玻璃瓶×3 组；工具均带 `custom_data={workshop_tool:1}` 防止用于装备订单判定 |
| 模板箱 | `(-523,-52,415)` | `(7,5,10)` | 下界合金升级模板、18 种盔甲纹饰模板（含补入的幽静模板）与 8 本固定附魔书（锋利/效率/保护/力量/耐久/穿刺 III、抢夺 III、击退 II） |
| 经验瓶箱 | `(-520,-49,415)` | `(10,8,10)` | 附魔之瓶×3 组 |
| 资源箱（双箱） | `(-519,-49,412/413)`、`(-519,-48,412/413)` | `(11,8,7/8)`、`(11,9,7/8)` | 含原有材料（木头、牛奶、小麦、沙、马铃薯、生牛肉、线、鸡蛋、甘蔗、白旗、黑染料、苦力怕图案、金锭、苹果、下界疣、烈焰粉、金胡萝卜、岩浆膏、闪烁西瓜片、下界合金锭）及新增材料：纸、皮革、下界石英、黏液球、火药、荧石粉、龙息、蜘蛛眼、恶魂之泪、兔子脚、河豚、发酵蛛眼、箭、可可豆、南瓜、甜菜根、生鸡肉/羊肉/猪肉 |
| 酿造台 | `(-516,-53,407)`、`(-523,-52,416)` | `(14,4,2)`、`(7,5,11)` | 复位清空 |
| 熔炉 | `(-523,-53,412)`、`(-519,-47,416)` | `(7,4,7)`、`(11,10,11)` | 复位清空 |
| 高炉 | `(-523,-52,412)`、`(-519,-49,416)` | `(7,5,7)`、`(11,8,11)` | 复位清空 |
| 烟熏炉 | `(-523,-52,413)`、`(-519,-48,416)` | `(7,5,8)`、`(11,9,11)` | 复位清空 |
| 篝火 | `(-520,-53,419)`、`(-519,-45,416)` | `(10,4,14)`、`(11,12,11)` | 复位清空物品 |
| 玩家自用箱 | `(-519,-52,415)~(-519,-53,416)` | `(11,5,10/11)`、`(11,4,10/11)` | 复位清空 |
| 其他工作站 | 切石机 `(-528,-53,407)`、工作台 `(-523,-53,416)`、锻造台 `(-523,-53,415)`、砂轮 `(-523,-53,414)`、织布机 `(-523,-53,413)`、附魔台 `(-522,-49,416)` | 同上 | 无容器，不需清理 |

冒险模式采集依赖方块标签：
- `#workshop:mineable_pick`：`stone`、`coal_ore`、`redstone_ore`、`emerald_ore`、`diamond_ore`、`lapis_ore`、`raw_copper_block`、`raw_gold_block`、`raw_iron_block`、`amethyst_cluster`；
- `#workshop:mineable_hoe`：`brown_mushroom`、`red_mushroom`。
对应 JSON 位于 `data/workshop/tags/block/`。

## 三、订单库（247 张，三档数据驱动）

基础订单库存放在 `storage workshop:data base_orders.tier1 / tier2 / tier3` 三个列表：
- 档位分布：简单 56 张、中等 112 张、困难 79 张（合计 247 张；每场仍按三档各随机无重复抽 10 张共 30 张，Bingo 取前 25 张）。
- 每项字段：`{name, guide, pred, icon, tier, tier_name, score, count}`。
  - `tier` = 1/2/3，`tier_name` = 简单/中等/困难，`score` 固定等于 `tier`（数量不影响得分）。
  - `count` 为交付数量（默认 1）；数量订单 `name` 带 `×N`，`pred` 带 `count~{min:N}`，交付时 `clear @s <pred> <count>`。
  - `pred` 为物品谓词，支持 `count~`、`potion_contents`、`banner_patterns`、`enchantments~`、`trim~` 与 `!custom_data~`。
  - `icon` 为展示台物品展示实体图标（可带 `potion_contents` / `trim` 组件）。
- 每场新开局 `workshop/shuffle/run` 从三档各随机无重复抽 `workshop.cfg.sample_per_tier`（默认 10）张到 `pool`，再随机打乱写入本场共享序列 `storage workshop:data orders`（30 张；所有玩家同序，`/reload` 不覆盖进行中的 orders）；`workshop.order.count` 更新为 30。
- 附魔装备订单谓词示例：`minecraft:iron_sword[enchantments~[{enchantments:"minecraft:sharpness",levels:{min:3,max:255}}]]`（包含目标附魔且等级≥要求，允许额外附魔）；纹饰订单示例：`minecraft:iron_helmet[trim~{material:"minecraft:iron",pattern:"minecraft:sentry"}]`。

| 档位 | 名称 | 目标谓词 / 物品 | 加工指引 |
|---|---|---|---|
| 简单 | 木棍 | `minecraft:stick` | **1.** 从资源箱拿原木<br>**2.** 把原木在工作台或背包分解成木板<br>**3.** 用 2 木板合 4 木棍 |
| 简单 | 面包 | `minecraft:bread` | **1.** 用 3 小麦（资源箱）在工作台合成 |
| 简单 | 火把 | `minecraft:torch` | **1.** 原木→木板→木棍<br>**2.** 镐挖煤矿石得煤炭<br>**3.** 用 1 木棍+1 煤炭在工作台合成 4 个火把 |
| 简单 | 工作台 | `minecraft:crafting_table` | **1.** 从资源箱拿 1 块原木<br>**2.** 把原木分解成 4 块木板，再用 4 块木板在背包或工作台合成工作台 |
| 简单 | 木镐 | `minecraft:wooden_pickaxe` | **1.** 原木→木板→木棍<br>**2.** 用 3 木板+2 木棍在工作台按镐形合成 |
| 简单 | 箱子 | `minecraft:chest` | **1.** 准备原木→木板<br>**2.** 用 8 木板在工作台围一圈合成 |
| 简单 | 玻璃 | `minecraft:glass` | **1.** 沙子（资源箱）放入熔炉烧炼，木板或煤炭作燃料 |
| 简单 | 烤马铃薯 | `minecraft:baked_potato` | **1.** 马铃薯（资源箱）放入熔炉或烟熏炉烤制，木板或煤炭作燃料 |
| 简单 | 熟牛排 | `minecraft:cooked_beef` | **1.** 生牛肉（资源箱）放入熔炉或烟熏炉烤制，木板或煤炭作燃料 |
| 中等 | 石砖 | `minecraft:stone_bricks` | **1.** 镐挖石头节点得圆石<br>**2.** 熔炉烧成石头（木板或煤炭作燃料）<br>**3.** 切石机切成石砖（或 4 石头合成 4 石砖） |
| 中等 | 铁锭 | `minecraft:iron_ingot` | **1.** 镐挖粗铁块节点得粗铁块<br>**2.** 工作台拆成 9 粗铁<br>**3.** 熔炉或高炉烧成铁锭（木板或煤炭作燃料） |
| 中等 | 铁剑 | `minecraft:iron_sword` | **1.** 镐挖粗铁块→工作台拆 9 粗铁→熔炉或高炉烧成铁锭（木板或煤炭作燃料）<br>**2.** 用 2 铁锭+1 木棍在工作台按剑形合成 |
| 中等 | 铁桶 | `minecraft:bucket[!custom_data~{workshop_tool:1}]` | **1.** 镐挖粗铁块→工作台拆 9 粗铁→熔炉或高炉烧铁锭（木板或煤炭作燃料）<br>**2.** 用 3 铁锭在工作台按凹形合成铁桶（不可用工具箱的桶） |
| 简单 | 弓 | `minecraft:bow` | **1.** 用 3 木棍（木板合成）+3 线（资源箱）在工作台合成 |
| 中等 | 蛋糕 | `minecraft:cake` | **1.** 甘蔗（资源箱）在工作台合成糖<br>**2.** 用 3 牛奶桶（资源箱）+2 糖+1 鸡蛋（资源箱）+3 小麦（资源箱）在工作台合成 |
| 中等 | 白色苦力怕旗帜 | `minecraft:white_banner[banner_patterns=[{pattern:"minecraft:creeper",color:"black"}]]` | **1.** 织布机：白色旗帜（资源箱）放旗帜槽，苦力怕旗帜图案（资源箱）放图案槽，黑色染料（资源箱）放染料槽，选苦力怕图案 |
| 中等 | 金苹果 | `minecraft:golden_apple` | **1.** 用 8 金锭（资源箱）+1 苹果（资源箱）在工作台合成 |
| 中等 | 粗制的药水 | `minecraft:potion[potion_contents={potion:"minecraft:awkward"}]` | **1.** 玻璃瓶（工具箱）右键水炼药锅得水瓶<br>**2.** 酿造台燃料槽放烈焰粉（资源箱），水瓶槽放水瓶，材料槽放 1 个下界疣（资源箱），酿 20 秒得粗制的药水 |
| 中等 | 迅捷药水 | `minecraft:potion[potion_contents={potion:"minecraft:swiftness"}]` | **1.** 玻璃瓶（工具箱）右键水炼药锅得水瓶<br>**2.** 酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）酿成粗制<br>**3.** 粗制+糖（甘蔗资源箱合成）酿 20 秒 |
| 中等 | 夜视药水 | `minecraft:potion[potion_contents={potion:"minecraft:night_vision"}]` | **1.** 玻璃瓶（工具箱）右键水炼药锅得水瓶<br>**2.** 酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）酿成粗制<br>**3.** 粗制+金胡萝卜（资源箱）酿 20 秒 |
| 中等 | 抗火药水 | `minecraft:potion[potion_contents={potion:"minecraft:fire_resistance"}]` | **1.** 玻璃瓶（工具箱）右键水炼药锅得水瓶<br>**2.** 酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）酿成粗制<br>**3.** 粗制+岩浆膏（资源箱）酿 20 秒 |
| 中等 | 治疗药水 | `minecraft:potion[potion_contents={potion:"minecraft:healing"}]` | **1.** 玻璃瓶（工具箱）右键水炼药锅得水瓶<br>**2.** 酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）酿成粗制<br>**3.** 粗制+闪烁的西瓜片（资源箱）酿 20 秒 |
| 困难 | 下界合金剑 | `minecraft:netherite_sword` | **1.** 用 2 钻石（镐挖钻石矿）+1 木棍合成钻石剑<br>**2.** 锻造台：钻石剑+下界合金锭（资源箱）+下界合金升级锻造模板（模板箱）升级 |
| 困难 | 铁砧 | `minecraft:anvil` | **1.** 镐挖粗铁块→工作台拆粗铁→熔炉或高炉烧 31 个铁锭（木板或煤炭作燃料）<br>**2.** 用 9 铁锭合铁块×3，3 铁块+4 铁锭在工作台合成铁砧 |
| 简单 | 蜂蜜瓶 | `minecraft:honey_bottle` | **1.** 手持玻璃瓶（工具箱）右键蜂箱（蜂蜜满）得蜂蜜瓶，蜂箱每秒自动补满 |
| 简单 | 紫水晶碎片 | `minecraft:amethyst_shard` | **1.** 镐挖紫水晶簇节点得紫水晶碎片（1 簇掉 4 片），节点会自动恢复 |
| 简单 | 蘑菇煲 | `minecraft:mushroom_stew` | **1.** 锄头（工具箱）采红蘑菇和棕蘑菇<br>**2.** 用 3 木板合 4 木碗<br>**3.** 红蘑菇+棕蘑菇+木碗在工作台合成 |
| 中等 | 红石中继器 | `minecraft:repeater` | **1.** 镐挖红石矿得红石粉<br>**2.** 镐挖石头节点得圆石→熔炉烧成石头（木板或煤炭作燃料）<br>**3.** 木棍+红石粉合红石火把<br>**4.** 用 3 石头+2 红石火把+1 红石粉在工作台合成 |
| 中等 | 绿宝石块 | `minecraft:emerald_block` | **1.** 镐挖绿宝石矿得绿宝石<br>**2.** 用 9 绿宝石在工作台合成 |
| 困难 | 钻石块 | `minecraft:diamond_block` | **1.** 镐挖钻石矿得钻石<br>**2.** 用 9 钻石在工作台合成 |
| 中等 | 活塞 | `minecraft:piston` | **1.** 准备原木→木板<br>**2.** 镐挖粗铁块→拆粗铁→熔炉或高炉烧铁锭（木板或煤炭作燃料）<br>**3.** 镐挖石头节点得圆石、红石矿得红石粉<br>**4.** 用 3 木板+4 圆石+1 铁锭+1 红石粉在工作台合成 |
| 中等 | 黏性活塞 | `minecraft:sticky_piston` | **1.** 先按活塞配方做活塞（3 木板+4 圆石+1 铁锭+1 红石粉）<br>**2.** 活塞+黏液球（资源箱）在工作台合成 |
| 困难 | 侦测器 | `minecraft:observer` | **1.** 镐挖石头节点得圆石、红石矿得红石粉<br>**2.** 用 6 圆石+2 红石粉+1 下界石英（资源箱）在工作台合成 |
| 困难 | 红石比较器 | `minecraft:comparator` | **1.** 镐挖石头节点得圆石→熔炉烧成石头（木板或煤炭作燃料）<br>**2.** 镐挖红石矿得红石粉，木棍+红石粉合红石火把<br>**3.** 用 3 石头+3 红石火把+1 下界石英（资源箱）在工作台合成 |
| 中等 | 漏斗 | `minecraft:hopper` | **1.** 镐挖粗铁块→拆粗铁→熔炉或高炉烧 5 铁锭（木板或煤炭作燃料）<br>**2.** 原木→8 木板围一圈合箱子<br>**3.** 用 5 铁锭+1 箱子在工作台合成 |
| 简单 | 投掷器 | `minecraft:dropper` | **1.** 镐挖石头节点得圆石、红石矿得红石粉<br>**2.** 用 7 圆石+1 红石粉在工作台合成 |
| 困难 | 发射器 | `minecraft:dispenser` | **1.** 镐挖石头节点得圆石、红石矿得红石粉<br>**2.** 用 3 木棍+3 线（资源箱）合成弓<br>**3.** 用 7 圆石+1 弓+1 红石粉在工作台合成 |
| 简单 | 矿车 | `minecraft:minecart` | **1.** 镐挖粗铁块→拆粗铁→熔炉或高炉烧 5 铁锭（木板或煤炭作燃料）<br>**2.** 用 5 铁锭在工作台合成 |
| 困难 | 铁轨 ×16 | `minecraft:rail[count~{min:16}]` | **1.** 镐挖粗铁块→拆粗铁→熔炉或高炉烧 6 铁锭（木板或煤炭作燃料）<br>**2.** 用 6 铁锭+1 木棍在工作台合成 16 个铁轨，手持叠满 16 个再交付 |
| 困难 | 动力铁轨 ×6 | `minecraft:powered_rail[count~{min:6}]` | **1.** 金锭（资源箱或烧粗金块）+红石粉（挖红石矿）+木棍（木板合成）<br>**2.** 用 6 金锭+1 木棍+1 红石粉在工作台合成 6 个动力铁轨 |
| 中等 | 探测铁轨 | `minecraft:detector_rail` | **1.** 镐挖粗铁块→拆粗铁→熔炉或高炉烧 6 铁锭（木板或煤炭作燃料）<br>**2.** 镐挖石头节点得圆石→熔炉烧 2 石头合石质压力板<br>**3.** 镐挖红石矿得红石粉<br>**4.** 用 6 铁锭+1 石质压力板+1 红石粉在工作台合成 |
| 中等 | 阳光探测器 | `minecraft:daylight_detector` | **1.** 沙子（资源箱）熔炉烧成玻璃（木板或煤炭作燃料）<br>**2.** 用 3 玻璃+3 下界石英（资源箱）+3 橡木台阶（3 木板合成 6 台阶）在工作台合成 |
| 简单 | 拉杆 ×4 | `minecraft:lever[count~{min:4}]` | **1.** 镐挖石头节点得圆石<br>**2.** 木棍（木板合成）+圆石在工作台合成 1 个拉杆，需制作 4 个并叠放交付 |
| 简单 | 红石块 | `minecraft:redstone_block` | **1.** 反复用镐挖红石矿节点凑齐 9 个红石粉（每次掉 4~5 个，节点每秒恢复）<br>**2.** 用 9 个红石粉在工作台按 3×3 摆满合成红石块 |
| 中等 | 红石灯 | `minecraft:redstone_lamp` | **1.** 镐挖红石矿得红石粉<br>**2.** 用 4 荧石粉（资源箱）合成 1 荧石<br>**3.** 用 4 红石粉+1 荧石在工作台合成 |
| 简单 | 红石火把 ×8 | `minecraft:redstone_torch[count~{min:8}]` | **1.** 镐挖红石矿得红石粉<br>**2.** 木棍（木板合成）+红石粉在工作台合成 1 个红石火把，需制作 8 个并叠放交付 |
| 简单 | 绊线钩 ×2 | `minecraft:tripwire_hook[count~{min:2}]` | **1.** 镐挖粗铁块→拆粗铁→熔炉或高炉烧铁锭<br>**2.** 木棍（木板合成）+木板<br>**3.** 铁锭+木棍+木板在工作台合成 2 个绊线钩 |
| 困难 | 锋利 III 铁剑 | `minecraft:iron_sword[enchantments~[{enchantments:"minecraft:sharpness",levels:{min:3,max:255}}]]` | **1.** 用 2 铁锭（烧粗铁）+1 木棍合成铁剑<br>**2.** 附魔台 30 级附魔或铁砧用模板箱的锋利 III 附魔书<br>**3.** 经验不足可投掷经验瓶箱的经验之瓶 |
| 中等 | 效率 III 铁镐 | `minecraft:iron_pickaxe[enchantments~[{enchantments:"minecraft:efficiency",levels:{min:3,max:255}}],!custom_data~{workshop_tool:1}]` | **1.** 用 3 铁锭（烧粗铁）+2 木棍合成铁镐<br>**2.** 附魔台 30 级附魔或铁砧用模板箱的效率 III 附魔书<br>**3.** 经验不足可投掷经验瓶箱的经验之瓶<br>**4.** 不可用工具箱的镐 |
| 中等 | 保护 III 铁胸甲 | `minecraft:iron_chestplate[enchantments~[{enchantments:"minecraft:protection",levels:{min:3,max:255}}]]` | **1.** 用 8 铁锭（烧粗铁）在工作台按甲形合成铁胸甲<br>**2.** 附魔台 30 级附魔或铁砧用模板箱的保护 III 附魔书<br>**3.** 经验不足可投掷经验瓶箱的经验之瓶 |
| 中等 | 力量 III 弓 | `minecraft:bow[enchantments~[{enchantments:"minecraft:power",levels:{min:3,max:255}}]]` | **1.** 用 3 木棍+3 线（资源箱）合成弓<br>**2.** 附魔台 30 级附魔或铁砧用模板箱的力量 III 附魔书<br>**3.** 经验不足可投掷经验瓶箱的经验之瓶 |
| 困难 | 耐久 III 钻石镐 | `minecraft:diamond_pickaxe[enchantments~[{enchantments:"minecraft:unbreaking",levels:{min:3,max:255}}]]` | **1.** 用 3 钻石（镐挖钻石矿）+2 木棍合成钻石镐<br>**2.** 附魔台 30 级附魔或铁砧用模板箱的耐久 III 附魔书<br>**3.** 经验不足可投掷经验瓶箱的经验之瓶 |
| 困难 | 穿刺 III 弩 | `minecraft:crossbow[enchantments~[{enchantments:"minecraft:piercing",levels:{min:3,max:255}}]]` | **1.** 弩=3 木棍+1 铁锭+2 线+1 绊线钩（铁锭+木棍+木板）在工作台合成<br>**2.** 附魔台 30 级附魔或铁砧用模板箱的穿刺 III 附魔书<br>**3.** 经验不足可投掷经验瓶箱的经验之瓶 |
| 简单 | 盾牌 | `minecraft:shield` | **1.** 准备原木→木板<br>**2.** 镐挖粗铁块→拆粗铁→熔炉或高炉烧铁锭<br>**3.** 用 6 木板+1 铁锭在工作台合成 |
| 困难 | 弩 | `minecraft:crossbow` | **1.** 用 3 木棍+1 铁锭（烧粗铁）+2 线（资源箱）+1 绊线钩（铁锭+木棍+木板）在工作台合成 |
| 简单 | 铁镐 | `minecraft:iron_pickaxe[!custom_data~{workshop_tool:1}]` | **1.** 镐挖粗铁块→拆粗铁→熔炉或高炉烧 3 铁锭（木板或煤炭作燃料）<br>**2.** 用 3 铁锭+2 木棍在工作台合成（不可用工具箱的镐） |
| 中等 | 钻石剑 | `minecraft:diamond_sword` | **1.** 镐挖钻石矿得 2 钻石<br>**2.** 用 2 钻石+1 木棍在工作台合成 |
| 中等 | 铁头盔（铁锭哨兵纹饰） | `minecraft:iron_helmet[trim~{material:"minecraft:iron",pattern:"minecraft:sentry"}]` | **1.** 用 5 铁锭（烧粗铁）合成铁头盔<br>**2.** 锻造台放入铁头盔+哨兵盔甲纹饰模板（模板箱），材料槽放铁锭 1 个（烧粗铁获得）<br>提示：本单要求纹饰材料为铁锭，使用其他材料将无法交付 |
| 中等 | 铁胸甲（金锭沙丘纹饰） | `minecraft:iron_chestplate[trim~{material:"minecraft:gold",pattern:"minecraft:dune"}]` | **1.** 用 8 铁锭（烧粗铁）合成铁胸甲<br>**2.** 锻造台放入铁胸甲+沙丘盔甲纹饰模板（模板箱），材料槽放金锭 1 个（资源箱或烧粗金获得）<br>提示：本单要求纹饰材料为金锭，使用其他材料将无法交付 |
| 中等 | 铁护腿（红石粉海岸纹饰） | `minecraft:iron_leggings[trim~{material:"minecraft:redstone",pattern:"minecraft:coast"}]` | **1.** 用 7 铁锭（烧粗铁）合成铁护腿<br>**2.** 锻造台放入铁护腿+海岸盔甲纹饰模板（模板箱），材料槽放红石粉 1 个（挖红石矿获得）<br>提示：本单要求纹饰材料为红石粉，使用其他材料将无法交付 |
| 中等 | 铁靴子（绿宝石荒野纹饰） | `minecraft:iron_boots[trim~{material:"minecraft:emerald",pattern:"minecraft:wild"}]` | **1.** 用 4 铁锭（烧粗铁）合成铁靴子<br>**2.** 锻造台放入铁靴子+荒野盔甲纹饰模板（模板箱），材料槽放绿宝石 1 个（挖绿宝石矿获得）<br>提示：本单要求纹饰材料为绿宝石，使用其他材料将无法交付 |
| 困难 | 钻石头盔（紫水晶碎片监守纹饰） | `minecraft:diamond_helmet[trim~{material:"minecraft:amethyst",pattern:"minecraft:ward"}]` | **1.** 用 5 钻石（挖钻石矿）合成钻石头盔<br>**2.** 锻造台放入钻石头盔+监守盔甲纹饰模板（模板箱），材料槽放紫水晶碎片 1 个（挖紫水晶簇获得）<br>提示：本单要求纹饰材料为紫水晶碎片，使用其他材料将无法交付 |
| 困难 | 钻石胸甲（青金石潮汐纹饰） | `minecraft:diamond_chestplate[trim~{material:"minecraft:lapis",pattern:"minecraft:tide"}]` | **1.** 用 8 钻石（挖钻石矿）合成钻石胸甲<br>**2.** 锻造台放入钻石胸甲+潮汐盔甲纹饰模板（模板箱），材料槽放青金石 1 个（挖青金石矿获得）<br>提示：本单要求纹饰材料为青金石，使用其他材料将无法交付 |
| 困难 | 钻石护腿（钻石眼眸纹饰） | `minecraft:diamond_leggings[trim~{material:"minecraft:diamond",pattern:"minecraft:eye"}]` | **1.** 用 7 钻石（挖钻石矿）合成钻石护腿<br>**2.** 锻造台放入钻石护腿+眼眸盔甲纹饰模板（模板箱），材料槽放钻石 1 个（挖钻石矿获得）<br>提示：本单要求纹饰材料为钻石，使用其他材料将无法交付 |
| 困难 | 钻石靴子（下界合金锭猪鼻纹饰） | `minecraft:diamond_boots[trim~{material:"minecraft:netherite",pattern:"minecraft:snout"}]` | **1.** 用 4 钻石（挖钻石矿）合成钻石靴子<br>**2.** 锻造台放入钻石靴子+猪鼻盔甲纹饰模板（模板箱），材料槽放下界合金锭 1 个（资源箱获取）<br>提示：本单要求纹饰材料为下界合金锭，使用其他材料将无法交付 |
| 中等 | 力量药水 | `minecraft:potion[potion_contents={potion:"minecraft:strength"}]` | **1.** 玻璃瓶（工具箱）右键水炼药锅得水瓶<br>**2.** 酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）酿成粗制<br>**3.** 粗制+烈焰粉（资源箱，也作燃料）酿 20 秒 |
| 中等 | 再生药水 | `minecraft:potion[potion_contents={potion:"minecraft:regeneration"}]` | **1.** 玻璃瓶（工具箱）右键水炼药锅得水瓶<br>**2.** 酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）酿成粗制<br>**3.** 粗制+恶魂之泪（资源箱）酿 20 秒 |
| 中等 | 跳跃药水 | `minecraft:potion[potion_contents={potion:"minecraft:leaping"}]` | **1.** 玻璃瓶（工具箱）右键水炼药锅得水瓶<br>**2.** 酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）酿成粗制<br>**3.** 粗制+兔子脚（资源箱）酿 20 秒 |
| 中等 | 水肺药水 | `minecraft:potion[potion_contents={potion:"minecraft:water_breathing"}]` | **1.** 玻璃瓶（工具箱）右键水炼药锅得水瓶<br>**2.** 酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）酿成粗制<br>**3.** 粗制+河豚（资源箱）酿 20 秒 |
| 中等 | 剧毒药水 | `minecraft:potion[potion_contents={potion:"minecraft:poison"}]` | **1.** 玻璃瓶（工具箱）右键水炼药锅得水瓶<br>**2.** 酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）酿成粗制<br>**3.** 粗制+蜘蛛眼（资源箱）酿 20 秒 |
| 困难 | 隐身药水 | `minecraft:potion[potion_contents={potion:"minecraft:invisibility"}]` | **1.** 玻璃瓶（工具箱）右键水炼药锅得水瓶<br>**2.** 酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）酿成粗制<br>**3.** 粗制+金胡萝卜（资源箱）酿成夜视<br>**4.** 夜视+发酵蛛眼（资源箱）腐化成隐身 |
| 困难 | 延长版迅捷药水 | `minecraft:potion[potion_contents={potion:"minecraft:long_swiftness"}]` | **1.** 玻璃瓶（工具箱）右键水炼药锅得水瓶<br>**2.** 酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）→粗制<br>**3.** 粗制+糖（甘蔗合成）→迅捷<br>**4.** 迅捷+红石粉（挖红石矿）→延长版 |
| 困难 | 延长版夜视药水 | `minecraft:potion[potion_contents={potion:"minecraft:long_night_vision"}]` | **1.** 玻璃瓶（工具箱）右键水炼药锅得水瓶<br>**2.** 酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）→粗制<br>**3.** 粗制+金胡萝卜（资源箱）→夜视<br>**4.** 夜视+红石粉（挖红石矿）→延长版 |
| 困难 | 延长版抗火药水 | `minecraft:potion[potion_contents={potion:"minecraft:long_fire_resistance"}]` | **1.** 玻璃瓶（工具箱）右键水炼药锅得水瓶<br>**2.** 酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）→粗制<br>**3.** 粗制+岩浆膏（资源箱）→抗火<br>**4.** 抗火+红石粉（挖红石矿）→延长版 |
| 困难 | 增强版治疗药水 | `minecraft:potion[potion_contents={potion:"minecraft:strong_healing"}]` | **1.** 玻璃瓶（工具箱）右键水炼药锅得水瓶<br>**2.** 酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）→粗制<br>**3.** 粗制+闪烁的西瓜片（资源箱）→治疗<br>**4.** 治疗+荧石粉（资源箱）→增强版 |
| 困难 | 增强版迅捷药水 | `minecraft:potion[potion_contents={potion:"minecraft:strong_swiftness"}]` | **1.** 玻璃瓶（工具箱）右键水炼药锅得水瓶<br>**2.** 酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）→粗制<br>**3.** 粗制+糖（甘蔗合成）→迅捷<br>**4.** 迅捷+荧石粉（资源箱）→增强版 |
| 困难 | 增强版力量药水 | `minecraft:potion[potion_contents={potion:"minecraft:strong_strength"}]` | **1.** 玻璃瓶（工具箱）右键水炼药锅得水瓶<br>**2.** 酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）→粗制<br>**3.** 粗制+烈焰粉（资源箱）→力量<br>**4.** 力量+荧石粉（资源箱）→增强版 |
| 困难 | 喷溅型迅捷药水 | `minecraft:splash_potion[potion_contents={potion:"minecraft:swiftness"}]` | **1.** 玻璃瓶（工具箱）右键水炼药锅得水瓶<br>**2.** 酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）→粗制<br>**3.** 粗制+糖（甘蔗合成）→迅捷<br>**4.** 迅捷+火药（资源箱）→喷溅型 |
| 困难 | 喷溅型治疗药水 | `minecraft:splash_potion[potion_contents={potion:"minecraft:healing"}]` | **1.** 玻璃瓶（工具箱）右键水炼药锅得水瓶<br>**2.** 酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）→粗制<br>**3.** 粗制+闪烁的西瓜片（资源箱）→治疗<br>**4.** 治疗+火药（资源箱）→喷溅型 |
| 困难 | 喷溅型抗火药水 | `minecraft:splash_potion[potion_contents={potion:"minecraft:fire_resistance"}]` | **1.** 玻璃瓶（工具箱）右键水炼药锅得水瓶<br>**2.** 酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）→粗制<br>**3.** 粗制+岩浆膏（资源箱）→抗火<br>**4.** 抗火+火药（资源箱）→喷溅型 |
| 困难 | 滞留型迅捷药水 | `minecraft:lingering_potion[potion_contents={potion:"minecraft:swiftness"}]` | **1.** 玻璃瓶（工具箱）右键水炼药锅得水瓶<br>**2.** 酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）→粗制<br>**3.** 粗制+糖（甘蔗合成）→迅捷<br>**4.** 迅捷+火药（资源箱）→喷溅型<br>**5.** 喷溅型+龙息（资源箱）→滞留型 |
| 困难 | 滞留型夜视药水 | `minecraft:lingering_potion[potion_contents={potion:"minecraft:night_vision"}]` | **1.** 玻璃瓶（工具箱）右键水炼药锅得水瓶<br>**2.** 酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）→粗制<br>**3.** 粗制+金胡萝卜（资源箱）→夜视<br>**4.** 夜视+火药（资源箱）→喷溅型<br>**5.** 喷溅型+龙息（资源箱）→滞留型 |
| 困难 | 治疗之箭 ×8 | `minecraft:tipped_arrow[potion_contents={potion:"minecraft:healing"},count~{min:8}]` | **1.** 玻璃瓶（工具箱）右键水炼药锅得水瓶<br>**2.** 酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）→粗制<br>**3.** 粗制+闪烁的西瓜片（资源箱）→治疗<br>**4.** 治疗+火药（资源箱）→喷溅型<br>**5.** 喷溅型+龙息（资源箱）→滞留型<br>**6.** 滞留型治疗药水+8 支箭（资源箱）在工作台合成 8 支治疗之箭 |
| 简单 | 曲奇 ×8 | `minecraft:cookie[count~{min:8}]` | **1.** 用 2 小麦（资源箱）+1 可可豆（资源箱）在工作台横排合成 8 个曲奇，全部叠放交付 |
| 简单 | 南瓜派 | `minecraft:pumpkin_pie` | **1.** 南瓜（资源箱）+糖（甘蔗资源箱合成）+鸡蛋（资源箱）在工作台合成 |
| 中等 | 甜菜汤 | `minecraft:beetroot_soup` | **1.** 用 3 木板合成 4 木碗<br>**2.** 用 1 木碗+6 甜菜根（资源箱）在工作台合成 |
| 简单 | 熟鸡肉 | `minecraft:cooked_chicken` | **1.** 生鸡肉（资源箱）放入熔炉或烟熏炉烤制，木板或煤炭作燃料 |
| 中等 | 熟羊肉 ×4 | `minecraft:cooked_mutton[count~{min:4}]` | **1.** 生羊肉（资源箱）放入熔炉或烟熏炉烤制 4 个（木板或煤炭作燃料），手持叠放 4 个交付 |
| 简单 | 熟猪排 | `minecraft:cooked_porkchop` | **1.** 生猪排（资源箱）放入熔炉或烟熏炉烤制，木板或煤炭作燃料 |
| 中等 | 白色羊毛 ×8 | `minecraft:white_wool[count~{min:8}]` | **1.** 用 4 线（资源箱）在工作台合成 1 个白色羊毛，需制作 8 个（共 32 线）并叠放交付 |
| 简单 | 白色床 | `minecraft:white_bed` | **1.** 用 4 线（资源箱）合成白色羊毛，3 白色羊毛+3 木板在工作台合成白色床（共需 12 线） |
| 中等 | 黑色床 | `minecraft:black_bed` | **1.** 先做白色床（3 白色羊毛+3 木板，羊毛由 4 线合成）<br>**2.** 白色床+黑色染料（资源箱）在工作台染色<br>**3.** 或 3 黑色羊毛（白色羊毛+黑染料）+3 木板合成 |
| 简单 | 白色地毯 ×3 | `minecraft:white_carpet[count~{min:3}]` | **1.** 用 4 线（资源箱）合成 1 白色羊毛<br>**2.** 用 2 白色羊毛在工作台合成 3 个白色地毯 |
| 中等 | 黑色地毯 ×3 | `minecraft:black_carpet[count~{min:3}]` | **1.** 白色羊毛（4 线合成）+黑色染料（资源箱）合成黑色羊毛<br>**2.** 用 2 黑色羊毛在工作台合成 3 个黑色地毯（或 2 白色羊毛合成 3 白地毯后逐张用黑染料染黑） |
| 简单 | 物品展示框 | `minecraft:item_frame` | **1.** 用 8 木棍（木板合成）+1 皮革（资源箱）在工作台合成 |
| 简单 | 画 | `minecraft:painting` | **1.** 用 8 木棍（木板合成）+1 白色羊毛（4 线资源箱合成）在工作台合成 |
| 中等 | 黑色羊毛 ×4 | `minecraft:black_wool[count~{min:4}]` | **1.** 白色羊毛（4 线资源箱合成）+黑色染料（资源箱）合成 1 个黑色羊毛，需制作 4 个并叠放交付 |
| 中等 | 黑色旗帜 ×4 | `minecraft:black_banner[count~{min:4}]` | **1.** 白色羊毛（4 线合成）+黑色染料（资源箱）合成黑色羊毛<br>**2.** 用 6 黑色羊毛+1 木棍合成 1 面黑色旗帜，需制作 4 面并叠放交付 |
| 简单 | 制图台 | `minecraft:cartography_table` | **1.** 用 2 纸（资源箱）+4 木板（原木合成）在工作台合成 |
| 困难 | 书架 | `minecraft:bookshelf` | **1.** 用 6 木板（原木合成）+3 本书<br>**2.** 每本书=3 纸（资源箱）+1 皮革（资源箱）在工作台合成<br>**3.** 用 6 木板+3 书在工作台合成书架 |
| 中等 | 铁头盔（铜锭镶铆纹饰） | `minecraft:iron_helmet[trim~{material:"minecraft:copper",pattern:"minecraft:bolt"}]` | **1.** 用 5 铁锭（烧粗铁）合成铁头盔<br>**2.** 锻造台放入铁头盔+镶铆盔甲纹饰模板（模板箱），材料槽放铜锭 1 个（挖粗铜块节点，粗铜块拆粗铜后熔炼成铜锭）<br>提示：本单要求纹饰材料为铜锭，使用其他材料将无法交付 |
| 中等 | 铁护腿（下界石英涡流纹饰） | `minecraft:iron_leggings[trim~{material:"minecraft:quartz",pattern:"minecraft:flow"}]` | **1.** 用 7 铁锭（烧粗铁）合成铁护腿<br>**2.** 锻造台放入铁护腿+涡流盔甲纹饰模板（模板箱），材料槽放下界石英 1 个（资源箱获取）<br>提示：本单要求纹饰材料为下界石英，使用其他材料将无法交付 |
| 中等 | 铁护腿（金锭雇主纹饰） | `minecraft:iron_leggings[trim~{material:"minecraft:gold",pattern:"minecraft:host"}]` | **1.** 用 7 铁锭（烧粗铁）合成铁护腿<br>**2.** 锻造台放入铁护腿+雇主盔甲纹饰模板（模板箱），材料槽放金锭 1 个（资源箱或烧粗金获得）<br>提示：本单要求纹饰材料为金锭，使用其他材料将无法交付 |
| 中等 | 铁靴子（红石粉牧民纹饰） | `minecraft:iron_boots[trim~{material:"minecraft:redstone",pattern:"minecraft:raiser"}]` | **1.** 用 4 铁锭（烧粗铁）合成铁靴子<br>**2.** 锻造台放入铁靴子+牧民盔甲纹饰模板（模板箱），材料槽放红石粉 1 个（挖红石矿获得）<br>提示：本单要求纹饰材料为红石粉，使用其他材料将无法交付 |
| 困难 | 钻石头盔（绿宝石肋骨纹饰） | `minecraft:diamond_helmet[trim~{material:"minecraft:emerald",pattern:"minecraft:rib"}]` | **1.** 用 5 钻石（挖钻石矿）合成钻石头盔<br>**2.** 锻造台放入钻石头盔+肋骨盔甲纹饰模板（模板箱），材料槽放绿宝石 1 个（挖绿宝石矿获得）<br>提示：本单要求纹饰材料为绿宝石，使用其他材料将无法交付 |
| 困难 | 钻石胸甲（铜锭塑造纹饰） | `minecraft:diamond_chestplate[trim~{material:"minecraft:copper",pattern:"minecraft:shaper"}]` | **1.** 用 8 钻石（挖钻石矿）合成钻石胸甲<br>**2.** 锻造台放入钻石胸甲+塑造盔甲纹饰模板（模板箱），材料槽放铜锭 1 个（挖粗铜块节点，粗铜块拆粗铜后熔炼成铜锭）<br>提示：本单要求纹饰材料为铜锭，使用其他材料将无法交付 |
| 困难 | 钻石护腿（青金石尖塔纹饰） | `minecraft:diamond_leggings[trim~{material:"minecraft:lapis",pattern:"minecraft:spire"}]` | **1.** 用 7 钻石（挖钻石矿）合成钻石护腿<br>**2.** 锻造台放入钻石护腿+尖塔盔甲纹饰模板（模板箱），材料槽放青金石 1 个（挖青金石矿获得）<br>提示：本单要求纹饰材料为青金石，使用其他材料将无法交付 |
| 中等 | 铁头盔（钻石恼鬼纹饰） | `minecraft:iron_helmet[trim~{material:"minecraft:diamond",pattern:"minecraft:vex"}]` | **1.** 用 5 铁锭（烧粗铁）合成铁头盔<br>**2.** 锻造台放入铁头盔+恼鬼盔甲纹饰模板（模板箱），材料槽放钻石 1 个（挖钻石矿获得）<br>提示：本单要求纹饰材料为钻石，使用其他材料将无法交付 |
| 中等 | 铁靴子（紫水晶碎片向导纹饰） | `minecraft:iron_boots[trim~{material:"minecraft:amethyst",pattern:"minecraft:wayfinder"}]` | **1.** 用 4 铁锭（烧粗铁）合成铁靴子<br>**2.** 锻造台放入铁靴子+向导盔甲纹饰模板（模板箱），材料槽放紫水晶碎片 1 个（挖紫水晶簇获得）<br>提示：本单要求纹饰材料为紫水晶碎片，使用其他材料将无法交付 |
| 困难 | 钻石靴子（下界石英幽静纹饰） | `minecraft:diamond_boots[trim~{material:"minecraft:quartz",pattern:"minecraft:silence"}]` | **1.** 用 4 钻石（挖钻石矿）合成钻石靴子<br>**2.** 锻造台放入钻石靴子+幽静盔甲纹饰模板（模板箱），材料槽放下界石英 1 个（资源箱获取）<br>提示：本单要求纹饰材料为下界石英，使用其他材料将无法交付 |
| 中等 | 铁靴子（金锭哨兵纹饰） | `minecraft:iron_boots[trim~{material:"minecraft:gold",pattern:"minecraft:sentry"}]` | **1.** 用 4 铁锭（烧粗铁）合成铁靴子<br>**2.** 锻造台放入铁靴子+哨兵盔甲纹饰模板（模板箱），材料槽放金锭 1 个（资源箱或烧粗金获得）<br>提示：本单要求纹饰材料为金锭，使用其他材料将无法交付 |
| 中等 | 铁头盔（绿宝石沙丘纹饰） | `minecraft:iron_helmet[trim~{material:"minecraft:emerald",pattern:"minecraft:dune"}]` | **1.** 用 5 铁锭（烧粗铁）合成铁头盔<br>**2.** 锻造台放入铁头盔+沙丘盔甲纹饰模板（模板箱），材料槽放绿宝石 1 个（挖绿宝石矿获得）<br>提示：本单要求纹饰材料为绿宝石，使用其他材料将无法交付 |
| 中等 | 铁护腿（铜锭海岸纹饰） | `minecraft:iron_leggings[trim~{material:"minecraft:copper",pattern:"minecraft:coast"}]` | **1.** 用 7 铁锭（烧粗铁）合成铁护腿<br>**2.** 锻造台放入铁护腿+海岸盔甲纹饰模板（模板箱），材料槽放铜锭 1 个（挖粗铜块节点，粗铜块拆粗铜后熔炼成铜锭）<br>提示：本单要求纹饰材料为铜锭，使用其他材料将无法交付 |
| 中等 | 铁靴子（下界石英荒野纹饰） | `minecraft:iron_boots[trim~{material:"minecraft:quartz",pattern:"minecraft:wild"}]` | **1.** 用 4 铁锭（烧粗铁）合成铁靴子<br>**2.** 锻造台放入铁靴子+荒野盔甲纹饰模板（模板箱），材料槽放下界石英 1 个（资源箱获取）<br>提示：本单要求纹饰材料为下界石英，使用其他材料将无法交付 |
| 困难 | 钻石头盔（金锭监守纹饰） | `minecraft:diamond_helmet[trim~{material:"minecraft:gold",pattern:"minecraft:ward"}]` | **1.** 用 5 钻石（挖钻石矿）合成钻石头盔<br>**2.** 锻造台放入钻石头盔+监守盔甲纹饰模板（模板箱），材料槽放金锭 1 个（资源箱或烧粗金获得）<br>提示：本单要求纹饰材料为金锭，使用其他材料将无法交付 |
| 困难 | 钻石胸甲（红石粉潮汐纹饰） | `minecraft:diamond_chestplate[trim~{material:"minecraft:redstone",pattern:"minecraft:tide"}]` | **1.** 用 8 钻石（挖钻石矿）合成钻石胸甲<br>**2.** 锻造台放入钻石胸甲+潮汐盔甲纹饰模板（模板箱），材料槽放红石粉 1 个（挖红石矿获得）<br>提示：本单要求纹饰材料为红石粉，使用其他材料将无法交付 |
| 困难 | 钻石护腿（绿宝石眼眸纹饰） | `minecraft:diamond_leggings[trim~{material:"minecraft:emerald",pattern:"minecraft:eye"}]` | **1.** 用 7 钻石（挖钻石矿）合成钻石护腿<br>**2.** 锻造台放入钻石护腿+眼眸盔甲纹饰模板（模板箱），材料槽放绿宝石 1 个（挖绿宝石矿获得）<br>提示：本单要求纹饰材料为绿宝石，使用其他材料将无法交付 |
| 困难 | 铁头盔（下界合金锭猪鼻纹饰） | `minecraft:iron_helmet[trim~{material:"minecraft:netherite",pattern:"minecraft:snout"}]` | **1.** 用 5 铁锭（烧粗铁）合成铁头盔<br>**2.** 锻造台放入铁头盔+猪鼻盔甲纹饰模板（模板箱），材料槽放下界合金锭 1 个（资源箱获取）<br>提示：本单要求纹饰材料为下界合金锭，使用其他材料将无法交付 |
| 困难 | 钻石头盔（青金石镶铆纹饰） | `minecraft:diamond_helmet[trim~{material:"minecraft:lapis",pattern:"minecraft:bolt"}]` | **1.** 用 5 钻石（挖钻石矿）合成钻石头盔<br>**2.** 锻造台放入钻石头盔+镶铆盔甲纹饰模板（模板箱），材料槽放青金石 1 个（挖青金石矿获得）<br>提示：本单要求纹饰材料为青金石，使用其他材料将无法交付 |
| 中等 | 铁护腿（紫水晶碎片涡流纹饰） | `minecraft:iron_leggings[trim~{material:"minecraft:amethyst",pattern:"minecraft:flow"}]` | **1.** 用 7 铁锭（烧粗铁）合成铁护腿<br>**2.** 锻造台放入铁护腿+涡流盔甲纹饰模板（模板箱），材料槽放紫水晶碎片 1 个（挖紫水晶簇获得）<br>提示：本单要求纹饰材料为紫水晶碎片，使用其他材料将无法交付 |
| 困难 | 铁靴子（钻石肋骨纹饰） | `minecraft:iron_boots[trim~{material:"minecraft:diamond",pattern:"minecraft:rib"}]` | **1.** 用 4 铁锭（烧粗铁）合成铁靴子<br>**2.** 锻造台放入铁靴子+肋骨盔甲纹饰模板（模板箱），材料槽放钻石 1 个（挖钻石矿获得）<br>提示：本单要求纹饰材料为钻石，使用其他材料将无法交付 |
| 困难 | 钻石头盔（下界石英雇主纹饰） | `minecraft:diamond_helmet[trim~{material:"minecraft:quartz",pattern:"minecraft:host"}]` | **1.** 用 5 钻石（挖钻石矿）合成钻石头盔<br>**2.** 锻造台放入钻石头盔+雇主盔甲纹饰模板（模板箱），材料槽放下界石英 1 个（资源箱获取）<br>提示：本单要求纹饰材料为下界石英，使用其他材料将无法交付 |
| 困难 | 钻石胸甲（铁锭牧民纹饰） | `minecraft:diamond_chestplate[trim~{material:"minecraft:iron",pattern:"minecraft:raiser"}]` | **1.** 用 8 钻石（挖钻石矿）合成钻石胸甲<br>**2.** 锻造台放入钻石胸甲+牧民盔甲纹饰模板（模板箱），材料槽放铁锭 1 个（烧粗铁获得）<br>提示：本单要求纹饰材料为铁锭，使用其他材料将无法交付 |
| 困难 | 钻石护腿（下界合金锭尖塔纹饰） | `minecraft:diamond_leggings[trim~{material:"minecraft:netherite",pattern:"minecraft:spire"}]` | **1.** 用 7 钻石（挖钻石矿）合成钻石护腿<br>**2.** 锻造台放入钻石护腿+尖塔盔甲纹饰模板（模板箱），材料槽放下界合金锭 1 个（资源箱获取）<br>提示：本单要求纹饰材料为下界合金锭，使用其他材料将无法交付 |
| 中等 | 铁头盔（树脂砖塑造纹饰） | `minecraft:iron_helmet[trim~{material:"minecraft:resin",pattern:"minecraft:shaper"}]` | **1.** 用 5 铁锭（烧粗铁）合成铁头盔<br>**2.** 锻造台放入铁头盔+塑造盔甲纹饰模板（模板箱），材料槽放树脂砖 1 个（资源箱新增槽位获取）<br>提示：本单要求纹饰材料为树脂砖，使用其他材料将无法交付 |
| 中等 | 虚弱药水 | `minecraft:potion[potion_contents={potion:"minecraft:weakness"}]` | **1.** 水瓶（玻璃瓶右键水炼药锅）+发酵蛛眼（资源箱）在酿造台直接酿 20 秒得虚弱药水（烈焰粉作燃料） |
| 困难 | 延长版虚弱药水 | `minecraft:potion[potion_contents={potion:"minecraft:long_weakness"}]` | **1.** 先做虚弱药水（水瓶+发酵蛛眼）<br>**2.** 虚弱药水+红石粉（挖红石矿）在酿造台酿 20 秒延长（烈焰粉燃料） |
| 中等 | 迟缓药水 | `minecraft:potion[potion_contents={potion:"minecraft:slowness"}]` | **1.** 粗制药水（水瓶+下界疣，烈焰粉燃料）+糖（甘蔗合成糖）酿迅捷<br>**2.** 迅捷药水+发酵蛛眼（资源箱）腐化酿 20 秒得迟缓药水 |
| 困难 | 延长版迟缓药水 | `minecraft:potion[potion_contents={potion:"minecraft:long_slowness"}]` | **1.** 先做迟缓药水（迅捷+发酵蛛眼）<br>**2.** 迟缓药水+红石粉（挖红石矿）在酿造台酿 20 秒延长（烈焰粉燃料） |
| 困难 | 增强版迟缓药水 | `minecraft:potion[potion_contents={potion:"minecraft:strong_slowness"}]` | **1.** 先做迟缓药水（迅捷+发酵蛛眼）<br>**2.** 迟缓药水+萤石粉（资源箱）在酿造台酿 20 秒升为迟缓 II（烈焰粉燃料） |
| 中等 | 伤害药水 | `minecraft:potion[potion_contents={potion:"minecraft:harming"}]` | **1.** 粗制药水（水瓶+下界疣，烈焰粉燃料）+闪烁的西瓜片（资源箱）酿治疗<br>**2.** 治疗药水+发酵蛛眼（资源箱）腐化酿 20 秒得伤害药水 |
| 困难 | 增强版伤害药水 | `minecraft:potion[potion_contents={potion:"minecraft:strong_harming"}]` | **1.** 先做伤害药水（治疗+发酵蛛眼）<br>**2.** 伤害药水+萤石粉（资源箱）在酿造台酿 20 秒升为伤害 II（烈焰粉燃料） |
| 困难 | 延长版力量药水 | `minecraft:potion[potion_contents={potion:"minecraft:long_strength"}]` | **1.** 先做力量药水（粗制药水+烈焰粉）<br>**2.** 力量药水+红石粉（挖红石矿）在酿造台酿 20 秒延长（烈焰粉燃料） |
| 困难 | 延长版再生药水 | `minecraft:potion[potion_contents={potion:"minecraft:long_regeneration"}]` | **1.** 先做再生药水（粗制药水+恶魂之泪）<br>**2.** 再生药水+红石粉（挖红石矿）在酿造台酿 20 秒延长（烈焰粉燃料） |
| 困难 | 增强版再生药水 | `minecraft:potion[potion_contents={potion:"minecraft:strong_regeneration"}]` | **1.** 先做再生药水（粗制药水+恶魂之泪）<br>**2.** 再生药水+萤石粉（资源箱）在酿造台酿 20 秒升为再生 II（烈焰粉燃料） |
| 困难 | 延长版跳跃药水 | `minecraft:potion[potion_contents={potion:"minecraft:long_leaping"}]` | **1.** 先做跳跃药水（粗制药水+兔子脚）<br>**2.** 跳跃药水+红石粉（挖红石矿）在酿造台酿 20 秒延长（烈焰粉燃料） |
| 困难 | 增强版跳跃药水 | `minecraft:potion[potion_contents={potion:"minecraft:strong_leaping"}]` | **1.** 先做跳跃药水（粗制药水+兔子脚）<br>**2.** 跳跃药水+萤石粉（资源箱）在酿造台酿 20 秒升为跳跃 II（烈焰粉燃料） |
| 困难 | 延长版水肺药水 | `minecraft:potion[potion_contents={potion:"minecraft:long_water_breathing"}]` | **1.** 先做水肺药水（粗制药水+河豚）<br>**2.** 水肺药水+红石粉（挖红石矿）在酿造台酿 20 秒延长（烈焰粉燃料） |
| 困难 | 延长版剧毒药水 | `minecraft:potion[potion_contents={potion:"minecraft:long_poison"}]` | **1.** 先做剧毒药水（粗制药水+蜘蛛眼）<br>**2.** 剧毒药水+红石粉（挖红石矿）在酿造台酿 20 秒延长（烈焰粉燃料） |
| 困难 | 增强版剧毒药水 | `minecraft:potion[potion_contents={potion:"minecraft:strong_poison"}]` | **1.** 先做剧毒药水（粗制药水+蜘蛛眼）<br>**2.** 剧毒药水+萤石粉（资源箱）在酿造台酿 20 秒升为剧毒 II（烈焰粉燃料） |
| 困难 | 延长版隐身药水 | `minecraft:potion[potion_contents={potion:"minecraft:long_invisibility"}]` | **1.** 先做隐身药水（夜视药水+发酵蛛眼）<br>**2.** 隐身药水+红石粉（挖红石矿）在酿造台酿 20 秒延长（烈焰粉燃料） |
| 中等 | 缓降药水 | `minecraft:potion[potion_contents={potion:"minecraft:slow_falling"}]` | **1.** 水瓶（玻璃瓶右键水炼药锅）+下界疣（资源箱）酿粗制药水（烈焰粉燃料）<br>**2.** 粗制药水+幻翼膜（资源箱新槽位）酿 20 秒得缓降药水 |
| 困难 | 延长版缓降药水 | `minecraft:potion[potion_contents={potion:"minecraft:long_slow_falling"}]` | **1.** 先做缓降药水（粗制药水+幻翼膜）<br>**2.** 缓降药水+红石粉（挖红石矿）在酿造台酿 20 秒延长（烈焰粉燃料） |
| 困难 | 喷溅型剧毒药水 | `minecraft:splash_potion[potion_contents={potion:"minecraft:poison"}]` | **1.** 先酿出剧毒药水（粗制药水+蜘蛛眼）<br>**2.** 该药水+火药（资源箱）在酿造台酿 20 秒变为喷溅型剧毒药水 |
| 困难 | 喷溅型力量药水 | `minecraft:splash_potion[potion_contents={potion:"minecraft:strength"}]` | **1.** 先酿出力量药水（粗制药水+烈焰粉）<br>**2.** 该药水+火药（资源箱）在酿造台酿 20 秒变为喷溅型力量药水 |
| 困难 | 喷溅型再生药水 | `minecraft:splash_potion[potion_contents={potion:"minecraft:regeneration"}]` | **1.** 先酿出再生药水（粗制药水+恶魂之泪）<br>**2.** 该药水+火药（资源箱）在酿造台酿 20 秒变为喷溅型再生药水 |
| 困难 | 喷溅型虚弱药水 | `minecraft:splash_potion[potion_contents={potion:"minecraft:weakness"}]` | **1.** 先酿出虚弱药水（水瓶+发酵蛛眼）<br>**2.** 该药水+火药（资源箱）在酿造台酿 20 秒变为喷溅型虚弱药水 |
| 困难 | 喷溅型迟缓药水 | `minecraft:splash_potion[potion_contents={potion:"minecraft:slowness"}]` | **1.** 先酿出迟缓药水（迅捷药水+发酵蛛眼腐化）<br>**2.** 该药水+火药（资源箱）在酿造台酿 20 秒变为喷溅型迟缓药水 |
| 困难 | 喷溅型伤害药水 | `minecraft:splash_potion[potion_contents={potion:"minecraft:harming"}]` | **1.** 先酿出伤害药水（治疗药水+发酵蛛眼腐化）<br>**2.** 该药水+火药（资源箱）在酿造台酿 20 秒变为喷溅型伤害药水 |
| 困难 | 喷溅型跳跃药水 | `minecraft:splash_potion[potion_contents={potion:"minecraft:leaping"}]` | **1.** 先酿出跳跃药水（粗制药水+兔子脚）<br>**2.** 该药水+火药（资源箱）在酿造台酿 20 秒变为喷溅型跳跃药水 |
| 困难 | 喷溅型夜视药水 | `minecraft:splash_potion[potion_contents={potion:"minecraft:night_vision"}]` | **1.** 先酿出夜视药水（粗制药水+金胡萝卜）<br>**2.** 该药水+火药（资源箱）在酿造台酿 20 秒变为喷溅型夜视药水 |
| 困难 | 喷溅型隐身药水 | `minecraft:splash_potion[potion_contents={potion:"minecraft:invisibility"}]` | **1.** 先酿出隐身药水（夜视药水+发酵蛛眼腐化）<br>**2.** 该药水+火药（资源箱）在酿造台酿 20 秒变为喷溅型隐身药水 |
| 困难 | 喷溅型水肺药水 | `minecraft:splash_potion[potion_contents={potion:"minecraft:water_breathing"}]` | **1.** 先酿出水肺药水（粗制药水+河豚）<br>**2.** 该药水+火药（资源箱）在酿造台酿 20 秒变为喷溅型水肺药水 |
| 困难 | 喷溅型缓降药水 | `minecraft:splash_potion[potion_contents={potion:"minecraft:slow_falling"}]` | **1.** 先酿出缓降药水（粗制药水+幻翼膜）<br>**2.** 该药水+火药（资源箱）在酿造台酿 20 秒变为喷溅型缓降药水 |
| 困难 | 滞留型伤害药水 | `minecraft:lingering_potion[potion_contents={potion:"minecraft:harming"}]` | **1.** 先酿出伤害药水（治疗药水+发酵蛛眼腐化）<br>**2.** 该药水+火药（资源箱）变喷溅<br>**3.** 喷溅型伤害药水+龙息（资源箱）在酿造台酿 20 秒得滞留型 |
| 困难 | 滞留型剧毒药水 | `minecraft:lingering_potion[potion_contents={potion:"minecraft:poison"}]` | **1.** 先酿出剧毒药水（粗制药水+蜘蛛眼）<br>**2.** 该药水+火药（资源箱）变喷溅<br>**3.** 喷溅型剧毒药水+龙息（资源箱）在酿造台酿 20 秒得滞留型 |
| 困难 | 滞留型再生药水 | `minecraft:lingering_potion[potion_contents={potion:"minecraft:regeneration"}]` | **1.** 先酿出再生药水（粗制药水+恶魂之泪）<br>**2.** 该药水+火药（资源箱）变喷溅<br>**3.** 喷溅型再生药水+龙息（资源箱）在酿造台酿 20 秒得滞留型 |
| 困难 | 伤害之箭 ×8 | `minecraft:tipped_arrow[potion_contents={potion:"minecraft:harming"},count~{min:8}]` | **1.** 先酿出伤害药水（治疗药水+发酵蛛眼腐化）<br>**2.** 加火药变喷溅<br>**3.** 喷溅药水+龙息（资源箱）变滞留（烈焰粉燃料）<br>**4.** 用 1 个滞留型伤害药水+8 支箭（资源箱）在工作台合成 8 支伤害之箭 ×8，主手叠满 8 支交付 |
| 困难 | 剧毒之箭 ×8 | `minecraft:tipped_arrow[potion_contents={potion:"minecraft:poison"},count~{min:8}]` | **1.** 先酿出剧毒药水（粗制药水+蜘蛛眼）<br>**2.** 加火药变喷溅<br>**3.** 喷溅药水+龙息（资源箱）变滞留（烈焰粉燃料）<br>**4.** 用 1 个滞留型剧毒药水+8 支箭（资源箱）在工作台合成 8 支剧毒之箭 ×8，主手叠满 8 支交付 |
| 中等 | 铁块 | `minecraft:iron_block` | **1.** 用镐挖粗铁块节点，过工作台拆成 9 个粗铁，再逐个用熔炉烧成铁锭（木板或煤炭作燃料）<br>**2.** 用 9 个铁锭在工作台按 3×3 摆满合成铁块 |
| 简单 | 金块 | `minecraft:gold_block` | **1.** 用 9 个金锭（资源箱金锭或粗金熔炼）在工作台按 3×3 摆满合成金块 |
| 中等 | 青金石块 | `minecraft:lapis_block` | **1.** 镐挖青金石矿得青金石<br>**2.** 用 9 个青金石在工作台按 3×3 合成青金石块 |
| 中等 | 紫水晶块 | `minecraft:amethyst_block` | **1.** 镐挖紫水晶簇节点得紫水晶碎片（节点自动恢复）<br>**2.** 用 4 个紫水晶碎片在工作台 2×2 合成紫水晶块 |
| 中等 | 煤炭块 | `minecraft:coal_block` | **1.** 镐挖煤矿石节点得煤炭（节点自动恢复）<br>**2.** 用 9 块煤炭在工作台按 3×3 合成煤炭块 |
| 中等 | 铜块 | `minecraft:copper_block` | **1.** 粗铜块节点用铁镐采集粗铜块<br>**2.** 拆成粗铜<br>**3.** 熔炉烧成铜锭（或资源直接熔炼链）<br>**4.** 用 9 个铜锭在工作台 3×3 合成铜块 |
| 中等 | 切制铜块 | `minecraft:cut_copper` | **1.** 先做铜块（9 铜锭合成）<br>**2.** 用 4 个铜块在工作台 2×2 合成 4 个切制铜块（或用切石机切铜块），交 1 个即可 |
| 中等 | 雕纹石砖 | `minecraft:chiseled_stone_bricks` | **1.** 准备石头（圆石烧炼）<br>**2.** 切石机/工作台做成石砖台阶<br>**3.** 用 2 个石砖台阶在工作台上下叠放合成雕纹石砖（也可用切石机直接切石砖） |
| 简单 | 石砖墙 | `minecraft:stone_brick_wall` | **1.** 圆石烧炼成石头<br>**2.** 做成石砖（4 石头 2×2 合成或切石机切）<br>**3.** 石砖在工作台/切石机做成石砖墙 |
| 简单 | 石砖台阶 | `minecraft:stone_brick_slab` | **1.** 圆石烧炼成石头再做成石砖<br>**2.** 石砖在工作台 3 块横排合成 6 个石砖台阶（或切石机切石砖直接得石砖台阶） |
| 中等 | 石砖楼梯 | `minecraft:stone_brick_stairs` | **1.** 圆石烧炼成石头再做成石砖<br>**2.** 石砖在工作台按楼梯形合成石砖楼梯（或切石机切石砖） |
| 简单 | 圆石台阶 | `minecraft:cobblestone_slab` | **1.** 镐挖石头节点得圆石<br>**2.** 用 3 个圆石在工作台横排合成 6 个圆石台阶（或切石机直接切圆石） |
| 简单 | 圆石楼梯 | `minecraft:cobblestone_stairs` | **1.** 镐挖石头节点得圆石<br>**2.** 圆石在工作台按楼梯形摆 6 个合成 4 个圆石楼梯（或切石机切圆石） |
| 简单 | 圆石墙 | `minecraft:cobblestone_wall` | **1.** 镐挖石头节点得圆石<br>**2.** 用 6 个圆石在工作台分两行各 3 个合成圆石墙 |
| 简单 | 石英块 | `minecraft:quartz_block` | **1.** 资源箱取出下界石英<br>**2.** 用 4 个下界石英在工作台 2×2 合成石英块 |
| 中等 | 雕纹石英块 | `minecraft:chiseled_quartz_block` | **1.** 用 4 个下界石英在工作台 2×2 合成石英块<br>**2.** 用 3 个石英块横排合成 6 个石英台阶（或用切石机切石英块）<br>**3.** 用 2 个石英台阶上下叠放合成雕纹石英块（也可用切石机直接切石英块） |
| 中等 | 石英砖 | `minecraft:quartz_bricks` | **1.** 下界石英在工作台合成石英块（4 石英 2×2）<br>**2.** 用 4 个石英块在工作台 2×2 摆满合成 4 个石英砖 |
| 中等 | 平滑石英块 | `minecraft:smooth_quartz` | **1.** 下界石英在工作台合成石英块<br>**2.** 把石英块放进熔炉用木板/煤炭作燃料烧炼成平滑石英块 |
| 简单 | 干草捆 | `minecraft:hay_block` | **1.** 资源箱取小麦<br>**2.** 用 9 个小麦在工作台按 3×3 摆满合成干草捆 |
| 简单 | 黏液块 | `minecraft:slime_block` | **1.** 资源箱取黏液球<br>**2.** 用 9 个黏液球在工作台按 3×3 摆满合成黏液块 |
| 简单 | 岩浆块 | `minecraft:magma_block` | **1.** 资源箱取岩浆膏<br>**2.** 用 4 个岩浆膏在工作台 2×2 合成岩浆块 |
| 中等 | 铁栏杆 | `minecraft:iron_bars` | **1.** 粗铁块拆粗铁烧铁锭<br>**2.** 用 6 个铁锭在工作台按两行各 3 个合成 16 根铁栏杆，交 1 根即可 |
| 中等 | 雕纹铜块 | `minecraft:chiseled_copper` | **1.** 铜锭合成铜块<br>**2.** 铜块切成切制铜块再做台阶<br>**3.** 用 2 个切制铜台阶上下叠放合成雕纹铜块（或用切石机逐步切制） |
| 中等 | 切制铜台阶 | `minecraft:cut_copper_slab` | **1.** 先做铜块再合成切制铜块<br>**2.** 用 3 个切制铜块横排合成切制铜台阶（或切石机切切制铜块） |
| 中等 | 切制铜楼梯 | `minecraft:cut_copper_stairs` | **1.** 先做铜块再合成切制铜块<br>**2.** 切制铜块在工作台按楼梯形合成切制铜楼梯（或切石机切） |
| 中等 | 铜格栅 | `minecraft:copper_grate` | **1.** 铜锭合成铜块<br>**2.** 铜块用切石机切成铜格栅（或按铜格栅配方合成） |
| 简单 | 石头台阶 | `minecraft:stone_slab` | **1.** 镐挖石头节点得圆石<br>**2.** 圆石入熔炉用木板/煤炭作燃料烧成石头<br>**3.** 用 3 个石头横排合成 6 个石头台阶（或切石机切石头） |
| 中等 | 平滑石头台阶 | `minecraft:smooth_stone_slab` | **1.** 圆石入熔炉烧成石头<br>**2.** 石头再入熔炉复烧成平滑石头（或切石机处理）<br>**3.** 平滑石头做成平滑石头台阶 |
| 中等 | TNT | `minecraft:tnt` | **1.** 在工作台合成 TNT：四角与中心共 5 格放火药（资源箱），四条边共 4 格放沙（资源箱），棋盘格交错摆满 |
| 中等 | 炼药锅 | `minecraft:cauldron` | **1.** 粗铁烧铁锭<br>**2.** 用 7 个铁锭在工作台围成 U 形（左 3 中底 1 右 3）合成炼药锅 |
| 简单 | 音符盒 | `minecraft:note_block` | **1.** 原木做木板<br>**2.** 用 8 块木板围一圈中间放红石粉（挖红石矿）合成音符盒 |
| 中等 | 唱片机 | `minecraft:jukebox` | **1.** 原木做木板<br>**2.** 用 8 块木板围一圈中间放 1 颗钻石（挖钻石矿）合成唱片机 |
| 中等 | 指南针 | `minecraft:compass` | **1.** 铁锭（烧粗铁）+红石粉（挖红石矿）：4 个铁锭菱形围住中央 1 个红石粉在工作台合成指南针 |
| 中等 | 时钟 | `minecraft:clock` | **1.** 金锭（资源箱）+红石粉（挖红石矿）：4 个金锭围一圈中央放 1 个红石粉在工作台合成时钟 |
| 中等 | 激活铁轨 | `minecraft:activator_rail` | **1.** 用木棍（木板合成）+红石粉（挖红石矿）合成红石火把<br>**2.** 用 6 铁锭（烧粗铁）+2 木棍+1 红石火把在工作台按配方合成 6 个激活铁轨，交 1 个即可 |
| 困难 | 漏斗矿车 | `minecraft:hopper_minecart` | **1.** 先做漏斗（铁锭+箱子）和矿车（5 铁锭 U 形）<br>**2.** 漏斗+矿车在工作台/背包直接合成漏斗矿车 |
| 困难 | 运输矿车 | `minecraft:chest_minecart` | **1.** 先做箱子（8 木板围圈）和矿车（5 铁锭 U 形）<br>**2.** 箱子+矿车直接合成运输矿车 |
| 中等 | 剪刀 | `minecraft:shears` | **1.** 准备铁锭（烧粗铁）<br>**2.** 用 2 个铁锭斜放（左下右上）在工作台或背包合成剪刀 |
| 中等 | 钓鱼竿 | `minecraft:fishing_rod` | **1.** 在工作台合成钓鱼竿：3 木棍从右上到左下斜排，最右列中、下两格放 2 条线（资源箱） |
| 中等 | 铁斧 | `minecraft:iron_axe` | **1.** 铁锭（烧粗铁）+木棍：3 铁锭+2 木棍在工作台按斧形合成铁斧 |
| 中等 | 铁锹 | `minecraft:iron_shovel` | **1.** 在工作台合成铁锹：中间一列从上到下依次放 1 个铁锭（烧粗铁）和 2 根木棍 |
| 中等 | 铜镐 | `minecraft:copper_pickaxe` | **1.** 铜锭（粗铜熔炼）+木棍：3 铜锭+2 木棍按镐形合成铜镐（配方已解锁） |
| 中等 | 铜剑 | `minecraft:copper_sword` | **1.** 铜锭（粗铜熔炼）+木棍：2 铜锭+1 木棍按剑形竖排合成铜剑（配方已解锁） |
| 中等 | 切石机 | `minecraft:stonecutter` | **1.** 石头（圆石烧炼）+铁锭（烧粗铁）：3 石头横排+上方中央 1 铁锭在工作台合成切石机 |
| 中等 | 烟熏炉 | `minecraft:smoker` | **1.** 先用 8 个圆石在工作台围一圈留中合成熔炉<br>**2.** 熔炉放中间，上下左右各放 1 块原木（共 4 块，十字形）合成烟熏炉 |
| 简单 | 熔炉 | `minecraft:furnace` | **1.** 镐挖石头节点得圆石<br>**2.** 用 8 个圆石在工作台围一圈中间留空合成熔炉 |
| 困难 | 锋利 III 下界合金斧 | `minecraft:netherite_axe[enchantments~[{enchantments:"minecraft:sharpness",levels:{min:3,max:255}}]]` | **1.** 底材：2 钻石+1 木棍合成钻石斧（钻石斧配方已解锁）<br>**2.** 锻造台用钻石斧+下界合金锭（资源箱）+下界合金升级模板（模板箱）升级为下界合金斧<br>**3.** 铁砧把底材与模板箱的锋利 III 附魔书敲合（经验不够可投掷经验瓶箱经验瓶，允许额外附魔） |
| 困难 | 效率 III 下界合金镐 | `minecraft:netherite_pickaxe[enchantments~[{enchantments:"minecraft:efficiency",levels:{min:3,max:255}}]]` | **1.** 底材：3 钻石+2 木棍合成钻石镐，锻造台加下界合金锭与下界合金升级模板（模板箱）升级为下界合金镐<br>**2.** 铁砧把底材与模板箱的效率 III 附魔书敲合（经验不够可投掷经验瓶箱经验瓶，允许额外附魔） |
| 困难 | 耐久 III 下界合金锹 | `minecraft:netherite_shovel[enchantments~[{enchantments:"minecraft:unbreaking",levels:{min:3,max:255}}]]` | **1.** 底材：1 钻石+2 木棍合成钻石锹（钻石锹配方已解锁）<br>**2.** 锻造台用下界合金锭与下界合金升级模板升级为下界合金锹<br>**3.** 铁砧把底材与模板箱的耐久 III 附魔书敲合（经验不够可投掷经验瓶箱经验瓶，允许额外附魔） |
| 中等 | 锋利 III 金剑 | `minecraft:golden_sword[enchantments~[{enchantments:"minecraft:sharpness",levels:{min:3,max:255}}]]` | **1.** 底材：2 金锭（资源箱）+1 木棍在工作台合成金剑（金剑配方已解锁）<br>**2.** 铁砧把底材与模板箱的锋利 III 附魔书敲合（经验不够可投掷经验瓶箱经验瓶，允许额外附魔） |
| 中等 | 抢夺 III 石剑 | `minecraft:stone_sword[enchantments~[{enchantments:"minecraft:looting",levels:{min:3,max:255}}]]` | **1.** 底材：2 圆石（挖石头节点）+1 木棍在工作台合成石剑（石剑配方已解锁）<br>**2.** 铁砧把底材与模板箱的抢夺 III 附魔书敲合（经验不够可投掷经验瓶箱经验瓶，允许额外附魔） |
| 中等 | 击退 II 木剑 | `minecraft:wooden_sword[enchantments~[{enchantments:"minecraft:knockback",levels:{min:2,max:255}}]]` | **1.** 底材：2 块木板（原木合成）+1 木棍在工作台合成木剑（木剑配方已解锁）<br>**2.** 铁砧把底材与模板箱的击退 II 附魔书敲合（经验不够可投掷经验瓶箱经验瓶，允许额外附魔） |
| 中等 | 效率 III 金镐 | `minecraft:golden_pickaxe[enchantments~[{enchantments:"minecraft:efficiency",levels:{min:3,max:255}}]]` | **1.** 底材：3 金锭（资源箱）+2 木棍在工作台合成金镐（金镐配方已解锁）<br>**2.** 铁砧把底材与模板箱的效率 III 附魔书敲合（经验不够可投掷经验瓶箱经验瓶，允许额外附魔） |
| 困难 | 锋利 III 钻石斧 | `minecraft:diamond_axe[enchantments~[{enchantments:"minecraft:sharpness",levels:{min:3,max:255}}]]` | **1.** 底材：3 钻石（挖钻石矿）+2 木棍在工作台按斧形合成钻石斧<br>**2.** 铁砧把底材与模板箱的锋利 III 附魔书敲合（经验不够可投掷经验瓶箱经验瓶，允许额外附魔） |
| 简单 | 蜂蜜块 | `minecraft:honey_block` | **1.** 工具箱取玻璃瓶<br>**2.** 手持玻璃瓶右键蜂蜜满的蜂箱（蜂箱每秒补满蜂蜜）得蜂蜜瓶<br>**3.** 用 4 个蜂蜜瓶在工作台 2×2 合成蜂蜜块（玻璃瓶返还） |
| 中等 | 蜜脾块 | `minecraft:honeycomb_block` | **1.** 先用 2 铁锭合成剪刀（剪刀配方已解锁）<br>**2.** 手持剪刀右键蜂蜜满的蜂箱得蜜脾（蜂箱每秒补满蜂蜜）<br>**3.** 用 4 个蜜脾在工作台 2×2 合成蜜脾块 |
| 简单 | 淡灰色羊毛 | `minecraft:light_gray_wool` | **1.** 用 4 根线（资源箱）合成白色羊毛<br>**2.** 用 1 白色羊毛 + 1 个淡灰色染料（上层右半染料箱）在工作台或背包合成淡灰色羊毛 |
| 简单 | 灰色羊毛 | `minecraft:gray_wool` | **1.** 用 4 根线（资源箱）合成白色羊毛<br>**2.** 用 1 白色羊毛 + 1 个灰色染料（上层右半染料箱）在工作台或背包合成灰色羊毛 |
| 简单 | 红色羊毛 | `minecraft:red_wool` | **1.** 用 4 根线（资源箱）合成白色羊毛<br>**2.** 用 1 白色羊毛 + 1 个红色染料（上层右半染料箱）在工作台或背包合成红色羊毛 |
| 简单 | 橙色羊毛 | `minecraft:orange_wool` | **1.** 用 4 根线（资源箱）合成白色羊毛<br>**2.** 用 1 白色羊毛 + 1 个橙色染料（上层右半染料箱）在工作台或背包合成橙色羊毛 |
| 简单 | 黄色羊毛 | `minecraft:yellow_wool` | **1.** 用 4 根线（资源箱）合成白色羊毛<br>**2.** 用 1 白色羊毛 + 1 个黄色染料（上层右半染料箱）在工作台或背包合成黄色羊毛 |
| 简单 | 粉红色羊毛 | `minecraft:pink_wool` | **1.** 用 4 根线（资源箱）合成白色羊毛<br>**2.** 用 1 白色羊毛 + 1 个粉红色染料（上层右半染料箱）在工作台或背包合成粉红色羊毛 |
| 中等 | 黄绿色染色玻璃 ×4 | `minecraft:lime_stained_glass[count~{min:4}]` | **1.** 沙（资源箱）放熔炉用木板或煤炭作燃料烧成玻璃<br>**2.** 用 8 个玻璃在工作台围一圈、中间放 1 个黄绿色染料（染料箱）合成 8 块黄绿色染色玻璃，主手叠满 4 块交付 |
| 中等 | 绿色染色玻璃 ×4 | `minecraft:green_stained_glass[count~{min:4}]` | **1.** 沙（资源箱）放熔炉用木板或煤炭作燃料烧成玻璃<br>**2.** 用 8 个玻璃在工作台围一圈、中间放 1 个绿色染料（染料箱）合成 8 块绿色染色玻璃，主手叠满 4 块交付 |
| 中等 | 青色染色玻璃 ×4 | `minecraft:cyan_stained_glass[count~{min:4}]` | **1.** 沙（资源箱）放熔炉用木板或煤炭作燃料烧成玻璃<br>**2.** 用 8 个玻璃在工作台围一圈、中间放 1 个青色染料（染料箱）合成 8 块青色染色玻璃，主手叠满 4 块交付 |
| 中等 | 淡蓝色染色玻璃 ×4 | `minecraft:light_blue_stained_glass[count~{min:4}]` | **1.** 沙（资源箱）放熔炉用木板或煤炭作燃料烧成玻璃<br>**2.** 用 8 个玻璃在工作台围一圈、中间放 1 个淡蓝色染料（染料箱）合成 8 块淡蓝色染色玻璃，主手叠满 4 块交付 |
| 中等 | 蓝色染色玻璃 ×4 | `minecraft:blue_stained_glass[count~{min:4}]` | **1.** 沙（资源箱）放熔炉用木板或煤炭作燃料烧成玻璃<br>**2.** 用 8 个玻璃在工作台围一圈、中间放 1 个蓝色染料（染料箱）合成 8 块蓝色染色玻璃，主手叠满 4 块交付 |
| 中等 | 紫色染色玻璃 ×4 | `minecraft:purple_stained_glass[count~{min:4}]` | **1.** 沙（资源箱）放熔炉用木板或煤炭作燃料烧成玻璃<br>**2.** 用 8 个玻璃在工作台围一圈、中间放 1 个紫色染料（染料箱）合成 8 块紫色染色玻璃，主手叠满 4 块交付 |
| 简单 | 棕色地毯 ×3 | `minecraft:brown_carpet[count~{min:3}]` | **1.** 先做棕色羊毛（白羊毛+棕色染料合成）<br>**2.** 用 2 块棕色羊毛在工作台并排合成 3 个棕色地毯，手持 3 个一起交付 |
| 简单 | 品红色地毯 ×3 | `minecraft:magenta_carpet[count~{min:3}]` | **1.** 先做品红色羊毛（白羊毛+品红色染料合成）<br>**2.** 用 2 块品红色羊毛在工作台并排合成 3 个品红色地毯，手持 3 个一起交付 |
| 简单 | 黄绿色地毯 ×3 | `minecraft:lime_carpet[count~{min:3}]` | **1.** 先做黄绿色羊毛（白羊毛+黄绿色染料合成）<br>**2.** 用 2 块黄绿色羊毛在工作台并排合成 3 个黄绿色地毯，手持 3 个一起交付 |
| 简单 | 灰色地毯 ×3 | `minecraft:gray_carpet[count~{min:3}]` | **1.** 先做灰色羊毛（白羊毛+灰色染料合成）<br>**2.** 用 2 块灰色羊毛在工作台并排合成 3 个灰色地毯，手持 3 个一起交付 |
| 简单 | 青色地毯 ×3 | `minecraft:cyan_carpet[count~{min:3}]` | **1.** 先做青色羊毛（白羊毛+青色染料合成）<br>**2.** 用 2 块青色羊毛在工作台并排合成 3 个青色地毯，手持 3 个一起交付 |
| 简单 | 红色地毯 ×3 | `minecraft:red_carpet[count~{min:3}]` | **1.** 先做红色羊毛（白羊毛+红色染料合成）<br>**2.** 用 2 块红色羊毛在工作台并排合成 3 个红色地毯，手持 3 个一起交付 |
| 中等 | 红色床 | `minecraft:red_bed` | **1.** 先用白羊毛+红色染料染出 3 块红色羊毛<br>**2.** 用 3 块红色羊毛+3 块木板在工作台按上排 3 羊毛、下排 3 木板合成红色床 |
| 中等 | 蓝色床 | `minecraft:blue_bed` | **1.** 先用白羊毛+蓝色染料染出 3 块蓝色羊毛<br>**2.** 用 3 块蓝色羊毛+3 块木板在工作台按上排 3 羊毛、下排 3 木板合成蓝色床 |
| 中等 | 绿色床 | `minecraft:green_bed` | **1.** 先用白羊毛+绿色染料染出 3 块绿色羊毛<br>**2.** 用 3 块绿色羊毛+3 块木板在工作台按上排 3 羊毛、下排 3 木板合成绿色床 |
| 中等 | 紫色床 | `minecraft:purple_bed` | **1.** 先用白羊毛+紫色染料染出 3 块紫色羊毛<br>**2.** 用 3 块紫色羊毛+3 块木板在工作台按上排 3 羊毛、下排 3 木板合成紫色床 |
| 中等 | 黄色蜡烛 | `minecraft:yellow_candle` | **1.** 先用 2 铁锭合成剪刀<br>**2.** 剪刀右键满蜂蜜蜂箱得蜜脾（蜂箱每秒恢复）<br>**3.** 用 1 蜜脾+1 线（资源箱）合成普通蜡烛<br>**4.** 普通蜡烛+1 个黄色染料合成黄色蜡烛 |
| 中等 | 青色蜡烛 | `minecraft:cyan_candle` | **1.** 先用 2 铁锭合成剪刀<br>**2.** 剪刀右键满蜂蜜蜂箱得蜜脾（蜂箱每秒恢复）<br>**3.** 用 1 蜜脾+1 线（资源箱）合成普通蜡烛<br>**4.** 普通蜡烛+1 个青色染料合成青色蜡烛 |
| 中等 | 粉红色蜡烛 | `minecraft:pink_candle` | **1.** 先用 2 铁锭合成剪刀<br>**2.** 剪刀右键满蜂蜜蜂箱得蜜脾（蜂箱每秒恢复）<br>**3.** 用 1 蜜脾+1 线（资源箱）合成普通蜡烛<br>**4.** 普通蜡烛+1 个粉红色染料合成粉红色蜡烛 |
| 中等 | 棕色蜡烛 | `minecraft:brown_candle` | **1.** 先用 2 铁锭合成剪刀<br>**2.** 剪刀右键满蜂蜜蜂箱得蜜脾（蜂箱每秒恢复）<br>**3.** 用 1 蜜脾+1 线（资源箱）合成普通蜡烛<br>**4.** 普通蜡烛+1 个棕色染料合成棕色蜡烛 |
| 中等 | 红色苦力怕旗帜 | `minecraft:red_banner[banner_patterns=[{pattern:"minecraft:creeper",color:"white"}]]` | **1.** 做底色旗：先用工作台把白色羊毛（4 线合成）和红色染料（染料箱）合成红色羊毛，攒 6 块红色羊毛+1 木棍按旗帜形合成红色旗帜（制图台不能给旗帜染色；织布机不选图案也不能只放旗帜+染料染色）<br>**2.** 印图案：红色旗帜放织布机，加白色染料（染料箱）和苦力怕旗帜图案（资源箱），选择苦力怕图案 |
| 中等 | 蓝色苦力怕旗帜 | `minecraft:blue_banner[banner_patterns=[{pattern:"minecraft:creeper",color:"white"}]]` | **1.** 做底色旗：先用工作台把白色羊毛（4 线合成）和蓝色染料（染料箱）合成蓝色羊毛，攒 6 块蓝色羊毛+1 木棍按旗帜形合成蓝色旗帜（制图台不能给旗帜染色；织布机不选图案也不能只放旗帜+染料染色）<br>**2.** 印图案：蓝色旗帜放织布机，加白色染料（染料箱）和苦力怕旗帜图案（资源箱），选择苦力怕图案 |
| 中等 | 黄色苦力怕旗帜 | `minecraft:yellow_banner[banner_patterns=[{pattern:"minecraft:creeper",color:"white"}]]` | **1.** 做底色旗：先用工作台把白色羊毛（4 线合成）和黄色染料（染料箱）合成黄色羊毛，攒 6 块黄色羊毛+1 木棍按旗帜形合成黄色旗帜（制图台不能给旗帜染色；织布机不选图案也不能只放旗帜+染料染色）<br>**2.** 印图案：黄色旗帜放织布机，加白色染料（染料箱）和苦力怕旗帜图案（资源箱），选择苦力怕图案 |
| 中等 | 绿色苦力怕旗帜 | `minecraft:green_banner[banner_patterns=[{pattern:"minecraft:creeper",color:"white"}]]` | **1.** 做底色旗：先用工作台把白色羊毛（4 线合成）和绿色染料（染料箱）合成绿色羊毛，攒 6 块绿色羊毛+1 木棍按旗帜形合成绿色旗帜（制图台不能给旗帜染色；织布机不选图案也不能只放旗帜+染料染色）<br>**2.** 印图案：绿色旗帜放织布机，加白色染料（染料箱）和苦力怕旗帜图案（资源箱），选择苦力怕图案 |
| 中等 | 紫色苦力怕旗帜 | `minecraft:purple_banner[banner_patterns=[{pattern:"minecraft:creeper",color:"white"}]]` | **1.** 做底色旗：先用工作台把白色羊毛（4 线合成）和紫色染料（染料箱）合成紫色羊毛，攒 6 块紫色羊毛+1 木棍按旗帜形合成紫色旗帜（制图台不能给旗帜染色；织布机不选图案也不能只放旗帜+染料染色）<br>**2.** 印图案：紫色旗帜放织布机，加白色染料（染料箱）和苦力怕旗帜图案（资源箱），选择苦力怕图案 |
| 中等 | 青色苦力怕旗帜 | `minecraft:cyan_banner[banner_patterns=[{pattern:"minecraft:creeper",color:"white"}]]` | **1.** 做底色旗：先用工作台把白色羊毛（4 线合成）和青色染料（染料箱）合成青色羊毛，攒 6 块青色羊毛+1 木棍按旗帜形合成青色旗帜（制图台不能给旗帜染色；织布机不选图案也不能只放旗帜+染料染色）<br>**2.** 印图案：青色旗帜放织布机，加白色染料（染料箱）和苦力怕旗帜图案（资源箱），选择苦力怕图案 |

## 四、流程与状态机

| `workshop.state state` | 含义 |
|---|---|
| `0` | 空闲 / 等候大厅 `(-503,-45,414)` |
| `1` | 新开一场：forceload 加载场地并等待区块就绪（`tick/loading` 检查关键区块） |
| `2` | 第一波 5 秒准备倒计时（`workshop.cfg.prep_ticks=100`） |
| `3` | 波次进行中（计时、交付检测、掉线检测、冷却递减） |
| `4` | 波次间 5 秒过渡（展示当前累计排名；准备下一波） |
| `100` | 最终结算展示（5 秒后 `over/tp` 清理并回大厅/触发派对下一局） |

1. 加入：`workshop/join` → `team join workshop`、冒险模式、传送等候大厅、发标题/简介、清物品/效果/本模块状态；若对局进行中（state 2..99）则 `queue/add` 排入下一波并旁观。
2. 开始：`trystart` 统计 `@a[team=workshop,gamemode=adventure]` ≥1 且通过 `admin/play/canplay` → `start`（state=1、forceload add）→ 区块就绪后 `start/begin`。
3. `start/begin`：`cleanup/all` → `workshop/shuffle/run`（三档各抽 10 张并打乱本场序列 30 张；Bingo 取前 25 张作 5×5 表） → 生成工坊锚点/复位全部工坊/生成展示、查看与交付实体 → 为队伍内冒险模式玩家初始化 `workshop.slot=-1`、`workshop.q=0` → 计算 `workshop.team.cap`（`team_size` 为 1 则 1，2/3/4 取设定，auto(0) 由 `group/calc_auto_cap` 算 `ceil(N/16)`）：
   - `team.cap == 1`（不组队）：原 `wave/assign_initial` 前 16 人分槽位、其余 `queue/add`；`prepare_player` 走原个人建档逻辑。
   - `team.cap > 1`（组队）：`group/form_all` 用 `party_pick`（`team.room` 传该队剩余容量）按 `base/base+1` 均分容量装箱（每组成员 `workshop.q` 暂存组号 `0..K-1`）→ 前 16 组直接占 slot 0..15、第 17 组起按原组 `q = 组号+1` 整组入等待队列（`qhead=17`，`qtail=max(16,K)`）→ 每个 wave 玩家执行 `group/prepare_player`（`group/ensure_marker` 按 slot 共用 1 个 active marker、同组共享 `idx`、名字追加 `roster`，站位 `station/tp_spread` 散开 ±2 格）。
   → 进入 state=2、准备倒计时。
4. 准备结束：`wave/start` → state=3、波次号 +1、`wave/start_player` 激活档案（`archive/activate` 移除 `pending`）并刷新展示。
5. 波次中每 tick：`tick/play` 先执行 `marker_online` 停用离场/掉线档案、复位展示并清理其工坊，`prune` 移出重连残留玩家；再计时；无上场玩家提前 `wave/end`；交付冷却递减；`tick` 顶部每 tick 检测交付台交互实体。准备/过渡阶段由 `tick/reconcile` 每 tick 做同样的对账。
6. 交付：`deliver/detect` 读取 `interaction.player` UUID → `deliver/click` → `order/load_self`（加载当前/下一单）→ `order/match` 检查主手谓词与数量并消耗 `count` 个 → 失败 `deliver/reject`（不消耗）→ 成功 `order/complete`（完成数 +1、按 `cur.score` 累加 `workshop.score`、记录 elapsed、同步档案、反馈、刷新展示）。
7. 波次结束：`wave/end` → state=4；当前波次玩家 `end_player` 归档/停用档案并转为旁观；`station/reset_all` 复位 16 间工坊；`display/spawn_all` 重置展示实体；`rank/display_wave` 按总积分展示当前累计排名（前 5 + 自己，含积分/完成数/用时）；`queue/prepare_batch` 按 q 先进先出取至多 16 人准备下一波。
8. 过渡结束：`tick/transition` → 有下一波则 `wave/start`，否则 `over/over`。
9. 最终结算：`over/over` → state=100；归档/清场/转旁观、`rank/display_over`、5 秒后 `over/tp`；`over/tp` 清理全部（含 forceload remove、锚点、档案 marker、当前队伍玩家计分/物品），非派对玩家 `join` 回等候大厅，派对玩家触发 `small_games/total/next_game_trigger`。
10. 跳过/全员离队：`tick.mcfunction` 在 state 2..4 检测到 `@a[team=workshop]` 为空时立即走 `over/over`；所有结算/清理/排名/自查只作用于 `team=workshop` 玩家，已通过派对移到 `play.total` 的玩家不会被发分、传送或清物品。

## 五、玩家标签与计分项

| 类型 | 名称 | 用途 |
|---|---|---|
| MC 队伍 | `team=workshop` | 本场参与者（加入/等待/上场均在队伍中；跳过时由派对移出队伍即视为离队） |
| 计分项 | `workshop.slot` | 工坊槽位 0..15（玩家与 marker）；`0..15` 即当前波次/准备中的上场玩家，`-1` 为开局待分配/排队/非上场 |
| 计分项 | `workshop.q` | 等待队列顺序号；`>=1` 即队列成员（个人模式为个人序号，组队模式为组号+1），`0` 为开局待分配，`reset` 为已上场/非队列 |
| 实体标签 | `workshop.pending` | 档案 marker 已提前建立但尚未正式上场（不计入排名；`activate` 时移除） |
| 标签 | `workshop.pick` | 出队临时标记（调用内立即移除） |
| 标签 | `workshop.clicker` | 交互 UUID 匹配临时标记（检测内立即移除） |
| 标签 | `workshop.selftag` | 排名自查临时标记（调用内立即移除） |
| 标签 | `workshop.currank` | 排名计算临时标记（档案 marker，调用内立即移除） |
| 标签 | `workshop.dbg.viewer` | 调试输出临时标记（调用内立即移除） |
| 计分项 | `workshop.idx` | 档案编号（玩家与 marker 对应） |
| 计分项 | `workshop.slot` | 工坊槽位 0..15（玩家与 marker） |
| 计分项 | `workshop.done` | 完成数（同时即当前订单 0 起始下标） |
| 计分项 | `workshop.score` | 总积分（每单累加 `score` = 难度档 1/2/3） |
| 计分项 | `workshop.time` | 完成最后一单时的波次内用时（tick；board 上为剩余 tick） |
| 计分项 | `workshop.rank` | 结算名次 |
| 计分项 | `workshop.q` | 等待队列顺序号 |
| 计分项 | `workshop.active` | 档案 marker 当前是否在场（掉线检测用） |
| 计分项 | `workshop.cd` | 交付台防抖冷却（tick） |

不再使用跨 tick 的玩家定位/角色标签（`session`/`wave`/`queued`/`played`/`workshop.g0~g15` 已移除），参与者/波次/队列全部由 `team=workshop` 与 `workshop.slot`/`workshop.q` 计分数值定位；跨 tick 玩家计分项在 `player:cleartags` 与 `workshop/cleanup/all`（仅 `team=workshop`）中清理；档案 marker（`@e[tag=workshop.archive]`）与工坊锚点（`@e[tag=workshop.station]`）在整场清理时删除；无生物计分板项，**也未新增任何 scoreboard objective**（复用现有 `workshop.*` 计分项）。

### 组队与 Bingo 的存储扩展（零新增计分板）

- **组队模式（`team.cap > 1`）**：每支上场的队伍（占 1 个 `slot`）对应 **1 个队伍档案 marker**（复用 `tag=workshop.archive`）；同一组所有队友的 `workshop.idx` 都设为该 marker 的 `workshop.idx`，`workshop.slot` 都为该槽位号。因此：
  - 现有 `tick/marker_online` 以“该 `idx` 是否还有 `team=workshop,scores={workshop.slot=0..15}` 玩家”判断在场——天然实现“只要还有队友在场就不清工坊，最后一名队友离场才停用档案 marker、复位展示并清理工坊”；
  - `tick/prune`、`wave/end_player`、`rank/self_show`、`over/over` 按 `idx` 查找 marker 与镜像成绩均无需分裂逻辑；`rank/calc` 直接对每组 1 个的 marker 排队伍名次，`self_show` 把队伍 `rank` 复制给个人供派对 `win_score` 使用。
- **镜像同步**：队伍成绩（`workshop.done/score/time`）权威存在队伍 marker 上，每次交付后由 `workshop/group/mirror_marker` 镜像到同 `idx` 的在线成员身上，保证 HUD/展示台/个人计分读取一致。
- **marker NBT `data` 新增字段**（`archive/create` 统一初始化）：
  - `data.roster`：可直接 `interpret:true` 的文本组件字符串列表（首名为 `"Alex"`，后续每位追加 `"、"` 与名字，形如 `["Alex","、","Bob"]`，由 `probe_name` 追加）；榜单行用 `{"nbt":"data.roster","interpret":true}` 渲染为 `Alex、Bob`（注意 `nbt` 的 `separator` 只作用于路径选中多个标签的场景，不能拆开单个 NBT 列表）；`msize` 记录实际人数；
  - `data.cells`：固定 25 元素的 byte 列表（初始全 `0b`），Bingo 第 0..24 格点亮状态；
  - `data.lines`：当前已连成线数（0..12）；
  - `data.linked`：`1b` 表示已连线（不存在表示未连线）；
  - `data.lasttime`：最后一次点亮格子的波次内用时（tick，Bingo 未连线同分决胜用）；
  - `data.msize`：队伍实际人数（创建时为 1，追加队友时 +1）。
- **Bingo 中 `workshop.time` 语义**：对队伍 marker 与镜像成员表示**首次连线用时（tick）**（未连线为 0；未连线决胜用 `data.lasttime` 与 `workshop.score`，不依赖 `time`）。非 Bingo 仍表示完成最后一单的用时。
- **玩家标签现状**：不再使用 `workshop.g0`~`workshop.g15` 槽位标签（`group/tag_slot` 与 `group/clear_gtags` 已移除，槽位统一读 `workshop.slot`）；仅保留开局装箱同步临时标签 `workshop.gpool` / `workshop.gcur`（`start/begin` 内用完即清）与调试按组去重临时标签 `workshop.bingo.dbg`（`bingo/force_all` 内立即清）。`player:cleartags` 中对应的旧标签清理行保留为无害兜底。
- **关键运行时 `board` 键**（仅全局值/临时缓存，不存玩家实体数据）：`workshop.team.cap`、`workshop.group.k/base/rem/g/curcap/cnt/s/qnum/qfound/qscan/qcnt/qreset`、`workshop.bingo.*`（扫描/连线/展示缓存）、`workshop.bcmp.*`（Bingo 比较缓存）、`workshop.find.ok`（自查命中的存档判断缓存），均在 `workshop/reset_board` 归零。

- 档案 marker 在 `wave/prepare_player` 分配到工坊时即建立（带 `workshop.pending`，`active=1`），用于在准备/过渡/波次阶段识别离场/掉线玩家的工坊槽位；波次正式开始 `wave/start_player` 调 `archive/activate` 时移除 `workshop.pending`。
- 离场/掉线自修复：每 tick（准备/过渡由 `tick/reconcile`，波次由 `tick/play`）以 `tick/marker_online` 核对 `active=1` 档案与 `@a[team=workshop,scores={workshop.slot=0..15}]`：对应玩家不在波次时停用档案、复位展示台并清理其工坊（成绩保留）；`tick/prune` 对残留槽位但档案已停用的重连玩家移出波次、回收配方并转旁观。等待队列按 `workshop.q` 连续号出队，缺失/离场/掉线的队列成员在 `queue/pop` 中直接跳过，不占名额也不阻塞后续波次。

## 六、配置键（共享计分板 `board`，`workshop/setup` 只补默认值）

| 键 | 默认值 | 说明 |
|---|---|---|
| `workshop.limit` | `120` | 每波秒数（正整数；告示牌循环 60/90/120/180/240/300/360/420/480/540/600，或 `workshop/set_time` 直接设置） |
| `workshop.cfg.prep_ticks` | `100` | 第一波准备倒计时（tick） |
| `workshop.cfg.transition_ticks` | `100` | 波次间过渡（tick） |
| `workshop.cfg.over_ticks` | `100` | 结算展示时长配置（实际调度 5s） |
| `workshop.cfg.max_players` | `16` | 单场同时上场人数上限（对应 16 间工坊） |
| `workshop.cfg.sample_per_tier` | `10` | 每场从每档随机抽取的订单数（三档合计 30；Bingo 取前 25 张，需保持合计 ≥25） |
| `workshop.order.count` | `30` | 本场采样序列长度（由 shuffle 写入，默认 30） |
| `workshop.cfg.bingo` | `0` | Bingo 模式开关（0 关 / 1 开；`workshop/sign/bingo` 仅空闲切换；`reset_board` 不清除） |
| `workshop.cfg.team_size` | `1` | 组队人数档配置（1=不组队，2/3/4=每队人数上限，0=auto；`workshop/sign/team` 仅空闲切换；`reset_board` 不清除） |
| `workshop.team.cap` | `1` | 本场运行时实际每队人数上限（`start/begin` 由 `team_size` 与人数计算；>1 走组队共享逻辑；`reset_board` 归 1） |

运行时键：`workshop.state`（`state` 计分板）、`workshop.wave`、`workshop.phase`、`workshop.time`、`workshop.elapsed`、`workshop.alloc`、`workshop.qhead`、`workshop.qtail`、`workshop.assign.slot`、`workshop.pcount`、`workshop.hud.*`、`workshop.find.ok` 等，整场清理时由 `workshop/reset_board` 归零（保留 `limit`、`cfg.*` 与订单库）。

## 七、队伍与清理

- 预建队伍：`workshop`（不创建/删除队伍）。首次使用前由管理员执行一次：
  ```mcfunction
  /function dev/temp/workshop_team
  ```
- 队伍属性：`friendlyFire false`、`collisionRule never`、颜色 `gold`、前缀 `[G] 工坊大师 | `。
- 配方：世界开启 `limited_crafting`；`wave/prepare_player` 调用 `workshop/recipes/give` 仅解锁订单所需 236 个配方（含基础、扩充的建筑/切石/铜链/机械工具、染色羊毛地毯玻璃床蜡烛旗帜与附魔底材前置配方，不含全配方书），`join`/`wave/end_player`/离场/结算回收配方。
- `player:cleartags` 仅清理本模块的玩家标签与计分项（fallback）：不调用游戏流程函数；离场/掉线后的档案停用、工坊清理、展示复位与队列排除由游戏自身 tick 逻辑完成。
- 工坊复位 `station/reset`：清空酿造台、熔炉、高炉、烟熏炉、两处篝火、玩家自用双箱与掉落物/经验球；补满资源节点、水炼药锅、蜂箱、铁砧、工具箱、模板箱、经验瓶箱与资源箱。
- 整场清理 `cleanup/all`：清理锚点/档案/展示实体、掉落物、仅重置 `team=workshop` 玩家的标签/计分项与材料（不触碰已离队/被跳过的玩家）、重置共享板运行时值。

## 八、调试入口

| 命令 | 作用 |
|---|---|
| `workshop/debug/status` | 查看 state/wave/limit/time/elapsed/phase/队列指针/订单数 + 全部档案 marker 与队伍玩家状态 |
| `workshop/debug/force_complete` | 执行者为当前波次上场玩家时，强制完成其当前订单（走 `order/complete` 正常计分换单） |
| `workshop/debug/force_complete_all` | 强制全部当前波次上场玩家完成各自当前订单 |
| `workshop/debug/set_progress {value:N}` | 非 Bingo 模式下设置订单进度 N（组队时同步到队伍 marker 并镜像队友）；Bingo 下提示改用 `force_cell` |
| `workshop/debug/force_cell {index:N}` | 以当前 wave 玩家身份执行，为其队伍点亮指定格（`index` 1..25，不消耗物品，走正常连线判定） |
| `workshop/debug/set_time {seconds:N}` | 设置每波秒数（正整数，校验失败恢复 120） |
| `workshop/debug/force_wave_end` | 仅 state=3：强制结束当前波次进入 5 秒过渡 |
| `workshop/debug/force_over` | 仅 state=1..99：强制进入最终结算 |
| `workshop/debug/reset_self` | 执行者为上场玩家时，重置自己的工坊并补满资源、清空物品、刷新展示 |
| `workshop/debug/reset_all` | 重置全部 16 间工坊、重置展示并清空当前上场玩家物品 |
| `workshop/debug/replenish_all` | 补满全部 16 间工坊的资源节点、铁砧与供给箱 |
| `workshop/debug/repair_anvils` | 修复全部 16 间工坊的铁砧 |
| `workshop/set_time {seconds:N}` | 管理员直接设置每波秒数（正整数） |

## 九、告示牌命令

- 开始告示牌：`/function workshop/trystart`
- 时间设置告示牌：`/function workshop/sign/time`（以 `~ ~ ~` 就地刷新告示牌 `front_text.messages[1]`；仅管理员可设置）
- Bingo 模式牌：`/function workshop/sign/bingo`（开/关切换 `workshop.cfg.bingo`；管理员 + `workshop.state == 0` 才可切）
- 组队人数牌：`/function workshop/sign/team`（循环 `1/2/3/4/0(auto)`，第 2 行分别写 `不组队 / 2 人/队 / 3 人/队 / 4 人/队 / auto`；管理员 + `state == 0` 才可切）

## 十、Bingo 与详情面板实现要点

- **Bingo 榜单行样式**：`rank/show_row_bingo` 将当前 marker 标为 `workshop.rowself`，对每个 `@a[team=workshop]` 接收者分别发送 SNBT 文本组件行：第 1 行 `§6 - 第 §e§lX §6名：§b组号 组 §e[悬浮查看成员]`（本组成员末尾带 `（你的小组）`，`[悬浮查看成员]` 带 `hover_event` 显示 `data.roster` 成员名单，组号 = `slot+1` 存于 `workshop.disp.teamno`）；第 2 行按 `data.linked` 显示 `§a✔ 已经连线 X 条`（`data.lines`）或 `§c未连线`，统一接 `§8 | §6完成：N/25`。原 `row_linked`/`row_unlinked` 已移除。

- **交付分流**：`deliver/click` 冷却与槽位校验后，`workshop.cfg.bingo==1` 直接 `return run function workshop/bingo/click`。
  - 匹配循环 `bingo/scan_tier`（tier 3→2→1）+ `bingo/scan_loop`（下标 0..24）：先读 `orders[i]` 到 `bcell`、用 `bingo/read_cell`（宏读 marker `data.cells[i]`）查本队是否已点亮，再用 `bingo/pred_check`（`if items ... $(pred)` 只检测不消耗）判断主手；第一格「未完成且匹配」写入 `bfound` 与 `workshop.bingo.found.i` 并终止扫描。匹配已点亮格只记 `matched_done` 供拒绝文案区分。
  - 成功走 `bingo/complete_found`（`workshop.cd=5`、`bingo/consume_cell` 按 `count` 清物品）→ `bingo/apply_mark`（防重后写格 `1b`，由 marker 执行 `bingo/after_cell` 更新 `done/score/lasttime`，跑 `bingo/count_lines` 统计 12 条线，首次连线置 `data.linked=1b` 并把 `workshop.time = workshop.elapsed`；随后 `group/mirror_marker` 镜像队友、刷新展示、全队标题反馈）。调试 `force_cell`/`force_next` 跳过 `consume` 直接复用 `apply_mark`。
- **排名分流**：`rank/cmp` → `rank/cmp_bingo`（比较 `data.linked` → 首次连线 `time` → `done` → `score` → `data.lasttime`，竞争排名 1,2,2,4）；`rank/show_row` → `show_row_normal` 或 `show_row_bingo`（`rank/show` 递归不变）；`rank/self_show` → 原逻辑或 `self_show_bingo`（`rank/bingo_copy` 同步队伍 `rank` 到个人供派对发分）。
- **展示台查看交互**：`display/spawn_all` 为每槽位在原物品展示坐标 `(x, -52, z)`（图标中心 x/z 处，如 s0 为 `-536.5 -52 414.5`）生成 `interaction`（`Tags:["workshop.display","workshop.view","workshop.view.sN"]`，`width:1.4f,height:2.2f`），随 `display/kill_all` 的 `tag=workshop.display` 一并清理。`tick` 调用 `view/detect` 按 `interaction.player` UUID 匹配点击者 → `view/open`（仅 `state=2..3` 且 `team=workshop`）：Bingo 下打开 `bingo/panel`，普通下打开 `view/normal_panel`（当前订单 `notice` 详情）。
- **Bingo dialog 格式**：`storage workshop:tmp dialog_tmp` 构造 `type:"minecraft:multi_action"`、`columns:5`、`pause:false`、`after_action:"none"`（点击不关闭）、`actions` 25 个按钮（`width:73`——由 ESC 菜单 PauseScreen 最长按钮宽 `204` 推算：`floor(204×1.8/5)=73`；label 为完整 `name` 文本（长名由 MC 按钮自动滚动显示），颜色按难度档区分（简单绿 / 中等黄 / 困难红），已点亮的在名称前加绿色 `✔` 且名称变为灰色带删除线与下划线，详细要求/状态/指引在悬停 tooltip 显示；关闭按钮为默认颜色与宽度；`tooltip` 多行文本组件含行列/难度/目标/指引/状态，**不写 `action` 字段**；`body` 文本宽度 340），最后通过 `bingo/open_dialog`（宏 `$dialog show @s $(dialog_tmp)`，调用须写 `with storage workshop:tmp` 传含 `dialog_tmp` 字段的根，不能传 `workshop:tmp dialog_tmp` 本身，否则找不到宏键被静默跳过）打开。
