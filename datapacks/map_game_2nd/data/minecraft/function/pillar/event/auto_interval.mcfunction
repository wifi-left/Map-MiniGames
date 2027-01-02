# 自动间隔 = clamp(round(T/8), 30, 60) 秒
scoreboard players operation tmp.auto temp = pillar.time.total tick
scoreboard players add tmp.auto temp 4
scoreboard players set c8 temp 8
scoreboard players operation tmp.auto temp /= c8 temp
execute if score tmp.auto temp matches ..29 run scoreboard players set tmp.auto temp 30
execute if score tmp.auto temp matches 61.. run scoreboard players set tmp.auto temp 60
scoreboard players operation pillar.event.interval tick = tmp.auto temp
