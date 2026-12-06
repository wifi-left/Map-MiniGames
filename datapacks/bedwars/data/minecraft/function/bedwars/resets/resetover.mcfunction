##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
title @a[tag=bw.player] title ["\u00a7aBedwars"]
title @a[tag=bw.player] subtitle ["\u00a7fEnjoy the game!"]
# 游玩区域 forceload：复制已经结束，API 的临时 forceload 已清理，这里重新添加游戏期间需要的区域
function minecraft:bedwars/resets/area_forceload_add
execute as @e[tag=diamond,type=marker] at @s run summon minecraft:text_display ~ ~2.8 ~ {Tags:["bedwars","diamond.title"],text:"\u00a7b\u00a7l钻石生成点",CustomNameVisible:0b,billboard:"vertical",see_through:false,view_range:0.4f}
execute as @e[tag=diamond,type=marker] at @s run summon minecraft:text_display ~ ~2.5 ~ {Tags:["bedwars","diamond.subtitle"],text:"To be edited",CustomNameVisible:0b,billboard:"vertical",see_through:false,view_range:0.4f}
execute as @e[tag=emerald,type=marker] at @s run summon minecraft:text_display ~ ~2.8 ~ {Tags:["bedwars","emerald.title"],text:"\u00a72\u00a7l绿宝石生成点",CustomNameVisible:0b,billboard:"vertical",see_through:false,view_range:0.4f}
execute as @e[tag=emerald,type=marker] at @s run summon minecraft:text_display ~ ~2.5 ~ {Tags:["bedwars","emerald.subtitle"],text:"To be edited",CustomNameVisible:0b,billboard:"vertical",see_through:false,view_range:0.4f}
execute as @e[tag=diamond,type=marker] at @s run summon minecraft:armor_stand ~ ~2.5 ~ {Tags:["bedwars","diamond.icon","bedwars.icon"],CustomNameVisible:0b,NoBasePlate:true,NoGravity:true,Invisible:true,Invulnerable:true,equipment:{head:{id:"diamond_block"}},DisabledSlots:4144896,Small:true}
execute as @e[tag=emerald,type=marker] at @s run summon minecraft:armor_stand ~ ~2.5 ~ {Tags:["bedwars","emerald.icon","bedwars.icon"],CustomNameVisible:0b,NoBasePlate:true,NoGravity:true,Invisible:true,Invulnerable:true,equipment:{head:{id:"emerald_block"}},DisabledSlots:4144896,Small:true}

tellraw @a[tag=bw.player] ["§a重置完毕！"]
scoreboard players set bw.reset board 0
team join bw.wait @a[tag=GLOBAL.SPEC,team=bw.green]
team join bw.wait @a[tag=GLOBAL.SPEC,team=bw.blue]
team join bw.wait @a[tag=GLOBAL.SPEC,team=bw.red]
team join bw.wait @a[tag=GLOBAL.SPEC,team=bw.yellow]
team join bw.wait @a[tag=GLOBAL.SPEC,team=bw.orange]
team join bw.wait @a[tag=GLOBAL.SPEC,team=bw.black]
team join bw.wait @a[tag=GLOBAL.SPEC,team=bw.white]
team join bw.wait @a[tag=GLOBAL.SPEC,team=bw.pink]
gamemode spectator @a[tag=GLOBAL.SPEC,team=bw.wait]
tag @a[team=bw.wait,tag=!GLOBAL.SPEC] add bw.play
title @a[tag=bw.player] reset
title @a[tag=bw.player] title ["\u00a7eBedwars"]
title @a[tag=bw.player] subtitle ["\u00a7a游戏开始！"]

team modify bw.wait prefix ["",{text:"🛏 旁观",bold:true,color:gray},{text:" | ",color:dark_gray}]

execute if score bw.custom_team board matches 0 run function bedwars/before/selected_team

# 组队优先的分队：全部参与人数（已手动选队 + 等待分配）交给统一分队 API
scoreboard players set bw.team.total board 0
execute as @a[team=bw.wait,tag=!GLOBAL.SPEC] run scoreboard players add bw.team.total board 1
execute as @a[team=bw.red,tag=!GLOBAL.SPEC] run scoreboard players add bw.team.total board 1
execute as @a[team=bw.blue,tag=!GLOBAL.SPEC] run scoreboard players add bw.team.total board 1
execute as @a[team=bw.yellow,tag=!GLOBAL.SPEC] run scoreboard players add bw.team.total board 1
execute as @a[team=bw.green,tag=!GLOBAL.SPEC] run scoreboard players add bw.team.total board 1
execute as @a[team=bw.orange,tag=!GLOBAL.SPEC] run scoreboard players add bw.team.total board 1
execute as @a[team=bw.black,tag=!GLOBAL.SPEC] run scoreboard players add bw.team.total board 1
execute as @a[team=bw.white,tag=!GLOBAL.SPEC] run scoreboard players add bw.team.total board 1
execute as @a[team=bw.pink,tag=!GLOBAL.SPEC] run scoreboard players add bw.team.total board 1

# 剩余玩家交给 utils:team/distribute_cmd_seeded；seed 会把已手动入队的人计入最少人数判断
execute if entity @a[team=bw.wait,tag=!GLOBAL.SPEC] if score bw.team.n board matches 2.. run function minecraft:bedwars/before/distribute_remaining
scoreboard players reset * bw.team
tag @a[team=bw.wait] remove bw.play
tellraw @a ["§a§l[MESSAGE] §6起床战争§b游戏已经开始！"]
tellraw @a[team=bw.blue] ["§6你加入了§9蓝队"]
tellraw @a[team=bw.green] ["§6你加入了§a绿队"]
tellraw @a[team=bw.red] ["§6你加入了§c红队"]
tellraw @a[team=bw.yellow] ["§6你加入了§e黄队"]
tellraw @a[team=bw.orange] ["§6你加入了§6橙队"]
tellraw @a[team=bw.black] ["§6你加入了§0黑队"]
tellraw @a[team=bw.white] ["§6你加入了§f白队"]
tellraw @a[team=bw.pink] ["§6你加入了§d粉队"]
tellraw @a[team=bw.wait] ["§7你现在处于旁观模式。"]
gamemode adventure @a[team=bw.yellow]
gamemode adventure @a[team=bw.blue]
gamemode adventure @a[team=bw.green]
gamemode adventure @a[team=bw.red]
gamemode adventure @a[team=bw.orange]
gamemode adventure @a[team=bw.black]
gamemode adventure @a[team=bw.white]
gamemode adventure @a[team=bw.pink]
# execute as @a run function minecraft:bedwars/before/teleport
execute as @a[tag=bw.play] run function bedwars/during/player/onlytpspawn

scoreboard players operation @a[tag=bw.play] globle.game = bw globle.game

# 只启用本局实际队伍（4 队地图上不会启用橙/黑/白/粉）
execute if score bw.team.n board matches 1.. run scoreboard players set bd.red state 1
execute if score bw.team.n board matches 2.. run scoreboard players set bd.blue state 1
execute if score bw.team.n board matches 3.. run scoreboard players set bd.yellow state 1
execute if score bw.team.n board matches 4.. run scoreboard players set bd.green state 1
execute if score bw.team.n board matches 5.. run scoreboard players set bd.orange state 1
execute if score bw.team.n board matches 6.. run scoreboard players set bd.black state 1
execute if score bw.team.n board matches 7.. run scoreboard players set bd.white state 1
execute if score bw.team.n board matches 8.. run scoreboard players set bd.pink state 1
execute if score bw.team.n board matches 1.. run scoreboard players set bw.red state 1
execute if score bw.team.n board matches 2.. run scoreboard players set bw.blue state 1
execute if score bw.team.n board matches 3.. run scoreboard players set bw.yellow state 1
execute if score bw.team.n board matches 4.. run scoreboard players set bw.green state 1
execute if score bw.team.n board matches 5.. run scoreboard players set bw.orange state 1
execute if score bw.team.n board matches 6.. run scoreboard players set bw.black state 1
execute if score bw.team.n board matches 7.. run scoreboard players set bw.white state 1
execute if score bw.team.n board matches 8.. run scoreboard players set bw.pink state 1

# 侧边栏队伍行（只显示实际队伍）
function bedwars/resets/team_rows


function bedwars/resets/placebed

execute if score bw.mode state matches 1 as @e[tag=bw.bed.beds] at @s run setblock ~ ~ ~ air
# 无床模式：床状态同步为「已破坏」，否则重生判定会以为床还活着
execute if score bw.mode state matches 1 run scoreboard players reset bd.red state
execute if score bw.mode state matches 1 run scoreboard players reset bd.blue state
execute if score bw.mode state matches 1 run scoreboard players reset bd.yellow state
execute if score bw.mode state matches 1 run scoreboard players reset bd.green state
execute if score bw.mode state matches 1 run scoreboard players reset bd.orange state
execute if score bw.mode state matches 1 run scoreboard players reset bd.black state
execute if score bw.mode state matches 1 run scoreboard players reset bd.white state
execute if score bw.mode state matches 1 run scoreboard players reset bd.pink state
# 无床模式没有床可破坏，直接刷新一次人数显示（否则侧边栏会一直显示 ✓）
execute if score bw.mode state matches 1 run function bedwars/during/updateinfo/update

execute if score bw.mode state matches 1 run tellraw @a[tag=bw.player] ["\n   §c§l无床模式§6已启用。\n"]
execute if score bw.mode state matches 2 run tellraw @a[tag=bw.player] ["\n   §a§l全解锁模式§6已启用。\n"]

execute if score bw.mode state matches 3 run tellraw @a[tag=bw.player] ["\n   §d§l经验模式§6已启用。\n"]
execute if score bw.mode state matches 4 run tellraw @a[tag=bw.player] ["\n   §6§l双倍资源§6已启用（生成器速度翻倍，开局每人 10 铁）。\n"]
execute if score bw.mode state matches 5 run tellraw @a[tag=bw.player] ["\n   §a§l职业模式§6已启用（用快捷栏里的「职业栏」右键切换职业）。\n"]
execute if score bw.mode state matches 6 run tellraw @a[tag=bw.player] ["\n   §4§l僵尸潮§6已启用（每 2 分钟各队基地刷一波僵尸）。\n"]
execute if score bw.mode state matches 7 run tellraw @a[tag=bw.player] ["\n   §5§l永久床§6已启用（床无法破坏，重生次数用尽即淘汰）。\n"]

# 侧边栏信息行：队伍数量用本局实际队伍数（地图不支持 8 队时会自动显示四队）
execute if score bw.mode state matches 0 if score bw.team.n board matches 2 run scoreboard players display name bw.info1 bw.info ["游戏模式：§a两队§r · §d普通"]
execute if score bw.mode state matches 0 if score bw.team.n board matches 8 run scoreboard players display name bw.info1 bw.info ["游戏模式：§d八队§r · §d普通"]
execute if score bw.mode state matches 0 unless score bw.team.n board matches 2 unless score bw.team.n board matches 8 run scoreboard players display name bw.info1 bw.info ["游戏模式：§b四队§r · §d普通"]
execute if score bw.mode state matches 1 if score bw.team.n board matches 2 run scoreboard players display name bw.info1 bw.info ["游戏模式：§a两队§r · §c无床"]
execute if score bw.mode state matches 1 if score bw.team.n board matches 8 run scoreboard players display name bw.info1 bw.info ["游戏模式：§d八队§r · §c无床"]
execute if score bw.mode state matches 1 unless score bw.team.n board matches 2 unless score bw.team.n board matches 8 run scoreboard players display name bw.info1 bw.info ["游戏模式：§b四队§r · §c无床"]
execute if score bw.mode state matches 2 if score bw.team.n board matches 2 run scoreboard players display name bw.info1 bw.info ["游戏模式：§a两队§r · §e全解锁"]
execute if score bw.mode state matches 2 if score bw.team.n board matches 8 run scoreboard players display name bw.info1 bw.info ["游戏模式：§d八队§r · §e全解锁"]
execute if score bw.mode state matches 2 unless score bw.team.n board matches 2 unless score bw.team.n board matches 8 run scoreboard players display name bw.info1 bw.info ["游戏模式：§b四队§r · §e全解锁"]
execute if score bw.mode state matches 3 if score bw.team.n board matches 2 run scoreboard players display name bw.info1 bw.info ["游戏模式：§a两队§r · §d经验模式"]
execute if score bw.mode state matches 3 if score bw.team.n board matches 8 run scoreboard players display name bw.info1 bw.info ["游戏模式：§d八队§r · §d经验模式"]
execute if score bw.mode state matches 3 unless score bw.team.n board matches 2 unless score bw.team.n board matches 8 run scoreboard players display name bw.info1 bw.info ["游戏模式：§b四队§r · §d经验模式"]
execute if score bw.mode state matches 4 if score bw.team.n board matches 2 run scoreboard players display name bw.info1 bw.info ["游戏模式：§a两队§r · §6双倍资源"]
execute if score bw.mode state matches 4 if score bw.team.n board matches 8 run scoreboard players display name bw.info1 bw.info ["游戏模式：§d八队§r · §6双倍资源"]
execute if score bw.mode state matches 4 unless score bw.team.n board matches 2 unless score bw.team.n board matches 8 run scoreboard players display name bw.info1 bw.info ["游戏模式：§b四队§r · §6双倍资源"]
execute if score bw.mode state matches 5 if score bw.team.n board matches 2 run scoreboard players display name bw.info1 bw.info ["游戏模式：§a两队§r · §a职业模式"]
execute if score bw.mode state matches 5 if score bw.team.n board matches 8 run scoreboard players display name bw.info1 bw.info ["游戏模式：§d八队§r · §a职业模式"]
execute if score bw.mode state matches 5 unless score bw.team.n board matches 2 unless score bw.team.n board matches 8 run scoreboard players display name bw.info1 bw.info ["游戏模式：§b四队§r · §a职业模式"]
execute if score bw.mode state matches 6 if score bw.team.n board matches 2 run scoreboard players display name bw.info1 bw.info ["游戏模式：§a两队§r · §4僵尸潮"]
execute if score bw.mode state matches 6 if score bw.team.n board matches 8 run scoreboard players display name bw.info1 bw.info ["游戏模式：§d八队§r · §4僵尸潮"]
execute if score bw.mode state matches 6 unless score bw.team.n board matches 2 unless score bw.team.n board matches 8 run scoreboard players display name bw.info1 bw.info ["游戏模式：§b四队§r · §4僵尸潮"]
execute if score bw.mode state matches 7 if score bw.team.n board matches 2 run scoreboard players display name bw.info1 bw.info ["游戏模式：§a两队§r · §5永久床"]
execute if score bw.mode state matches 7 if score bw.team.n board matches 8 run scoreboard players display name bw.info1 bw.info ["游戏模式：§d八队§r · §5永久床"]
execute if score bw.mode state matches 7 unless score bw.team.n board matches 2 unless score bw.team.n board matches 8 run scoreboard players display name bw.info1 bw.info ["游戏模式：§b四队§r · §5永久床"]


execute if score bw.mode state matches 2 run function minecraft:bedwars/resets/unlock_all_buffs

scoreboard players set bw.state state 1

# 事件时间表（总 31:00，细节见 events/during/tick.mcfunction 顶部注释）：
# 钻石升级I 6:00 → 绿宝石I 3:00 → 钻石II 3:00 → 绿宝石II 3:00 → 钻石III 3:00 → 绿宝石III 3:00 → 床破坏 5:00 → 最终对决 5:00 → 平局
scoreboard players set bw.event state 0
scoreboard players set bw.event.countdown board 360
bossbar set minigames:bedwars max 360
bossbar set minigames:bedwars name ["\u00a7f\u00a7lBEDWARS 起床战争 \u00a77| \u00a7b钻石\u00a7e速度升级 I: ",{"score":{"name": "bw.event.countdown","objective": "board"},"color":"light_purple"},"\u00a7es"]
scoreboard players display name bw.event bw.info ["即将：\u00a7b钻石升级 I\u00a7r"]

execute store result score bw.event.time tick run bossbar get minigames:bedwars max
scoreboard players operation bw.event.time tick -= bw.event.countdown board
execute store result bossbar minigames:bedwars value run scoreboard players get bw.event.time tick

# 地图级生成器的基础速度（后面的升级事件会在此基础上加快）
scoreboard players set bw.set.em board 1800
scoreboard players set bw.set.dm board 1200

# 双倍资源（mode 4）：所有生成器间隔减半（含每队的铁/金）
scoreboard players set bw.half board 2
execute if score bw.mode state matches 4 run scoreboard players operation bw.set.em board /= bw.half board
execute if score bw.mode state matches 4 run scoreboard players operation bw.set.dm board /= bw.half board
execute if score bw.mode state matches 4 run scoreboard players operation bw.set.ir.green board /= bw.half board
execute if score bw.mode state matches 4 run scoreboard players operation bw.set.ir.red board /= bw.half board
execute if score bw.mode state matches 4 run scoreboard players operation bw.set.ir.blue board /= bw.half board
execute if score bw.mode state matches 4 run scoreboard players operation bw.set.ir.yellow board /= bw.half board
execute if score bw.mode state matches 4 run scoreboard players operation bw.set.ir.orange board /= bw.half board
execute if score bw.mode state matches 4 run scoreboard players operation bw.set.ir.black board /= bw.half board
execute if score bw.mode state matches 4 run scoreboard players operation bw.set.ir.white board /= bw.half board
execute if score bw.mode state matches 4 run scoreboard players operation bw.set.ir.pink board /= bw.half board
execute if score bw.mode state matches 4 run scoreboard players operation bw.set.gd.green board /= bw.half board
execute if score bw.mode state matches 4 run scoreboard players operation bw.set.gd.red board /= bw.half board
execute if score bw.mode state matches 4 run scoreboard players operation bw.set.gd.blue board /= bw.half board
execute if score bw.mode state matches 4 run scoreboard players operation bw.set.gd.yellow board /= bw.half board
execute if score bw.mode state matches 4 run scoreboard players operation bw.set.gd.orange board /= bw.half board
execute if score bw.mode state matches 4 run scoreboard players operation bw.set.gd.black board /= bw.half board
execute if score bw.mode state matches 4 run scoreboard players operation bw.set.gd.white board /= bw.half board
execute if score bw.mode state matches 4 run scoreboard players operation bw.set.gd.pink board /= bw.half board

# 僵尸潮（mode 6）：首次 2 分钟后开刷
execute if score bw.mode state matches 6 run scoreboard players set bw.zombie.t board 120

# 永久床（mode 7）：每队重生次数（4 队 6 次 / 2 队 10 次 / 8 队 6 次）
execute if score bw.mode state matches 7 run scoreboard players set bw.lives.green board 6
execute if score bw.mode state matches 7 run scoreboard players set bw.lives.red board 6
execute if score bw.mode state matches 7 run scoreboard players set bw.lives.blue board 6
execute if score bw.mode state matches 7 run scoreboard players set bw.lives.yellow board 6
execute if score bw.mode state matches 7 run scoreboard players set bw.lives.orange board 6
execute if score bw.mode state matches 7 run scoreboard players set bw.lives.black board 6
execute if score bw.mode state matches 7 run scoreboard players set bw.lives.white board 6
execute if score bw.mode state matches 7 run scoreboard players set bw.lives.pink board 6
execute if score bw.mode state matches 7 if score bw.team.n board matches 2 run scoreboard players set bw.lives.green board 10
execute if score bw.mode state matches 7 if score bw.team.n board matches 2 run scoreboard players set bw.lives.red board 10
execute if score bw.mode state matches 7 if score bw.team.n board matches 2 run scoreboard players set bw.lives.blue board 10
execute if score bw.mode state matches 7 if score bw.team.n board matches 2 run scoreboard players set bw.lives.yellow board 10
execute if score bw.mode state matches 7 if score bw.team.n board matches 2 run scoreboard players set bw.lives.orange board 10
execute if score bw.mode state matches 7 if score bw.team.n board matches 2 run scoreboard players set bw.lives.black board 10
execute if score bw.mode state matches 7 if score bw.team.n board matches 2 run scoreboard players set bw.lives.white board 10
execute if score bw.mode state matches 7 if score bw.team.n board matches 2 run scoreboard players set bw.lives.pink board 10

# 铁/金生成器的队伍标签已由 resets/points/*（build_points.py 生成）在召唤时写好，运行时不再按距离判定

kill @e[type=item]

# 双倍资源：开局每人 10 铁
execute if score bw.mode state matches 4 run give @a[tag=bw.play] iron_ingot 10

# 职业模式：给每个玩家发「职业栏」（右键循环切换，重生后补发对应套装）
execute if score bw.mode state matches 5 run function minecraft:bedwars/resets/classmode_start

xp set @a[tag=bw.player] 0 levels
xp set @a[tag=bw.player] 0 points

# 补货：商店每秒补货现在只在 bw.state = 1.. 时执行，开局这里立即填充一次，避免开局瞬间空商店
function minecraft:bedwars/shop/resetshop
