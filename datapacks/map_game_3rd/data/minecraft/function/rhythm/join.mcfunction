##
## 节奏回响：加入等候大厅
##
team join rhythm @s
team modify rhythm friendlyFire false
team modify rhythm collisionRule never
gamemode adventure @s[gamemode=spectator]
tellraw @a [{"selector":"@s"}," §a加入了",{bold:true,color:"gold",text:"节奏回响"}]
title @s title [{bold:true,color:"gold",text:"节奏回响"}]
title @s subtitle ["倾听回响 · 复现节奏！"]
tellraw @s ["\n ",{bold:true,color:"gold",text:"节奏回响"},"§6：8 个彩色音符方块会按节拍依次发出音符粒子与音效，记住这段回响序列，再用快捷栏 1-8 的音符物品按 Q 丢弃、按顺序复现！序列从 2 音开始每轮加长到 10 音，每人 1 条命，错音或超时立即淘汰；成功复现 10 音者按复现用时排名！\n"]
execute in minecraft:overworld run tp @s -452 -45 332 0 0
execute in minecraft:overworld run spawnpoint @s -452 -45 332 0 0

execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 10 1 1
clear @s
effect clear @s
function player:full_health

# 清理可能的残留标签与计分
tag @s remove rhythm.alive
tag @s remove rhythm.out
tag @s remove rhythm.failed
tag @s remove rhythm.finished
tag @s remove rhythm.passed
tag @s remove rhythm.ranked
tag @s remove rhythm.rank.new
tag @s remove rhythm.ordered
tag @a[team=rhythm] remove rhythm.ranked
tag @a[team=rhythm] remove rhythm.rank.new
tag @a[team=rhythm] remove rhythm.ordered
scoreboard players reset @s rhythm.reached
scoreboard players reset @s rhythm.progress
scoreboard players reset @s rhythm.expect
scoreboard players reset @s rhythm.finish
scoreboard players reset @s rhythm.rank
scoreboard players reset @s rhythm.idx

# 游戏进行中加入：自动旁观
execute if score rhythm.state state matches 1..99 run function minecraft:rhythm/spec
tellraw @s[tag=GLOBAL.SPEC] ["\n§7  你已开启§b全局旁观者模式§7。\n  §7由于你进入游戏后会变为旁观模式，请使用 §6/trigger hub§7 返回大厅。\n  ",{"text":"§a§l点击此处，或者使用 §6§l/trigger spec set 3 §a§l退出全局旁观者模式","bold":true,"click_event":{"action":"run_command","command":"/trigger spec set 3"},"hover_event":{"action":"show_text","value":"§c点击此处退出全局旁观者模式"}},"\n"]
execute as @s[tag=GLOBAL.SPEC] at @s run gamemode spectator
