##
## 密室杀手：15 秒结束，公布身份、发放物品并正式开始
##
# 重新统计存活玩家（15 秒内可能有人加入/离开）
scoreboard players set play.killer tick 0
execute as @a[team=play.killer,gamemode=adventure] run scoreboard players add play.killer tick 1
# 清空上一局的击杀者记录（防止离线玩家带回旧数据）
scoreboard players reset @a killer.by
# 清空上一局的派对得分和“击杀过杀手”标记
scoreboard players set @a killer.points 0
tag @a remove killer.keykill
tag @a remove killer.tobeassained
# 每局重置飞刀空剑机会（初始 1 次，击杀最多补回 1 次）
scoreboard players set @a[team=play.killer] killer.knife.charge 1
tag @a[team=play.killer,gamemode=adventure] add killer.tobeassained

# 全局提示先发，随后 getjob 的身份标题会覆盖为各自身份
title @a[team=play.killer] title ["\u00a7c\u00a7l密室杀手"]
title @a[team=play.killer] subtitle ["\u00a7e身份公布！"]
tellraw @a[team=play.killer] ["\n§b§l密室杀手 ＞ §a身份公布，游戏开始！\n"]
# 雪山村庄：寒冷机制提醒
execute if score killer.map.now board matches 3 run title @a[team=play.killer] actionbar ["§b寒冷机制 §7· §6靠近营火§7回温，§b饮品§7可解寒"]

function minecraft:killerever/assain_job
tellraw @a[team=play.killer,tag=killer.killer] ["\n\u00a7c你的杀手队友（头顶红色粒子）：\n",{selector:"@a[team=play.killer,tag=killer.killer,gamemode=adventure]"},"\n"]

execute as @a[team=play.killer,tag=killer.killer,gamemode=adventure] run function minecraft:killerever/game/give_killer
execute as @a[team=play.killer,tag=killer.saver,gamemode=adventure] run function minecraft:killerever/game/give_detective

scoreboard players set killer.state state 2
scoreboard players operation killer.time tick = killer.settings.time state
scoreboard players set 60 tick 60
scoreboard players operation killer.time tick *= 60 tick
scoreboard players set @a[team=play.killer] killer.cd 0
xp set @a[team=play.killer] 0 points
xp set @a[team=play.killer] 0 levels
bossbar set killerever:timer name "§c§l密室杀手 §r§7· §e剩余时间"
bossbar set killerever:timer color red
execute if score killer.settings.time state matches 3 run bossbar set killerever:timer max 180
execute if score killer.settings.time state matches 5 run bossbar set killerever:timer max 300
execute if score killer.settings.time state matches 8 run bossbar set killerever:timer max 480
execute if score killer.settings.time state matches 10 run bossbar set killerever:timer max 600
execute store result bossbar killerever:timer value run scoreboard players get killer.time tick
function minecraft:killerever/timer/update_playing

playsound entity.enderman.scream player @a[team=play.killer] ~ ~ ~ 1 0.8 1
tag @a remove killer.gun.self
kill @e[tag=killer.gun.bullet]
kill @e[tag=killer.gun.point]
kill @e[tag=killer.knife.fly]
