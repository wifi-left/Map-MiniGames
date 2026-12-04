##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 手动选择的队伍：超出本局实际队伍数的选择当作「随机」，先清掉再统一提示
execute if score bw.team.n board matches ..2 run execute as @a[team=bw.wait,scores={bw.team=3..}] run tellraw @s ["§c您选择的队伍在本局不可用，将随机分配。"]
execute if score bw.team.n board matches ..2 run scoreboard players reset @a[team=bw.wait,scores={bw.team=3..}] bw.team
execute if score bw.team.n board matches 3 run execute as @a[team=bw.wait,scores={bw.team=4..}] run tellraw @s ["§c您选择的队伍在本局不可用，将随机分配。"]
execute if score bw.team.n board matches 3 run scoreboard players reset @a[team=bw.wait,scores={bw.team=4..}] bw.team
execute if score bw.team.n board matches 4 run execute as @a[team=bw.wait,scores={bw.team=5..}] run tellraw @s ["§c您选择的队伍在本局不可用，将随机分配。"]
execute if score bw.team.n board matches 4 run scoreboard players reset @a[team=bw.wait,scores={bw.team=5..}] bw.team
execute if score bw.team.n board matches 5 run execute as @a[team=bw.wait,scores={bw.team=6..}] run tellraw @s ["§c您选择的队伍在本局不可用，将随机分配。"]
execute if score bw.team.n board matches 5 run scoreboard players reset @a[team=bw.wait,scores={bw.team=6..}] bw.team
execute if score bw.team.n board matches 6 run execute as @a[team=bw.wait,scores={bw.team=7..}] run tellraw @s ["§c您选择的队伍在本局不可用，将随机分配。"]
execute if score bw.team.n board matches 6 run scoreboard players reset @a[team=bw.wait,scores={bw.team=7..}] bw.team
execute if score bw.team.n board matches 7 run execute as @a[team=bw.wait,scores={bw.team=8..}] run tellraw @s ["§c您选择的队伍在本局不可用，将随机分配。"]
execute if score bw.team.n board matches 7 run scoreboard players reset @a[team=bw.wait,scores={bw.team=8..}] bw.team

# 有效选择：加入对应队伍
execute as @a[team=bw.wait,scores={bw.team=1}] run team join bw.red @s
execute as @a[team=bw.wait,scores={bw.team=2}] run team join bw.blue @s
execute as @a[team=bw.wait,scores={bw.team=3}] run team join bw.yellow @s
execute as @a[team=bw.wait,scores={bw.team=4}] run team join bw.green @s
execute as @a[team=bw.wait,scores={bw.team=5}] run team join bw.orange @s
execute as @a[team=bw.wait,scores={bw.team=6}] run team join bw.black @s
execute as @a[team=bw.wait,scores={bw.team=7}] run team join bw.white @s
execute as @a[team=bw.wait,scores={bw.team=8}] run team join bw.pink @s
