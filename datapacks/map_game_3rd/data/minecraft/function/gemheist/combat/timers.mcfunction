##
## 宝石大劫案：偷取冷却/重生保护/击倒重生倒计时（仅 4 个 play 队伍中的在线玩家）
##
execute as @a[team=gemheist.red] run function minecraft:gemheist/combat/timers_one
execute as @a[team=gemheist.blue] run function minecraft:gemheist/combat/timers_one
execute as @a[team=gemheist.yellow] run function minecraft:gemheist/combat/timers_one
execute as @a[team=gemheist.green] run function minecraft:gemheist/combat/timers_one

## 击倒重生（3 秒 = 60 tick）
execute as @a[team=gemheist.red,tag=gemheist.dead,scores={gemheist.t=..0}] at @s run function minecraft:gemheist/combat/respawn_red
execute as @a[team=gemheist.blue,tag=gemheist.dead,scores={gemheist.t=..0}] at @s run function minecraft:gemheist/combat/respawn_blue
execute as @a[team=gemheist.yellow,tag=gemheist.dead,scores={gemheist.t=..0}] at @s run function minecraft:gemheist/combat/respawn_yellow
execute as @a[team=gemheist.green,tag=gemheist.dead,scores={gemheist.t=..0}] at @s run function minecraft:gemheist/combat/respawn_green
