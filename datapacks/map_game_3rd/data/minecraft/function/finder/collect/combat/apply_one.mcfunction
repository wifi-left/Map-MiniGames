##
## 采蜜大作战：单个受害者扣血（执行者为受害者）
##
execute unless entity @s[team=finder,scores={finder.score=-2147483648..},tag=!finder.dead,gamemode=adventure] run return 0
execute store result score finder.hp temp run data get entity @s Health 100
execute if score finder.hp temp matches ..200 run return run function minecraft:finder/collect/death/simulate
damage @s 2 minecraft:force_damage
execute at @s run playsound minecraft:entity.player.attack.strong player @s ~ ~ ~ 1 1 1
