##
## 兽圈争霸：玩家击倒（执行者=玩家；仅阶段一，不真正死亡）
##
execute unless score ranch.state state matches 3 run return 0
execute unless entity @s[team=ranch.red,tag=!ranch.dead,gamemode=adventure] unless entity @s[team=ranch.blue,tag=!ranch.dead,gamemode=adventure] run return 0
tag @s add ranch.dead
tag @s remove ranch.protect
scoreboard players operation @s ranch.t = ranch.cfg.knockdown_ticks board
gamemode spectator @s
clear @s
effect clear @s
title @s title {text:"你被击倒了",color:"red",bold:true}
title @s subtitle {text:"3 秒后在我方出生点复活",color:"yellow"}
execute at @s run playsound minecraft:entity.player.hurt player @s ~ ~ ~ 1 1 1
execute if entity @s[team=ranch.red] run tellraw @a[team=ranch.red] ["§c红队 ",{"selector":"@s"}," §c被击倒了，3 秒后复活。"]
execute if entity @s[team=ranch.red] run tellraw @a[team=ranch.blue] ["§c红队 ",{"selector":"@s"}," §c被击倒了，3 秒后复活。"]
execute if entity @s[team=ranch.blue] run tellraw @a[team=ranch.red] ["§9蓝队 ",{"selector":"@s"}," §9被击倒了，3 秒后复活。"]
execute if entity @s[team=ranch.blue] run tellraw @a[team=ranch.blue] ["§9蓝队 ",{"selector":"@s"}," §9被击倒了，3 秒后复活。"]
