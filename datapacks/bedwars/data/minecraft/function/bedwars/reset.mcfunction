##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
tellraw @a[tag=bw.player] ["§e重置中..."]
title @a[tag=bw.player] title ["\u00a7eReseting..."]
title @a[tag=bw.player] subtitle ["\u00a7fIt may take some time..."]
gamemode spectator @a[tag=bw.player,gamemode=!creative]

# kill @e[tag=bw.bed.red]
# kill @e[tag=bw.bed.blue]
# kill @e[tag=bw.bed.yellow]
# kill @e[tag=bw.bed.green]
kill @e[tag=bw.bed.beds]
kill @e[tag=bw.spawn,type=marker]
kill @e[tag=iron,type=marker]
kill @e[tag=gold,type=marker]
kill @e[tag=diamond,type=marker]
kill @e[tag=emerald,type=marker]
kill @e[tag=emerald.title]
kill @e[tag=diamond.title]
kill @e[tag=emerald.subtitle]
kill @e[tag=diamond.subtitle]
kill @e[tag=bedwars.icon]

kill @e[tag=dmshop]
kill @e[tag=shop]
kill @e[tag=shop2]

bossbar set minigames:bedwars name ["\u00a7e\u00a7lBEDWARS 起床战争 \u00a77| \u00a7a重置中..."]
bossbar set minigames:bedwars value 1
bossbar set minigames:bedwars max 1
bossbar set minigames:bedwars players
bossbar set minigames:bedwars players @a[team=bw.wait]
bossbar set minigames:bedwars visible true

# 游玩区域的 forceload 在 resets/resetover（复制完成后）统一添加；
# 复制期间由 utils:reset 临时 forceload，复制完会清理

scoreboard players reset @e[type=sheep,tag=bw.tntsheep]
kill @e[type=sheep,tag=bw.tntsheep]
kill @e[type=marker,tag=tntsheep.spawn]

# 新道具：救援平台先把黏液收回来再清标记；防御塔的标记直接清（已搭好的方块交给地图重置）
execute as @e[tag=bw.pf] at @s run function minecraft:bedwars/item/platform_retract
kill @e[tag=bw.pf]
kill @e[tag=bw.tower.building]
kill @e[tag=bw.tower.spawn]
tag @a remove bw.scrolling

scoreboard players set bw.state state -1
scoreboard players set bw.reset board -11
# 清掉上一局的队伍启用状态（本局会按实际队伍数重新启用，避免 8 队地图 → 4 队地图残留）
scoreboard players reset bw.red state
scoreboard players reset bw.blue state
scoreboard players reset bw.yellow state
scoreboard players reset bw.green state
scoreboard players reset bw.orange state
scoreboard players reset bw.black state
scoreboard players reset bw.white state
scoreboard players reset bw.pink state
scoreboard players reset bd.red state
scoreboard players reset bd.blue state
scoreboard players reset bd.yellow state
scoreboard players reset bd.green state
scoreboard players reset bd.orange state
scoreboard players reset bd.black state
scoreboard players reset bd.white state
scoreboard players reset bd.pink state
title @a[tag=bw.player] times 0 200 0
gamemode spectator @a[tag=bw.player,gamemode=adventure]

function bedwars/resets/start

scoreboard objectives modify bw.info displayname ["\u00a7e\u00a7l起床战争"]
scoreboard players reset * bw.info
scoreboard players set bw.date bw.info 20
scoreboard players set bw.air1 bw.info 19
scoreboard players set bw.event bw.info 18
scoreboard players set bw.air2 bw.info 17
scoreboard players set bw.air3 bw.info 8
scoreboard players set bw.info1 bw.info 7
scoreboard players set bw.info2 bw.info 6
scoreboard players set bw.info3 bw.info 5
scoreboard players set bw.air4 bw.info 4
scoreboard players set bw.BottomTitle bw.info 3

scoreboard players display name bw.date bw.info ["\u00a7705/30/26§8 \u00a78m001A"]
scoreboard players display name bw.event bw.info ["没有任何事情"]

# 空行：用空格而不是空字符串，避免新版本侧边栏把空文本行折叠掉
scoreboard players display name bw.air1 bw.info [" "]
scoreboard players display name bw.air2 bw.info [" "]
scoreboard players display name bw.air3 bw.info [" "]
scoreboard players display name bw.air4 bw.info [" "]

scoreboard players display name bw.info1 bw.info ["没有任何信息：\u00a7a0"]
scoreboard players display name bw.info2 bw.info ["没有任何信息：\u00a7a0"]
scoreboard players display name bw.info3 bw.info ["没有任何信息：\u00a7a0"]

## 请勿修改版权信息：
scoreboard players display name bw.BottomTitle bw.info ["\u00a7eBedwars@MiniGame"]

# 侧边栏只显示本局实际启用的队伍（2/4/8 队由地图支持情况决定）
function bedwars/resets/team_rows

scoreboard players reset * bw.axe
scoreboard players reset * bw.pickaxe
scoreboard players reset * bw.armor
scoreboard players add @a bw.armor 0
scoreboard players add @a bw.axe 0
scoreboard players add @a bw.pickaxe 0

tag @a remove bw.shears
tag @a remove bw.speed
tag @a remove bw.jump
tag @a remove bw.attack
tag @a remove bw.armor
tag @a remove bw.fasti
tag @a remove bw.fastii
tag @a remove bw.milk
tag @a remove bw.invul
scoreboard players reset @a bw.milk.t
scoreboard players reset @a bw.invul.t
# 追踪指南针：清掉上一局残留的队伍选择（避免开局误发指南针）
scoreboard players reset @a bw.track.pick
scoreboard players set bw.em board 0
scoreboard players set bw.dm board 0
# 铁/金/锻造绿宝石：每队各自的倒计时与间隔（只有铁和金分团队；间隔会随锻造炉升级变化，见 shop/forge/apply_all）
scoreboard players set bw.forge.red board 0
scoreboard players set bw.forge.blue board 0
scoreboard players set bw.forge.yellow board 0
scoreboard players set bw.forge.green board 0
scoreboard players set bw.forge.orange board 0
scoreboard players set bw.forge.black board 0
scoreboard players set bw.forge.white board 0
scoreboard players set bw.forge.pink board 0
scoreboard players set bw.ir.red board 0
scoreboard players set bw.ir.blue board 0
scoreboard players set bw.ir.yellow board 0
scoreboard players set bw.ir.green board 0
scoreboard players set bw.ir.orange board 0
scoreboard players set bw.ir.black board 0
scoreboard players set bw.ir.white board 0
scoreboard players set bw.ir.pink board 0
scoreboard players set bw.gd.red board 0
scoreboard players set bw.gd.blue board 0
scoreboard players set bw.gd.yellow board 0
scoreboard players set bw.gd.green board 0
scoreboard players set bw.gd.orange board 0
scoreboard players set bw.gd.black board 0
scoreboard players set bw.gd.white board 0
scoreboard players set bw.gd.pink board 0
scoreboard players set bw.ef.red board 0
scoreboard players set bw.ef.blue board 0
scoreboard players set bw.ef.yellow board 0
scoreboard players set bw.ef.green board 0
scoreboard players set bw.ef.orange board 0
scoreboard players set bw.ef.black board 0
scoreboard players set bw.ef.white board 0
scoreboard players set bw.ef.pink board 0
scoreboard players set bw.set.ir.red board 50
scoreboard players set bw.set.ir.blue board 50
scoreboard players set bw.set.ir.yellow board 50
scoreboard players set bw.set.ir.green board 50
scoreboard players set bw.set.ir.orange board 50
scoreboard players set bw.set.ir.black board 50
scoreboard players set bw.set.ir.white board 50
scoreboard players set bw.set.ir.pink board 50
scoreboard players set bw.set.gd.red board 160
scoreboard players set bw.set.gd.blue board 160
scoreboard players set bw.set.gd.yellow board 160
scoreboard players set bw.set.gd.green board 160
scoreboard players set bw.set.gd.orange board 160
scoreboard players set bw.set.gd.black board 160
scoreboard players set bw.set.gd.white board 160
scoreboard players set bw.set.gd.pink board 160
scoreboard players set bw.set.ef.red board 0
scoreboard players set bw.set.ef.blue board 0
scoreboard players set bw.set.ef.yellow board 0
scoreboard players set bw.set.ef.green board 0
scoreboard players set bw.set.ef.orange board 0
scoreboard players set bw.set.ef.black board 0
scoreboard players set bw.set.ef.white board 0
scoreboard players set bw.set.ef.pink board 0

# 加成
scoreboard players set bw.armor.green board 0
scoreboard players set bw.armor.red board 0
scoreboard players set bw.armor.blue board 0
scoreboard players set bw.armor.yellow board 0
scoreboard players set bw.armor.orange board 0
scoreboard players set bw.armor.black board 0
scoreboard players set bw.armor.white board 0
scoreboard players set bw.armor.pink board 0

scoreboard players set bw.sharpness.green board 0
scoreboard players set bw.sharpness.red board 0
scoreboard players set bw.sharpness.blue board 0
scoreboard players set bw.sharpness.yellow board 0
scoreboard players set bw.sharpness.orange board 0
scoreboard players set bw.sharpness.black board 0
scoreboard players set bw.sharpness.white board 0
scoreboard players set bw.sharpness.pink board 0

scoreboard players set bw.haste.green board 0
scoreboard players set bw.haste.red board 0
scoreboard players set bw.haste.blue board 0
scoreboard players set bw.haste.yellow board 0
scoreboard players set bw.haste.orange board 0
scoreboard players set bw.haste.black board 0
scoreboard players set bw.haste.white board 0
scoreboard players set bw.haste.pink board 0

execute as @a[team=bw.wait] run function player:empty_enderchest
execute as @a[team=bw.red] run function player:empty_enderchest
execute as @a[team=bw.blue] run function player:empty_enderchest
execute as @a[team=bw.yellow] run function player:empty_enderchest
execute as @a[team=bw.green] run function player:empty_enderchest
execute as @a[team=bw.orange] run function player:empty_enderchest
execute as @a[team=bw.black] run function player:empty_enderchest
execute as @a[team=bw.white] run function player:empty_enderchest
execute as @a[team=bw.pink] run function player:empty_enderchest

tag @a remove bw.triggeredtrap

# 掉落物等一律按类型清理的实体都交给 clear_entities（只在起床范围内清）
# 临时实体（火球 / 蠹虫 / 铁傀儡 / 僵尸 / 各种临时标记）统一走这里，与游戏结束共用同一份清单
function minecraft:bedwars/resets/clear_entities

scoreboard players set bw.red.trap.1 board -1
scoreboard players set bw.red.trap.2 board -1
scoreboard players set bw.red.trap.3 board -1
scoreboard players set bw.blue.trap.1 board -1
scoreboard players set bw.blue.trap.2 board -1
scoreboard players set bw.blue.trap.3 board -1
scoreboard players set bw.green.trap.1 board -1
scoreboard players set bw.green.trap.2 board -1
scoreboard players set bw.green.trap.3 board -1
scoreboard players set bw.yellow.trap.1 board -1
scoreboard players set bw.yellow.trap.2 board -1
scoreboard players set bw.yellow.trap.3 board -1
scoreboard players set bw.orange.trap.1 board -1
scoreboard players set bw.orange.trap.2 board -1
scoreboard players set bw.orange.trap.3 board -1
scoreboard players set bw.black.trap.1 board -1
scoreboard players set bw.black.trap.2 board -1
scoreboard players set bw.black.trap.3 board -1
scoreboard players set bw.white.trap.1 board -1
scoreboard players set bw.white.trap.2 board -1
scoreboard players set bw.white.trap.3 board -1
scoreboard players set bw.pink.trap.1 board -1
scoreboard players set bw.pink.trap.2 board -1
scoreboard players set bw.pink.trap.3 board -1

# 团队增益：治疗池 / 快速重生（0 = 未购买）
scoreboard players set bw.heal.green board 0
scoreboard players set bw.heal.red board 0
scoreboard players set bw.heal.blue board 0
scoreboard players set bw.heal.yellow board 0
scoreboard players set bw.heal.orange board 0
scoreboard players set bw.heal.black board 0
scoreboard players set bw.heal.white board 0
scoreboard players set bw.heal.pink board 0
scoreboard players set bw.respawn.green board 0
scoreboard players set bw.respawn.red board 0
scoreboard players set bw.respawn.blue board 0
scoreboard players set bw.respawn.yellow board 0
scoreboard players set bw.respawn.orange board 0
scoreboard players set bw.respawn.black board 0
scoreboard players set bw.respawn.white board 0
scoreboard players set bw.respawn.pink board 0
# 永久床模式的重生次数（只有 mode 7 会在 resets/resetover 里改成 6 / 10）
scoreboard players set bw.lives.green board 0
scoreboard players set bw.lives.red board 0
scoreboard players set bw.lives.blue board 0
scoreboard players set bw.lives.yellow board 0
scoreboard players set bw.lives.orange board 0
scoreboard players set bw.lives.black board 0
scoreboard players set bw.lives.white board 0
scoreboard players set bw.lives.pink board 0
# 僵尸潮计时（只有 mode 6 会在 resets/resetover 里改成 120）
scoreboard players set bw.zombie.t board 0
