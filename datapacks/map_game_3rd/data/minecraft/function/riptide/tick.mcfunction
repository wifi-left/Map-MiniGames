##
## 激流回旋：每 tick 逻辑（由 map_main/main 在 riptide.state 1.. 时于 parkourworld 调用）
##
execute unless score riptide.state state matches 1.. run return 0

# 每 tick 清理玩家周围 5 格内掉落物
execute in parkourworld as @a[team=riptide] at @s run kill @e[type=item,distance=..5]

# 仅正式比赛（状态 4）执行区域判定
execute unless score riptide.state state matches 4 run return 0

# 没有仍在参赛（冒险模式）的参与者：直接提前结算
execute unless entity @a[team=riptide,gamemode=adventure] run return run function minecraft:riptide/over/over

# 起点/终点区域（x 640..642、y -47..-41、z -1..9）与检查点区域（x 640..643、y -47..-41、z -226..-216）上升沿检测
execute in parkourworld as @a[team=riptide,gamemode=adventure] at @s unless entity @s[x=640,y=-47,z=-1,dx=2,dy=6,dz=10] run tag @s remove riptide.in_finish
execute in parkourworld as @a[team=riptide,gamemode=adventure] at @s unless entity @s[x=640,y=-47,z=-226,dx=3,dy=6,dz=10] run tag @s remove riptide.in_cp
execute in parkourworld as @a[team=riptide,gamemode=adventure,tag=!riptide.in_cp] at @s if entity @s[x=640,y=-47,z=-226,dx=3,dy=6,dz=10] run function minecraft:riptide/lap/enter_cp
execute in parkourworld as @a[team=riptide,gamemode=adventure,tag=!riptide.in_finish] at @s if entity @s[x=640,y=-47,z=-1,dx=2,dy=6,dz=10] run function minecraft:riptide/lap/enter_finish
execute in parkourworld as @a[team=riptide,gamemode=adventure,tag=riptide.in_finish] at @s if entity @s[x=640,y=-47,z=-1,dx=2,dy=6,dz=10] run function minecraft:riptide/lap/at_finish
