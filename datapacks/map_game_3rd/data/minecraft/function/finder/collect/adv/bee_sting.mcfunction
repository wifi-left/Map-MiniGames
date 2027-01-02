##
## 采蜜大作战：蜜蜂蜇刺（进度触发，执行者为被蜇玩家）
## 模拟固定扣 8 点；生命见底（≤8）转入模拟死亡
##
advancement revoke @s only finder/collect/bee_sting
execute unless score finder.state state matches 3..99 run return 0
execute unless entity @s[team=finder,scores={finder.score=-2147483648..},tag=!finder.dead,gamemode=adventure] run return 0
execute store result score finder.hp temp run data get entity @s Health 100
execute if score finder.hp temp matches ..800 run return run function minecraft:finder/collect/death/simulate
damage @s 8 minecraft:force_damage
execute at @s run playsound minecraft:entity.player.hurt player @s ~ ~ ~ 1 1 1
