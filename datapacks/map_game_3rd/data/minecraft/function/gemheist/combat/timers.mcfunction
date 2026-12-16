## 偷取冷却
execute as @a[tag=gemheist.stealcd] run scoreboard players remove @s gemheist.t 1
execute as @a[tag=gemheist.stealcd,scores={gemheist.t=..0}] run tag @s remove gemheist.stealcd

## 重生保护
execute as @a[tag=gemheist.protect] run scoreboard players remove @s gemheist.t 1
execute as @a[tag=gemheist.protect,scores={gemheist.t=..0}] run tag @s remove gemheist.protect

## 击倒重生倒计时（3 秒 = 60 tick）
execute as @a[tag=gemheist.dead] run scoreboard players remove @s gemheist.t 1
execute as @a[tag=gemheist.dead,team=gemheist.red,scores={gemheist.t=..0}] at @s run function minecraft:gemheist/combat/respawn_red
execute as @a[tag=gemheist.dead,team=gemheist.blue,scores={gemheist.t=..0}] at @s run function minecraft:gemheist/combat/respawn_blue
execute as @a[tag=gemheist.dead,team=gemheist.yellow,scores={gemheist.t=..0}] at @s run function minecraft:gemheist/combat/respawn_yellow
execute as @a[tag=gemheist.dead,team=gemheist.green,scores={gemheist.t=..0}] at @s run function minecraft:gemheist/combat/respawn_green
