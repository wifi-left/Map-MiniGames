##
## 盲盒拍卖会：共享配置数据（由 map_main/setup 每次 reload 调用）
## 初始值集中在此维护；告示牌与调试函数也读写这里对应的计分项/配置。
##

# 保留已有状态与告示牌配置，只补默认值
scoreboard players add auction.state state 0
execute unless score auction.rounds board matches 1.. run scoreboard players set auction.rounds board 5
execute unless score auction.default_gold board matches 1.. run scoreboard players set auction.default_gold board 100
scoreboard players set auction.15 board 15
scoreboard players set auction.3 board 3

# 基础数值配置
data modify storage auction:config defaults set value {rounds:5,gold:100,prepare_seconds:5,reveal_seconds:3,turn_seconds:10,inc5:5,inc10:10,inc25:25,inc50:50,miswrap_adjacent:30,miswrap_random:15}
data modify storage auction:config min_players set value 2
data modify storage auction:config host_prefix set value {text:"[拍卖师] ",color:"gold"}

# 盲盒类别（下标 0..4，与物品表顺序一致）
data modify storage auction:config cats set value []
data modify storage auction:config cats append value {name:"食物",color:"yellow"}
data modify storage auction:config cats append value {name:"矿物",color:"aqua"}
data modify storage auction:config cats append value {name:"工具",color:"gray"}
data modify storage auction:config cats append value {name:"战斗",color:"red"}
data modify storage auction:config cats append value {name:"杂项",color:"light_purple"}

# 稀有度（下标 0..4：普通/稀有/史诗/传说/神话）
data modify storage auction:config rarities set value []
data modify storage auction:config rarities append value {name:"普通",color:"gray",box:"minecraft:gray_shulker_box"}
data modify storage auction:config rarities append value {name:"稀有",color:"aqua",box:"minecraft:light_blue_shulker_box"}
data modify storage auction:config rarities append value {name:"史诗",color:"light_purple",box:"minecraft:purple_shulker_box"}
data modify storage auction:config rarities append value {name:"传说",color:"gold",box:"minecraft:orange_shulker_box"}
data modify storage auction:config rarities append value {name:"神话",color:"red",box:"minecraft:red_shulker_box"}

# 盲盒物品库：5 类别 × 5 稀有度 × 3 件 = 75 件
# 下标 = 类别 * 15 + 实际稀有度 * 3 + 物品序号
data modify storage auction:config items set value []
# 食物（cat=0）
data modify storage auction:config items append value {item:"minecraft:bread",name:"面包",value:15}
data modify storage auction:config items append value {item:"minecraft:apple",name:"苹果",value:12}
data modify storage auction:config items append value {item:"minecraft:cookie",name:"曲奇",value:10}
data modify storage auction:config items append value {item:"minecraft:cake",name:"蛋糕",value:34}
data modify storage auction:config items append value {item:"minecraft:golden_apple",name:"金苹果",value:42}
data modify storage auction:config items append value {item:"minecraft:cooked_chicken",name:"烤鸡",value:28}
data modify storage auction:config items append value {item:"minecraft:rabbit_stew",name:"兔肉煲",value:52}
data modify storage auction:config items append value {item:"minecraft:pumpkin_pie",name:"南瓜派",value:48}
data modify storage auction:config items append value {item:"minecraft:dried_kelp_block",name:"干海带块",value:46}
data modify storage auction:config items append value {item:"minecraft:enchanted_golden_apple",name:"附魔金苹果",value:92}
data modify storage auction:config items append value {item:"minecraft:golden_carrot",name:"金胡萝卜",value:75}
data modify storage auction:config items append value {item:"minecraft:chorus_fruit",name:"紫颂果",value:72}
data modify storage auction:config items append value {item:"minecraft:suspicious_stew",name:"谜之炖菜",value:105}
data modify storage auction:config items append value {item:"minecraft:beetroot_soup",name:"甜菜汤",value:110}
data modify storage auction:config items append value {item:"minecraft:honey_bottle",name:"蜂蜜瓶",value:112}
# 矿物（cat=1）
data modify storage auction:config items append value {item:"minecraft:coal",name:"煤炭",value:12}
data modify storage auction:config items append value {item:"minecraft:raw_iron",name:"粗铁",value:14}
data modify storage auction:config items append value {item:"minecraft:copper_ingot",name:"铜锭",value:16}
data modify storage auction:config items append value {item:"minecraft:gold_ingot",name:"金锭",value:35}
data modify storage auction:config items append value {item:"minecraft:lapis_lazuli",name:"青金石",value:30}
data modify storage auction:config items append value {item:"minecraft:diamond",name:"钻石",value:44}
data modify storage auction:config items append value {item:"minecraft:netherite_scrap",name:"下界合金碎片",value:58}
data modify storage auction:config items append value {item:"minecraft:emerald",name:"绿宝石",value:50}
data modify storage auction:config items append value {item:"minecraft:amethyst_cluster",name:"紫水晶簇",value:64}
data modify storage auction:config items append value {item:"minecraft:netherite_ingot",name:"下界合金锭",value:85}
data modify storage auction:config items append value {item:"minecraft:nether_star",name:"下界之星",value:98}
data modify storage auction:config items append value {item:"minecraft:ancient_debris",name:"远古残骸",value:80}
data modify storage auction:config items append value {item:"minecraft:netherite_block",name:"下界合金块",value:150}
data modify storage auction:config items append value {item:"minecraft:diamond_block",name:"钻石块",value:125}
data modify storage auction:config items append value {item:"minecraft:emerald_block",name:"绿宝石块",value:118}
# 工具（cat=2）
data modify storage auction:config items append value {item:"minecraft:wooden_pickaxe",name:"木镐",value:12}
data modify storage auction:config items append value {item:"minecraft:stone_axe",name:"石斧",value:18}
data modify storage auction:config items append value {item:"minecraft:iron_shovel",name:"铁锹",value:22}
data modify storage auction:config items append value {item:"minecraft:iron_pickaxe",name:"铁镐",value:32}
data modify storage auction:config items append value {item:"minecraft:diamond_shovel",name:"钻石锹",value:38}
data modify storage auction:config items append value {item:"minecraft:shears",name:"剪刀",value:28}
data modify storage auction:config items append value {item:"minecraft:diamond_pickaxe",name:"钻石镐",value:62}
data modify storage auction:config items append value {item:"minecraft:anvil",name:"铁砧",value:55}
data modify storage auction:config items append value {item:"minecraft:diamond_axe",name:"钻石斧",value:58}
data modify storage auction:config items append value {item:"minecraft:netherite_pickaxe",name:"下界合金镐",value:86}
data modify storage auction:config items append value {item:"minecraft:beacon",name:"信标",value:90}
data modify storage auction:config items append value {item:"minecraft:conduit",name:"潮涌核心",value:78}
data modify storage auction:config items append value {item:"minecraft:netherite_shovel",name:"下界合金锹",value:115}
data modify storage auction:config items append value {item:"minecraft:netherite_axe",name:"下界合金斧",value:120}
data modify storage auction:config items append value {item:"minecraft:netherite_hoe",name:"下界合金锄",value:108}
# 战斗（cat=3）
data modify storage auction:config items append value {item:"minecraft:wooden_sword",name:"木剑",value:13}
data modify storage auction:config items append value {item:"minecraft:leather_helmet",name:"皮革帽子",value:15}
data modify storage auction:config items append value {item:"minecraft:stone_sword",name:"石剑",value:19}
data modify storage auction:config items append value {item:"minecraft:iron_sword",name:"铁剑",value:34}
data modify storage auction:config items append value {item:"minecraft:bow",name:"弓",value:30}
data modify storage auction:config items append value {item:"minecraft:shield",name:"盾牌",value:28}
data modify storage auction:config items append value {item:"minecraft:diamond_sword",name:"钻石剑",value:64}
data modify storage auction:config items append value {item:"minecraft:crossbow",name:"弩",value:52}
data modify storage auction:config items append value {item:"minecraft:trident",name:"三叉戟",value:68}
data modify storage auction:config items append value {item:"minecraft:netherite_sword",name:"下界合金剑",value:88}
data modify storage auction:config items append value {item:"minecraft:totem_of_undying",name:"不死图腾",value:95}
data modify storage auction:config items append value {item:"minecraft:mace",name:"重锤",value:82}
data modify storage auction:config items append value {item:"minecraft:netherite_chestplate",name:"下界合金胸甲",value:135}
data modify storage auction:config items append value {item:"minecraft:netherite_leggings",name:"下界合金护腿",value:128}
data modify storage auction:config items append value {item:"minecraft:netherite_helmet",name:"下界合金头盔",value:122}
# 杂项（cat=4）
data modify storage auction:config items append value {item:"minecraft:string",name:"线",value:10}
data modify storage auction:config items append value {item:"minecraft:feather",name:"羽毛",value:11}
data modify storage auction:config items append value {item:"minecraft:clay_ball",name:"黏土球",value:13}
data modify storage auction:config items append value {item:"minecraft:name_tag",name:"命名牌",value:36}
data modify storage auction:config items append value {item:"minecraft:saddle",name:"马鞍",value:32}
data modify storage auction:config items append value {item:"minecraft:ender_pearl",name:"末影珍珠",value:40}
data modify storage auction:config items append value {item:"minecraft:elytra",name:"鞘翅",value:66}
data modify storage auction:config items append value {item:"minecraft:dragon_egg",name:"龙蛋",value:60}
data modify storage auction:config items append value {item:"minecraft:experience_bottle",name:"附魔之瓶",value:48}
data modify storage auction:config items append value {item:"minecraft:dragon_head",name:"龙首",value:74}
data modify storage auction:config items append value {item:"minecraft:end_crystal",name:"末地水晶",value:76}
data modify storage auction:config items append value {item:"minecraft:music_disc_pigstep",name:"音乐唱片（猪步）",value:79}
data modify storage auction:config items append value {item:"minecraft:heavy_core",name:"沉重核心",value:145}
data modify storage auction:config items append value {item:"minecraft:heart_of_the_sea",name:"海洋之心",value:120}
data modify storage auction:config items append value {item:"minecraft:recovery_compass",name:"追溯指针",value:112}

# 虚拟主持人「拍卖师」台词（可在此直接调整；动态台词在 host/ 对应函数中）
data modify storage auction:config host set value {}
data modify storage auction:config host.open set value "各位来宾好，欢迎来到盲盒拍卖会！\n观察线索、谨慎出价，小心错误包装！"
data modify storage auction:config host.open_late set value "每轮用快捷栏里的举牌物品右键出价或放弃，\n每次操作限时 10 秒；最后留下的人按当前价成交！"
data modify storage auction:config host.round_show set value "新一轮盲盒登场，\n大家擦亮眼睛！"
data modify storage auction:config host.turn set value "所有人随时可右键举牌加价；\n10 秒无人加价即定音。"
data modify storage auction:config host.deal set value "成交！一锤定音！"
data modify storage auction:config host.void set value "无人出价，本轮流拍，\n下一件更精彩！"
data modify storage auction:config host.miswrap_late set value "哎呀，这件盲盒的稀有度标签有问题——\n这就是错误包装！"
data modify storage auction:config host.settle set value "本次盲盒拍卖会到此结束，\n感谢各位参与！"
data modify storage auction:config host.settle_late set value "最终排名已经公布，\n5 秒后返回等候大厅。"
data modify storage auction:config host.leave_high set value "最高出价者离开了，\n本轮重新起拍！"
data modify storage auction:config host.timeout set value "超时未操作，\n视为放弃本轮。"
