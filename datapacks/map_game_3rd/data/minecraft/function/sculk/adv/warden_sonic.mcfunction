##
## 幽匿潜行：监守者音波命中 → 固定扣 6 点（force_damage 无视抗性 25）
##
advancement revoke @s only sculk/warden_sonic
execute unless score sculk.state state matches 3..99 run return 0
execute unless entity @s[team=sculk,scores={sculk.gems=0..},tag=!sculk.escaped,tag=!sculk.dead,gamemode=adventure] run return 0
execute store result score sculk.hp.tmp temp run data get entity @s Health 100
scoreboard players set sculk.hp.need board 600
execute if score sculk.hp.tmp temp <= sculk.hp.need board run return run function minecraft:sculk/death/simulate
damage @s 6 minecraft:force_damage
