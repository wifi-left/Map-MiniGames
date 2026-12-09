##
## 躲猫猫：每 tick 逻辑
##
# 飞行落地先恢复隐身并清标记，避免 follow 因为 hide.flying 卡住
execute as @a[tag=hide.flying] unless data entity @s RootVehicle run function hideseek/ab/land
# 伪装跟随（倒地/飞行在 follow 内部自行跳过；hide.down 未设置也照常跟随）
execute as @a[team=hide.play.ani,gamemode=adventure] at @s run function hideseek/follow

# 清理玩家附近的掉落物，降低卡顿
execute as @a[team=hide.play.ani] at @s run kill @e[type=item,distance=0..8]
execute as @a[team=hide.play.hun] at @s run kill @e[type=item,distance=0..8]

# 掉出地图 / 卡进虚空的兜底传送（沿用原图 kill plane 坐标）
execute in overworld positioned 368 -13 -477 as @a[distance=..2,gamemode=adventure,team=hide.play.ani] run function minecraft:hideseek/p_died
execute in overworld positioned 368 -13 -477 as @a[distance=..2,gamemode=adventure,team=hide.play.hun] run function minecraft:hideseek/p_died

# 滑块起跳（沿用原图机制）
execute as @a[team=hide.play.ani,gamemode=adventure] at @s if block ~ ~-0.5 ~ slime_block run effect give @s levitation 2 30 true
execute as @a[team=hide.play.ani,gamemode=adventure] at @s if block ~ ~-0.5 ~ slime_block run effect give @s slow_falling 10 0 true
execute as @a[team=hide.play.hun,gamemode=adventure] at @s if block ~ ~-0.5 ~ slime_block run effect give @s levitation 2 30 true
execute as @a[team=hide.play.hun,gamemode=adventure] at @s if block ~ ~-0.5 ~ slime_block run effect give @s slow_falling 10 0 true
execute as @e[type=snowball] at @s if block ~ ~-1 ~ soul_sand if block ~ ~ ~ water run kill @s

# 每 0.5 秒：移动轨迹 / 节点光柱
scoreboard players add hide.tickcnt board 1
execute if score hide.tickcnt board matches 10.. run scoreboard players set hide.tickcnt board 0
execute if score hide.tickcnt board matches 0 run function hideseek/track/footstep
execute if score hide.state state matches 1 if score hide.tickcnt board matches 0 run function hideseek/node/beam
# 每 0.25 秒：靠近节点的即时提示
execute if score hide.state state matches 1 if score hide.tickcnt board matches 5 run function hideseek/node/prompt_ani
execute if score hide.state state matches 1 if score hide.tickcnt board matches 5 run function hideseek/node/prompt_hun
