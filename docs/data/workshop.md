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
| 模板箱 | `(-523,-52,415)` | `(7,5,10)` | 下界合金升级模板、17 种盔甲纹饰模板与 6 本固定附魔书（锋利 III、效率 III、保护 III、力量 III、耐久 III、穿刺 III） |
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

## 三、订单库（100 张，三档数据驱动）

基础订单库存放在 `storage workshop:data base_orders.tier1 / tier2 / tier3` 三个列表：
- 档位分布：简单 30 张、中等 40 张、困难 30 张。
- 每项字段：`{name, guide, pred, icon, tier, tier_name, score, count}`。
  - `tier` = 1/2/3，`tier_name` = 简单/中等/困难，`score` 固定等于 `tier`（数量不影响得分）。
  - `count` 为交付数量（默认 1）；数量订单 `name` 带 `×N`，`pred` 带 `count~{min:N}`，交付时 `clear @s <pred> <count>`。
  - `pred` 为物品谓词，支持 `count~`、`potion_contents`、`banner_patterns`、`enchantments~`、`trim~` 与 `!custom_data~`。
  - `icon` 为展示台物品展示实体图标（可带 `potion_contents` / `trim` 组件）。
- 每场新开局 `workshop/shuffle/run` 从三档各随机无重复抽 `workshop.cfg.sample_per_tier`（默认 10）张到 `pool`，再随机打乱写入本场共享序列 `storage workshop:data orders`（30 张；所有玩家同序，`/reload` 不覆盖进行中的 orders）；`workshop.order.count` 更新为 30。
- 附魔装备订单谓词示例：`minecraft:iron_sword[enchantments~[{enchantments:"minecraft:sharpness",levels:{min:3,max:255}}]]`（包含目标附魔且等级≥要求，允许额外附魔）；纹饰订单示例：`minecraft:iron_helmet[trim~{material:"minecraft:iron",pattern:"minecraft:sentry"}]`。

| 档位 | 名称 | 目标谓词 / 物品 | 加工指引 |
|---|---|---|---|
| 简单 | 木棍 | `minecraft:stick` | 原木（资源箱）→木板（工作台或背包合成）→2 木板合 4 木棍 |
| 简单 | 面包 | `minecraft:bread` | 3 小麦（资源箱）在工作台合成 |
| 简单 | 火把 | `minecraft:torch` | 原木→木板→木棍；镐挖煤矿石得煤炭；1 木棍+1 煤炭在工作台合成 4 个火把 |
| 简单 | 工作台 | `minecraft:crafting_table` | 1 原木→4 木板，4 木板在背包或工作台合成工作台 |
| 简单 | 木镐 | `minecraft:wooden_pickaxe` | 原木→木板→木棍；3 木板+2 木棍在工作台按镐形合成 |
| 简单 | 箱子 | `minecraft:chest` | 原木→木板；8 木板在工作台围一圈合成 |
| 简单 | 玻璃 | `minecraft:glass` | 沙子（资源箱）放入熔炉烧炼，木板或煤炭作燃料 |
| 简单 | 烤马铃薯 | `minecraft:baked_potato` | 马铃薯（资源箱）放入熔炉或烟熏炉烤制，木板或煤炭作燃料 |
| 简单 | 熟牛排 | `minecraft:cooked_beef` | 生牛肉（资源箱）放入熔炉或烟熏炉烤制，木板或煤炭作燃料 |
| 中等 | 石砖 | `minecraft:stone_bricks` | 镐挖石头节点得圆石→熔炉烧成石头（木板或煤炭作燃料）→切石机切成石砖（或 4 石头合成 4 石砖） |
| 中等 | 铁锭 | `minecraft:iron_ingot` | 镐挖粗铁块节点得粗铁块→工作台拆成 9 粗铁→熔炉或高炉烧成铁锭（木板或煤炭作燃料） |
| 中等 | 铁剑 | `minecraft:iron_sword` | 镐挖粗铁块→工作台拆 9 粗铁→熔炉或高炉烧成铁锭（木板或煤炭作燃料）；2 铁锭+1 木棍在工作台按剑形合成 |
| 中等 | 铁桶 | `minecraft:bucket[!custom_data~{workshop_tool:1}]` | 镐挖粗铁块→工作台拆 9 粗铁→熔炉或高炉烧铁锭（木板或煤炭作燃料）；3 铁锭在工作台按凹形合成铁桶（不可用工具箱的桶） |
| 简单 | 弓 | `minecraft:bow` | 3 木棍（木板合成）+3 线（资源箱）在工作台合成 |
| 中等 | 蛋糕 | `minecraft:cake` | 甘蔗（资源箱）在工作台合成糖；3 牛奶桶（资源箱）+2 糖+1 鸡蛋（资源箱）+3 小麦（资源箱）在工作台合成 |
| 中等 | 白色苦力怕旗帜 | `minecraft:white_banner[banner_patterns=[{pattern:"minecraft:creeper",color:"black"}]]` | 织布机：白色旗帜（资源箱）放旗帜槽，苦力怕旗帜图案（资源箱）放图案槽，黑色染料（资源箱）放染料槽，选苦力怕图案 |
| 中等 | 金苹果 | `minecraft:golden_apple` | 8 金锭（资源箱）+1 苹果（资源箱）在工作台合成 |
| 中等 | 粗制的药水 | `minecraft:potion[potion_contents={potion:"minecraft:awkward"}]` | 粗制：玻璃瓶（工具箱）右键水炼药锅得水瓶；酿造台燃料槽放烈焰粉（资源箱），水瓶槽放水瓶，材料槽放 1 个下界疣（资源箱），酿 20 秒得粗制的药水 |
| 中等 | 迅捷药水 | `minecraft:potion[potion_contents={potion:"minecraft:swiftness"}]` | 迅捷：玻璃瓶（工具箱）右键水炼药锅得水瓶；酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）酿成粗制；粗制+糖（甘蔗资源箱合成）酿 20 秒 |
| 中等 | 夜视药水 | `minecraft:potion[potion_contents={potion:"minecraft:night_vision"}]` | 夜视：玻璃瓶（工具箱）右键水炼药锅得水瓶；酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）酿成粗制；粗制+金胡萝卜（资源箱）酿 20 秒 |
| 中等 | 抗火药水 | `minecraft:potion[potion_contents={potion:"minecraft:fire_resistance"}]` | 抗火：玻璃瓶（工具箱）右键水炼药锅得水瓶；酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）酿成粗制；粗制+岩浆膏（资源箱）酿 20 秒 |
| 中等 | 治疗药水 | `minecraft:potion[potion_contents={potion:"minecraft:healing"}]` | 治疗：玻璃瓶（工具箱）右键水炼药锅得水瓶；酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）酿成粗制；粗制+闪烁的西瓜片（资源箱）酿 20 秒 |
| 困难 | 下界合金剑 | `minecraft:netherite_sword` | 2 钻石（镐挖钻石矿）+1 木棍合成钻石剑；锻造台：钻石剑+下界合金锭（资源箱）+下界合金升级锻造模板（模板箱）升级 |
| 困难 | 铁砧 | `minecraft:anvil` | 镐挖粗铁块→工作台拆粗铁→熔炉或高炉烧 31 个铁锭（木板或煤炭作燃料）；9 铁锭合铁块×3，3 铁块+4 铁锭在工作台合成铁砧 |
| 简单 | 蜂蜜瓶 | `minecraft:honey_bottle` | 手持玻璃瓶（工具箱）右键蜂箱（蜂蜜满）得蜂蜜瓶，蜂箱每秒自动补满 |
| 简单 | 紫水晶碎片 | `minecraft:amethyst_shard` | 镐挖紫水晶簇节点得紫水晶碎片（1 簇掉 4 片），节点会自动恢复 |
| 简单 | 蘑菇煲 | `minecraft:mushroom_stew` | 锄头（工具箱）采红蘑菇和棕蘑菇；3 木板合 4 木碗；红蘑菇+棕蘑菇+木碗在工作台合成 |
| 中等 | 红石中继器 | `minecraft:repeater` | 镐挖红石矿得红石粉；镐挖石头节点得圆石→熔炉烧成石头（木板或煤炭作燃料）；木棍+红石粉合红石火把；3 石头+2 红石火把+1 红石粉在工作台合成 |
| 中等 | 绿宝石块 | `minecraft:emerald_block` | 镐挖绿宝石矿得绿宝石；9 绿宝石在工作台合成 |
| 困难 | 钻石块 | `minecraft:diamond_block` | 镐挖钻石矿得钻石；9 钻石在工作台合成 |
| 中等 | 活塞 | `minecraft:piston` | 原木→木板；镐挖粗铁块→拆粗铁→熔炉或高炉烧铁锭（木板或煤炭作燃料）；镐挖石头节点得圆石、红石矿得红石粉；3 木板+4 圆石+1 铁锭+1 红石粉在工作台合成 |
| 中等 | 黏性活塞 | `minecraft:sticky_piston` | 先按活塞配方做活塞（3 木板+4 圆石+1 铁锭+1 红石粉）；活塞+黏液球（资源箱）在工作台合成 |
| 困难 | 侦测器 | `minecraft:observer` | 镐挖石头节点得圆石、红石矿得红石粉；6 圆石+2 红石粉+1 下界石英（资源箱）在工作台合成 |
| 困难 | 红石比较器 | `minecraft:comparator` | 镐挖石头节点得圆石→熔炉烧成石头（木板或煤炭作燃料）；镐挖红石矿得红石粉，木棍+红石粉合红石火把；3 石头+3 红石火把+1 下界石英（资源箱）在工作台合成 |
| 中等 | 漏斗 | `minecraft:hopper` | 镐挖粗铁块→拆粗铁→熔炉或高炉烧 5 铁锭（木板或煤炭作燃料）；原木→8 木板围一圈合箱子；5 铁锭+1 箱子在工作台合成 |
| 简单 | 投掷器 | `minecraft:dropper` | 镐挖石头节点得圆石、红石矿得红石粉；7 圆石+1 红石粉在工作台合成 |
| 困难 | 发射器 | `minecraft:dispenser` | 镐挖石头节点得圆石、红石矿得红石粉；3 木棍+3 线（资源箱）合成弓；7 圆石+1 弓+1 红石粉在工作台合成 |
| 简单 | 矿车 | `minecraft:minecart` | 镐挖粗铁块→拆粗铁→熔炉或高炉烧 5 铁锭（木板或煤炭作燃料）；5 铁锭在工作台合成 |
| 困难 | 铁轨 ×16 | `minecraft:rail[count~{min:16}]` | 镐挖粗铁块→拆粗铁→熔炉或高炉烧 6 铁锭（木板或煤炭作燃料）；6 铁锭+1 木棍在工作台合成 16 个铁轨，手持叠满 16 个再交付 |
| 困难 | 动力铁轨 ×6 | `minecraft:powered_rail[count~{min:6}]` | 金锭（资源箱或烧粗金块）+红石粉（挖红石矿）+木棍（木板合成）；6 金锭+1 木棍+1 红石粉在工作台合成 6 个动力铁轨 |
| 中等 | 探测铁轨 | `minecraft:detector_rail` | 镐挖粗铁块→拆粗铁→熔炉或高炉烧 6 铁锭（木板或煤炭作燃料）；镐挖石头节点得圆石→熔炉烧 2 石头合石质压力板；镐挖红石矿得红石粉；6 铁锭+1 石质压力板+1 红石粉在工作台合成 |
| 中等 | 阳光探测器 | `minecraft:daylight_detector` | 沙子（资源箱）熔炉烧成玻璃（木板或煤炭作燃料）；3 玻璃+3 下界石英（资源箱）+3 橡木台阶（3 木板合成 6 台阶）在工作台合成 |
| 简单 | 拉杆 ×4 | `minecraft:lever[count~{min:4}]` | 镐挖石头节点得圆石；木棍（木板合成）+圆石在工作台合成 1 个拉杆，需制作 4 个并叠放交付 |
| 简单 | 红石块 | `minecraft:redstone_block` | 镐挖红石矿得 9 个红石粉，9 红石粉在工作台合成 |
| 中等 | 红石灯 | `minecraft:redstone_lamp` | 镐挖红石矿得红石粉；4 荧石粉（资源箱）合成 1 荧石；4 红石粉+1 荧石在工作台合成 |
| 简单 | 红石火把 ×8 | `minecraft:redstone_torch[count~{min:8}]` | 镐挖红石矿得红石粉；木棍（木板合成）+红石粉在工作台合成 1 个红石火把，需制作 8 个并叠放交付 |
| 简单 | 绊线钩 ×2 | `minecraft:tripwire_hook[count~{min:2}]` | 镐挖粗铁块→拆粗铁→熔炉或高炉烧铁锭；木棍（木板合成）+木板；铁锭+木棍+木板在工作台合成 2 个绊线钩 |
| 困难 | 锋利 III 铁剑 | `minecraft:iron_sword[enchantments~[{enchantments:"minecraft:sharpness",levels:{min:3,max:255}}]]` | 2 铁锭（烧粗铁）+1 木棍合成铁剑；附魔台 30 级附魔或铁砧用模板箱的锋利 III 附魔书；经验不足可投掷经验瓶箱的经验之瓶 |
| 中等 | 效率 III 铁镐 | `minecraft:iron_pickaxe[enchantments~[{enchantments:"minecraft:efficiency",levels:{min:3,max:255}}],!custom_data~{workshop_tool:1}]` | 3 铁锭（烧粗铁）+2 木棍合成铁镐；附魔台 30 级附魔或铁砧用模板箱的效率 III 附魔书；经验不足可投掷经验瓶箱的经验之瓶；不可用工具箱的镐 |
| 中等 | 保护 III 铁胸甲 | `minecraft:iron_chestplate[enchantments~[{enchantments:"minecraft:protection",levels:{min:3,max:255}}]]` | 8 铁锭（烧粗铁）在工作台按甲形合成铁胸甲；附魔台 30 级附魔或铁砧用模板箱的保护 III 附魔书；经验不足可投掷经验瓶箱的经验之瓶 |
| 中等 | 力量 III 弓 | `minecraft:bow[enchantments~[{enchantments:"minecraft:power",levels:{min:3,max:255}}]]` | 3 木棍+3 线（资源箱）合成弓；附魔台 30 级附魔或铁砧用模板箱的力量 III 附魔书；经验不足可投掷经验瓶箱的经验之瓶 |
| 困难 | 耐久 III 钻石镐 | `minecraft:diamond_pickaxe[enchantments~[{enchantments:"minecraft:unbreaking",levels:{min:3,max:255}}]]` | 3 钻石（镐挖钻石矿）+2 木棍合成钻石镐；附魔台 30 级附魔或铁砧用模板箱的耐久 III 附魔书；经验不足可投掷经验瓶箱的经验之瓶 |
| 困难 | 穿刺 III 弩 | `minecraft:crossbow[enchantments~[{enchantments:"minecraft:piercing",levels:{min:3,max:255}}]]` | 弩=3 木棍+1 铁锭+2 线+1 绊线钩（铁锭+木棍+木板）在工作台合成；附魔台 30 级附魔或铁砧用模板箱的穿刺 III 附魔书；经验不足可投掷经验瓶箱的经验之瓶 |
| 简单 | 盾牌 | `minecraft:shield` | 原木→木板；镐挖粗铁块→拆粗铁→熔炉或高炉烧铁锭；6 木板+1 铁锭在工作台合成 |
| 困难 | 弩 | `minecraft:crossbow` | 3 木棍+1 铁锭（烧粗铁）+2 线（资源箱）+1 绊线钩（铁锭+木棍+木板）在工作台合成 |
| 简单 | 铁镐 | `minecraft:iron_pickaxe[!custom_data~{workshop_tool:1}]` | 镐挖粗铁块→拆粗铁→熔炉或高炉烧 3 铁锭（木板或煤炭作燃料）；3 铁锭+2 木棍在工作台合成（不可用工具箱的镐） |
| 中等 | 钻石剑 | `minecraft:diamond_sword` | 镐挖钻石矿得 2 钻石；2 钻石+1 木棍在工作台合成 |
| 中等 | 铁头盔（哨兵纹饰） | `minecraft:iron_helmet[trim~{material:"minecraft:iron",pattern:"minecraft:sentry"}]` | 5 铁锭（烧粗铁）合成铁头盔；锻造台放入铁头盔+哨兵盔甲纹饰模板（模板箱）+铁锭（另需 1 铁锭）加纹饰 |
| 中等 | 铁胸甲（沙丘纹饰） | `minecraft:iron_chestplate[trim~{material:"minecraft:gold",pattern:"minecraft:dune"}]` | 8 铁锭（烧粗铁）合成铁胸甲；锻造台放入铁胸甲+沙丘盔甲纹饰模板（模板箱）+金锭（资源箱）加纹饰 |
| 中等 | 铁护腿（海岸纹饰） | `minecraft:iron_leggings[trim~{material:"minecraft:redstone",pattern:"minecraft:coast"}]` | 7 铁锭（烧粗铁）合成铁护腿；锻造台放入铁护腿+海岸盔甲纹饰模板（模板箱）+红石粉（挖红石矿）加纹饰 |
| 中等 | 铁靴子（荒野纹饰） | `minecraft:iron_boots[trim~{material:"minecraft:emerald",pattern:"minecraft:wild"}]` | 4 铁锭（烧粗铁）合成铁靴子；锻造台放入铁靴子+荒野盔甲纹饰模板（模板箱）+绿宝石（挖绿宝石矿）加纹饰 |
| 困难 | 钻石头盔（守卫纹饰） | `minecraft:diamond_helmet[trim~{material:"minecraft:amethyst",pattern:"minecraft:ward"}]` | 5 钻石（挖钻石矿）合成钻石头盔；锻造台放入钻石头盔+守卫盔甲纹饰模板（模板箱）+紫水晶碎片（挖紫水晶簇）加纹饰 |
| 困难 | 钻石胸甲（潮汐纹饰） | `minecraft:diamond_chestplate[trim~{material:"minecraft:lapis",pattern:"minecraft:tide"}]` | 8 钻石（挖钻石矿）合成钻石胸甲；锻造台放入钻石胸甲+潮汐盔甲纹饰模板（模板箱）+青金石（挖青金石矿）加纹饰 |
| 困难 | 钻石护腿（眼眸纹饰） | `minecraft:diamond_leggings[trim~{material:"minecraft:diamond",pattern:"minecraft:eye"}]` | 7 钻石（挖钻石矿）合成钻石护腿；锻造台放入钻石护腿+眼眸盔甲纹饰模板（模板箱）+钻石（另需 1 钻石）加纹饰 |
| 困难 | 钻石靴子（猪鼻纹饰） | `minecraft:diamond_boots[trim~{material:"minecraft:netherite",pattern:"minecraft:snout"}]` | 4 钻石（挖钻石矿）合成钻石靴子；锻造台放入钻石靴子+猪鼻盔甲纹饰模板（模板箱）+下界合金锭（资源箱）加纹饰 |
| 中等 | 力量药水 | `minecraft:potion[potion_contents={potion:"minecraft:strength"}]` | 力量：玻璃瓶（工具箱）右键水炼药锅得水瓶；酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）酿成粗制；粗制+烈焰粉（资源箱，也作燃料）酿 20 秒 |
| 中等 | 再生药水 | `minecraft:potion[potion_contents={potion:"minecraft:regeneration"}]` | 再生：玻璃瓶（工具箱）右键水炼药锅得水瓶；酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）酿成粗制；粗制+恶魂之泪（资源箱）酿 20 秒 |
| 中等 | 跳跃药水 | `minecraft:potion[potion_contents={potion:"minecraft:leaping"}]` | 跳跃：玻璃瓶（工具箱）右键水炼药锅得水瓶；酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）酿成粗制；粗制+兔子脚（资源箱）酿 20 秒 |
| 中等 | 水肺药水 | `minecraft:potion[potion_contents={potion:"minecraft:water_breathing"}]` | 水肺：玻璃瓶（工具箱）右键水炼药锅得水瓶；酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）酿成粗制；粗制+河豚（资源箱）酿 20 秒 |
| 中等 | 剧毒药水 | `minecraft:potion[potion_contents={potion:"minecraft:poison"}]` | 剧毒：玻璃瓶（工具箱）右键水炼药锅得水瓶；酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）酿成粗制；粗制+蜘蛛眼（资源箱）酿 20 秒 |
| 困难 | 隐身药水 | `minecraft:potion[potion_contents={potion:"minecraft:invisibility"}]` | 隐身：玻璃瓶（工具箱）右键水炼药锅得水瓶；酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）酿成粗制；粗制+金胡萝卜（资源箱）酿成夜视；夜视+发酵蛛眼（资源箱）腐化成隐身 |
| 困难 | 延长版迅捷药水 | `minecraft:potion[potion_contents={potion:"minecraft:long_swiftness"}]` | 延长迅捷：玻璃瓶（工具箱）右键水炼药锅得水瓶；酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）→粗制；粗制+糖（甘蔗合成）→迅捷；迅捷+红石粉（挖红石矿）→延长版 |
| 困难 | 延长版夜视药水 | `minecraft:potion[potion_contents={potion:"minecraft:long_night_vision"}]` | 延长夜视：玻璃瓶（工具箱）右键水炼药锅得水瓶；酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）→粗制；粗制+金胡萝卜（资源箱）→夜视；夜视+红石粉（挖红石矿）→延长版 |
| 困难 | 延长版抗火药水 | `minecraft:potion[potion_contents={potion:"minecraft:long_fire_resistance"}]` | 延长抗火：玻璃瓶（工具箱）右键水炼药锅得水瓶；酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）→粗制；粗制+岩浆膏（资源箱）→抗火；抗火+红石粉（挖红石矿）→延长版 |
| 困难 | 增强版治疗药水 | `minecraft:potion[potion_contents={potion:"minecraft:strong_healing"}]` | 增强治疗：玻璃瓶（工具箱）右键水炼药锅得水瓶；酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）→粗制；粗制+闪烁的西瓜片（资源箱）→治疗；治疗+荧石粉（资源箱）→增强版 |
| 困难 | 增强版迅捷药水 | `minecraft:potion[potion_contents={potion:"minecraft:strong_swiftness"}]` | 增强迅捷：玻璃瓶（工具箱）右键水炼药锅得水瓶；酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）→粗制；粗制+糖（甘蔗合成）→迅捷；迅捷+荧石粉（资源箱）→增强版 |
| 困难 | 增强版力量药水 | `minecraft:potion[potion_contents={potion:"minecraft:strong_strength"}]` | 增强力量：玻璃瓶（工具箱）右键水炼药锅得水瓶；酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）→粗制；粗制+烈焰粉（资源箱）→力量；力量+荧石粉（资源箱）→增强版 |
| 困难 | 喷溅型迅捷药水 | `minecraft:splash_potion[potion_contents={potion:"minecraft:swiftness"}]` | 喷溅迅捷：玻璃瓶（工具箱）右键水炼药锅得水瓶；酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）→粗制；粗制+糖（甘蔗合成）→迅捷；迅捷+火药（资源箱）→喷溅型 |
| 困难 | 喷溅型治疗药水 | `minecraft:splash_potion[potion_contents={potion:"minecraft:healing"}]` | 喷溅治疗：玻璃瓶（工具箱）右键水炼药锅得水瓶；酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）→粗制；粗制+闪烁的西瓜片（资源箱）→治疗；治疗+火药（资源箱）→喷溅型 |
| 困难 | 喷溅型抗火药水 | `minecraft:splash_potion[potion_contents={potion:"minecraft:fire_resistance"}]` | 喷溅抗火：玻璃瓶（工具箱）右键水炼药锅得水瓶；酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）→粗制；粗制+岩浆膏（资源箱）→抗火；抗火+火药（资源箱）→喷溅型 |
| 困难 | 滞留型迅捷药水 | `minecraft:lingering_potion[potion_contents={potion:"minecraft:swiftness"}]` | 滞留迅捷：玻璃瓶（工具箱）右键水炼药锅得水瓶；酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）→粗制；粗制+糖（甘蔗合成）→迅捷；迅捷+火药（资源箱）→喷溅型；喷溅型+龙息（资源箱）→滞留型 |
| 困难 | 滞留型夜视药水 | `minecraft:lingering_potion[potion_contents={potion:"minecraft:night_vision"}]` | 滞留夜视：玻璃瓶（工具箱）右键水炼药锅得水瓶；酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）→粗制；粗制+金胡萝卜（资源箱）→夜视；夜视+火药（资源箱）→喷溅型；喷溅型+龙息（资源箱）→滞留型 |
| 困难 | 治疗之箭 ×8 | `minecraft:tipped_arrow[potion_contents={potion:"minecraft:healing"},count~{min:8}]` | 治疗之箭：玻璃瓶（工具箱）右键水炼药锅得水瓶；酿造台放烈焰粉燃料，3 水瓶+下界疣（资源箱）→粗制；粗制+闪烁的西瓜片（资源箱）→治疗；治疗+火药（资源箱）→喷溅型；喷溅型+龙息（资源箱）→滞留型；滞留型治疗药水+8 支箭（资源箱）在工作台合成 8 支治疗之箭 |
| 简单 | 曲奇 ×8 | `minecraft:cookie[count~{min:8}]` | 3 小麦（资源箱）+1 可可豆（资源箱）在工作台合成 8 个曲奇，全部叠放交付 |
| 简单 | 南瓜派 | `minecraft:pumpkin_pie` | 南瓜（资源箱）+糖（甘蔗资源箱合成）+鸡蛋（资源箱）在工作台合成 |
| 中等 | 甜菜汤 | `minecraft:beetroot_soup` | 3 木板合成 4 木碗；1 木碗+6 甜菜根（资源箱）在工作台合成 |
| 简单 | 熟鸡肉 | `minecraft:cooked_chicken` | 生鸡肉（资源箱）放入熔炉或烟熏炉烤制，木板或煤炭作燃料 |
| 中等 | 熟羊肉 ×4 | `minecraft:cooked_mutton[count~{min:4}]` | 生羊肉（资源箱）放入熔炉或烟熏炉烤制 4 个（木板或煤炭作燃料），手持叠放 4 个交付 |
| 简单 | 熟猪排 | `minecraft:cooked_porkchop` | 生猪排（资源箱）放入熔炉或烟熏炉烤制，木板或煤炭作燃料 |
| 中等 | 白色羊毛 ×8 | `minecraft:white_wool[count~{min:8}]` | 4 线（资源箱）在工作台合成 1 个白色羊毛，需制作 8 个（共 32 线）并叠放交付 |
| 简单 | 白色床 | `minecraft:white_bed` | 4 线（资源箱）合成白色羊毛，3 白色羊毛+3 木板在工作台合成白色床（共需 12 线） |
| 中等 | 黑色床 | `minecraft:black_bed` | 先做白色床（3 白色羊毛+3 木板，羊毛由 4 线合成）；白色床+黑色染料（资源箱）在工作台染色；或 3 黑色羊毛（白色羊毛+黑染料）+3 木板合成 |
| 简单 | 白色地毯 ×3 | `minecraft:white_carpet[count~{min:3}]` | 4 线（资源箱）合成 1 白色羊毛；2 白色羊毛在工作台合成 3 个白色地毯 |
| 中等 | 黑色地毯 ×3 | `minecraft:black_carpet[count~{min:3}]` | 白色羊毛（4 线合成）+黑色染料（资源箱）合成黑色羊毛；2 黑色羊毛在工作台合成 3 个黑色地毯（或 2 白色羊毛合成 3 白地毯后逐张用黑染料染黑） |
| 简单 | 物品展示框 | `minecraft:item_frame` | 8 木棍（木板合成）+1 皮革（资源箱）在工作台合成 |
| 简单 | 画 | `minecraft:painting` | 8 木棍（木板合成）+1 白色羊毛（4 线资源箱合成）在工作台合成 |
| 中等 | 黑色羊毛 ×4 | `minecraft:black_wool[count~{min:4}]` | 白色羊毛（4 线资源箱合成）+黑色染料（资源箱）合成 1 个黑色羊毛，需制作 4 个并叠放交付 |
| 中等 | 黑色旗帜 ×4 | `minecraft:black_banner[count~{min:4}]` | 白色羊毛（4 线合成）+黑色染料（资源箱）合成黑色羊毛；6 黑色羊毛+1 木棍合成 1 面黑色旗帜，需制作 4 面并叠放交付 |
| 简单 | 制图台 | `minecraft:cartography_table` | 2 纸（资源箱）+4 木板（原木合成）在工作台合成 |
| 困难 | 书架 | `minecraft:bookshelf` | 6 木板（原木合成）+3 本书；每本书=3 纸（资源箱）+1 皮革（资源箱）在工作台合成；6 木板+3 书在工作台合成书架 |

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
3. `start/begin`：`cleanup/all` → `workshop/shuffle/run`（三档各抽 10 张并打乱本场序列） → 生成工坊锚点/复位全部工坊/生成展示与交付实体 → 标记 `workshop.session` → `wave/assign_initial` 前 16 人为第一波 → 其余 `queue/add` → 第一波 `wave/prepare_player`（清物品、传送到站位、提前建立 `pending` 档案 marker、刷新展示）→ state=2、准备倒计时。
4. 准备结束：`wave/start` → state=3、波次号 +1、`wave/start_player` 激活档案（`archive/activate` 登记 `played`、移除 `pending`）并刷新展示。
5. 波次中每 tick：`tick/play` 先执行 `marker_online` 停用离场/掉线档案、复位展示并清理其工坊，`prune` 移出重连残留玩家；再计时；无上场玩家提前 `wave/end`；交付冷却递减；`tick` 顶部每 tick 检测交付台交互实体。准备/过渡阶段由 `tick/reconcile` 每 tick 做同样的对账。
6. 交付：`deliver/detect` 读取 `interaction.player` UUID → `deliver/click` → `order/load_self`（加载当前/下一单）→ `order/match` 检查主手谓词与数量并消耗 `count` 个 → 失败 `deliver/reject`（不消耗）→ 成功 `order/complete`（完成数 +1、按 `cur.score` 累加 `workshop.score`、记录 elapsed、同步档案、反馈、刷新展示）。
7. 波次结束：`wave/end` → state=4；当前波次玩家 `end_player` 归档/停用档案并转为旁观；`station/reset_all` 复位 16 间工坊；`display/spawn_all` 重置展示实体；`rank/display_wave` 按总积分展示当前累计排名（前 5 + 自己，含积分/完成数/用时）；`queue/prepare_batch` 按 q 先进先出取至多 16 人准备下一波。
8. 过渡结束：`tick/transition` → 有下一波则 `wave/start`，否则 `over/over`。
9. 最终结算：`over/over` → state=100；归档/清场/转旁观、`rank/display_over`、5 秒后 `over/tp`；`over/tp` 清理全部（含 forceload remove、锚点、档案 marker、玩家标签/计分/物品），非派对玩家 `join` 回等候大厅，派对玩家触发 `small_games/total/next_game_trigger`。

## 五、玩家标签与计分项

| 类型 | 名称 | 用途 |
|---|---|---|
| 标签 | `workshop.session` | 本场参与者 |
| 标签 | `workshop.wave` | 当前波次/下一波准备中的上场玩家 |
| 标签 | `workshop.queued` | 等待队列成员 |
| 标签 | `workshop.played` | 已正式上场（波次开始时由 `archive/activate` 打上） |
| 实体标签 | `workshop.pending` | 档案 marker 已提前建立但尚未正式上场（不计入排名；`activate` 时移除） |
| 标签 | `workshop.pick` | 出队临时标记 |
| 标签 | `workshop.clicker` | 交互 UUID 匹配临时标记 |
| 标签 | `workshop.selftag` | 排名自查临时标记 |
| 标签 | `workshop.currank` | 排名计算临时标记（档案 marker） |
| 标签 | `workshop.dbg.viewer` | 调试输出临时标记 |
| 计分项 | `workshop.idx` | 档案编号（玩家与 marker 对应） |
| 计分项 | `workshop.slot` | 工坊槽位 0..15（玩家与 marker） |
| 计分项 | `workshop.done` | 完成数（同时即当前订单 0 起始下标） |
| 计分项 | `workshop.score` | 总积分（每单累加 `score` = 难度档 1/2/3） |
| 计分项 | `workshop.time` | 完成最后一单时的波次内用时（tick；board 上为剩余 tick） |
| 计分项 | `workshop.rank` | 结算名次 |
| 计分项 | `workshop.q` | 等待队列顺序号 |
| 计分项 | `workshop.active` | 档案 marker 当前是否在场（掉线检测用） |
| 计分项 | `workshop.cd` | 交付台防抖冷却（tick） |

所有玩家跨 tick 标签与计分项在 `player:cleartags` 与 `workshop/cleanup/all` 中清理；档案 marker（`@e[tag=workshop.archive]`）与工坊锚点（`@e[tag=workshop.station]`）在整场清理时删除；无生物计分板项。

- 档案 marker 在 `wave/prepare_player` 分配到工坊时即建立（带 `workshop.pending`，`active=1`），用于在准备/过渡/波次阶段识别离场/掉线玩家的工坊槽位；波次正式开始 `wave/start_player` 调 `archive/activate` 时登记 `workshop.played` 并移除 `workshop.pending`。
- 离场/掉线自修复：每 tick（准备/过渡由 `tick/reconcile`，波次由 `tick/play`）以 `tick/marker_online` 核对 `active=1` 档案与 `@a[tag=workshop.wave]`：对应玩家不在波次时停用档案、复位展示台并清理其工坊（成绩保留）；`tick/prune` 对残留 `workshop.wave` 标签的重连玩家移出波次、回收配方并转旁观。等待队列按 `workshop.q` 连续号出队，缺失/离场/掉线的队列成员在 `queue/pop` 中直接跳过，不占名额也不阻塞后续波次。

## 六、配置键（共享计分板 `board`，`workshop/setup` 只补默认值）

| 键 | 默认值 | 说明 |
|---|---|---|
| `workshop.limit` | `120` | 每波秒数（正整数；告示牌循环 60/90/120/180/240/300/360/420/480/540/600，或 `workshop/set_time` 直接设置） |
| `workshop.cfg.prep_ticks` | `100` | 第一波准备倒计时（tick） |
| `workshop.cfg.transition_ticks` | `100` | 波次间过渡（tick） |
| `workshop.cfg.over_ticks` | `100` | 结算展示时长配置（实际调度 5s） |
| `workshop.cfg.max_players` | `16` | 单场同时上场人数上限（对应 16 间工坊） |
| `workshop.cfg.sample_per_tier` | `10` | 每场从每档随机抽取的订单数（三档合计 30） |
| `workshop.order.count` | `30` | 本场采样序列长度（由 shuffle 写入，默认 30） |

运行时键：`workshop.state`（`state` 计分板）、`workshop.wave`、`workshop.phase`、`workshop.time`、`workshop.elapsed`、`workshop.alloc`、`workshop.qhead`、`workshop.qtail`、`workshop.assign.slot`、`workshop.pcount`、`workshop.hud.*` 等，整场清理时由 `workshop/reset_board` 归零（保留 `limit`、`cfg.*` 与订单库）。

## 七、队伍与清理

- 预建队伍：`workshop`（不创建/删除队伍）。首次使用前由管理员执行一次：
  ```mcfunction
  /function dev/temp/workshop_team
  ```
- 队伍属性：`friendlyFire false`、`collisionRule never`、颜色 `gold`、前缀 `[G] 工坊大师 | `。
- 配方：世界开启 `limited_crafting`；`wave/prepare_player` 调用 `workshop/recipes/give` 仅解锁订单所需 114 个配方（含新增红石/装备/纹饰/食物/生活/药箭配方，不含全配方书），`join`/`wave/end_player`/离场/结算回收配方。
- `player:cleartags` 仅清理本模块的玩家标签与计分项（fallback）：不调用游戏流程函数；离场/掉线后的档案停用、工坊清理、展示复位与队列排除由游戏自身 tick 逻辑完成。
- 工坊复位 `station/reset`：清空酿造台、熔炉、高炉、烟熏炉、两处篝火、玩家自用双箱与掉落物/经验球；补满资源节点、水炼药锅、蜂箱、铁砧、工具箱、模板箱、经验瓶箱与资源箱。
- 整场清理 `cleanup/all`：清理锚点/档案/展示实体、掉落物、玩家标签/计分项、重置共享板运行时值。

## 八、调试入口

| 命令 | 作用 |
|---|---|
| `workshop/debug/status` | 查看 state/wave/limit/time/elapsed/phase/队列指针/订单数 + 全部档案 marker 与队伍玩家状态 |
| `workshop/debug/force_complete` | 执行者为当前波次上场玩家时，强制完成其当前订单（走 `order/complete` 正常计分换单） |
| `workshop/debug/force_complete_all` | 强制全部当前波次上场玩家完成各自当前订单 |
| `workshop/debug/set_progress {value:N}` | 执行者为上场玩家时，设置订单进度 N（0..订单数，仅调试用） |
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
