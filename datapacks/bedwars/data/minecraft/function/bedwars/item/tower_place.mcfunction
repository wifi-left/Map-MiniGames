# 速建防御塔：生物蛋落地后的标记（执行者 = 标记）
# 还没定朝向 = 生物蛋使用统计没触发 → 走兜底（会打印一条明显的调试提示）
execute if entity @s[tag=bw.tower.noface] at @s run function minecraft:bedwars/item/tower_place_fallback

# 边界校验（占地 5×5、高 7 层，再各留 2 格余量，含 y 轴）
# 当前游戏区域：x[-492,-116]、z[1521,1899]、y 下限 -64；y>=117 每秒会被清空
# 塔基最低 -64（留 4 格余量后取 -60）；塔顶最高 116 → 基座 y 最高 110
execute store result score @s bw.tmp.x run data get entity @s Pos[0] 100
execute store result score @s bw.tmp.y run data get entity @s Pos[1] 100
execute store result score @s bw.tmp.z run data get entity @s Pos[2] 100
scoreboard players set @s bw.tmp.ok 0
execute if score @s bw.tmp.x matches -48800..-12000 if score @s bw.tmp.y matches -6000..11000 if score @s bw.tmp.z matches 152500..189500 run scoreboard players set @s bw.tmp.ok 1
execute if score @s bw.tmp.ok matches 0 at @s run function minecraft:bedwars/item/tower_refuse
execute if score @s bw.tmp.ok matches 1 run function minecraft:bedwars/item/tower_begin
