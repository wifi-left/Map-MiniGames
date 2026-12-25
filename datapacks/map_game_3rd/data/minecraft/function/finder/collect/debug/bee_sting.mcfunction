##
## 采蜜大作战：对自己触发一次蜂蜇模拟（扣 8 点）
## 用法：/execute as <玩家> run function finder/collect/debug/bee_sting
##
execute store result score finder.hp temp run data get entity @s Health 100
execute if score finder.hp temp matches ..800 run return run function minecraft:finder/collect/death/simulate
damage @s 8 minecraft:force_damage
tellraw @s ["§a[采蜜大作战调试] 已触发一次蜂蜇（扣 8 点）。"]
