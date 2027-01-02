# 根据已缩圈轮次选择下一轮间隔（前慢后快：int1 -> int2 -> int3）
execute if score pillar.remove.now board matches ..10 run scoreboard players operation pillar.round.timer tick = pillar.round.int1 tick
execute if score pillar.remove.now board matches 11..22 run scoreboard players operation pillar.round.timer tick = pillar.round.int2 tick
execute if score pillar.remove.now board matches 23..34 run scoreboard players operation pillar.round.timer tick = pillar.round.int3 tick
