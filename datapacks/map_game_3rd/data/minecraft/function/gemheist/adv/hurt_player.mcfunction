advancement revoke @s only gemheist/hurt_player
execute unless score gemheist.state state matches 3..99 run return 0
execute unless entity @s[team=gemheist.red,gamemode=adventure] unless entity @s[team=gemheist.blue,gamemode=adventure] unless entity @s[team=gemheist.yellow,gamemode=adventure] unless entity @s[team=gemheist.green,gamemode=adventure] run return 0
## 读条中受击：若这一击会击倒则留给击倒流程通知双方，否则按普通伤害打断
execute if entity @s[tag=gemheist.channel] store result score gemheist.hp temp run data get entity @s Health 100
execute if entity @s[tag=gemheist.channel] if score gemheist.hp temp matches 551.. run function minecraft:gemheist/steal/interrupt_hurt
tag @s add gemheist.hit.vic