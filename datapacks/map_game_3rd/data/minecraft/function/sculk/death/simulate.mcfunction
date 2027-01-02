##
## 幽匿潜行：模拟死亡（不触发真正死亡，不进入原版死亡界面）
## 掉落全部背包物品（参考 utils 的 player:loot_item/ground）与全部携带宝石，
## 转为旁观并在 3 秒后于起点满血复活。
##
execute if entity @s[tag=sculk.escaped] run return 0
execute if entity @s[tag=sculk.dead] run return 0

# 掉落背包全部物品（护甲/副手/快捷栏/物品栏）
execute in minecraft:overworld at @s run function player:loot_item/ground
clear @s

# 掉落全部携带宝石到当前位置
function minecraft:sculk/death/drop_loop

tag @s add sculk.dead
scoreboard players operation @s sculk.respawn = sculk.cfg.respawn_seconds board
scoreboard players set sculk.respawn.tmp board 20
scoreboard players operation @s sculk.respawn *= sculk.respawn.tmp board
scoreboard players operation @s sculk.respawn_sec = sculk.cfg.respawn_seconds board
gamemode spectator @s
title @s title {text:"你已倒下",color:"red",bold:true}
title @s subtitle {text:"3 秒后在起点复活",color:"yellow"}
tellraw @a[team=sculk,scores={sculk.gems=0..}] [{"selector":"@s"}," §c被击倒了，掉落了全部物品与携带宝石！"]
execute at @s run playsound minecraft:entity.player.hurt player @s ~ ~ ~ 1 1 1
