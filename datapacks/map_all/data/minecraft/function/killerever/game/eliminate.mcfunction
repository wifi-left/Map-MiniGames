##
## 密室杀手：统一淘汰（清空背包、立即旁观、传送到存活玩家）
## 以被淘汰玩家为 @s 执行
##
execute if entity @s[gamemode=spectator] run return 0
# 死者的枪先掉在原地
function minecraft:killerever/game/drop_guns
scoreboard players set @s killer.cd 0
xp set @s 0 points
xp set @s 0 levels
clear @s
effect clear @s
# 击中反馈：全玩家可见的粒子和声音
execute at @s run particle minecraft:damage_indicator ~ ~1 ~ 0.3 0.5 0.3 0 10 normal @a
execute at @s run particle minecraft:crit ~ ~1 ~ 0.3 0.5 0.3 0.1 20 normal @a
execute at @s run particle minecraft:dust{color:16711680,scale:1.2} ~ ~1 ~ 0.3 0.5 0.3 0.05 20 normal @a
execute at @s run playsound entity.player.hurt player @a ~ ~ ~ 1 1 1
gamemode spectator @s
tellraw @s ["§c你被淘汰了！"]
playsound entity.enderman.teleport player @s ~ ~ ~ 1 0.8 1
execute as @s at @s if entity @a[team=play.killer,gamemode=adventure] run tp @s @r[team=play.killer,gamemode=adventure]
