##
## 密室杀手：游戏结束
##
scoreboard players set killer.state state 100
tag @a remove killer.gun.self
tag @a remove killer.gun.hit
kill @e[tag=killer.gun.bullet]
kill @e[tag=killer.gun.point]
kill @e[tag=killer.knife.fly]
kill @e[tag=killer.swap.pa]
kill @e[tag=killer.swap.pb]
kill @e[type=arrow,tag=killer.arrow]
kill @e[type=armor_stand,tag=killer.bow]
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{killer:1}}}}]
# 巨树度假村：游戏结束立即复位卷帘门 / 断桥
execute if score killer.map.now board matches 2 run function minecraft:killerever/special/mechanisms_reset
# 雪山村庄：游戏结束清理寒冷机制
execute if score killer.map.now board matches 3 run function minecraft:killerever/special/cold_cleanup
tellraw @a ["§a[I] ",{"text":"密室杀手","color":"red","bold":true}," §a: §b游戏结束！"]
tellraw @a[team=play.killer] ["\n§c    杀手：",{"selector":"@a[tag=killer.killer]"},"\n\n    §b侦探：",{"selector":"@a[tag=killer.saver]"},"\n"]
tellraw @a[team=wait.killer] ["\n§c    杀手：",{"selector":"@a[tag=killer.killer]"},"\n\n    §b侦探：",{"selector":"@a[tag=killer.saver]"},"\n"]
# 结算：谁击杀了杀手 + 最后谁存活（要在转旁观/清标签之前）
function minecraft:killerever/over/summary
# 小游戏派对计分（杀手 获胜3+存活1；平民 获胜2+存活1+击杀过杀手1，上限 4）
function minecraft:killerever/over/award
schedule function minecraft:killerever/tp 5s
gamemode spectator @a[team=wait.killer]
gamemode spectator @a[team=play.killer]
# 清空手枪冷却与经验条
scoreboard players set @a[team=play.killer] killer.cd 0
xp set @a[team=play.killer] 0 points
xp set @a[team=play.killer] 0 levels
tag @a remove killer.killer
tag @a remove killer.saver
tag @a remove killer.runner
tag @a remove killer.swap.a
tag @a remove killer.swap.b
tag @a remove killer.swap.self
tag @a remove killer.keykill
bossbar set killerever:timer players
