##
## 节奏回响：把展示行（storage rhythm:temp row）的通关用时 tick 换算为秒字符串
## 1 tick = 0.05 秒，精确到 0.01 秒（如 1.25 秒）；结果写入 row.time_text
## 未通关时不生成 time_text（展示方显示“未通关”）
##
data remove storage rhythm:temp row.time_text
execute unless data storage rhythm:temp row{finished:1b} run return 0

# 计分板换算：centi = time * 5，sec = centi / 100，rem = centi % 100
scoreboard players set rhythm.disp.t board 0
execute store result score rhythm.disp.t board run data get storage rhythm:temp row.time
scoreboard players set rhythm.disp.5 board 5
scoreboard players set rhythm.disp.100 board 100
scoreboard players operation rhythm.disp.t board *= rhythm.disp.5 board
scoreboard players operation rhythm.disp.sec board = rhythm.disp.t board
scoreboard players operation rhythm.disp.sec board /= rhythm.disp.100 board
scoreboard players operation rhythm.disp.rem board = rhythm.disp.t board
scoreboard players operation rhythm.disp.rem board %= rhythm.disp.100 board

# 写入格式化参数并生成字符串（小数部分不足两位时补 0）
data modify storage rhythm:temp timefmt set value {sec:0,rem:0}
execute store result storage rhythm:temp timefmt.sec int 1 run scoreboard players get rhythm.disp.sec board
execute store result storage rhythm:temp timefmt.rem int 1 run scoreboard players get rhythm.disp.rem board
execute if score rhythm.disp.rem board matches ..9 run function minecraft:rhythm/over/fmt_pad with storage rhythm:temp timefmt
execute if score rhythm.disp.rem board matches 10.. run function minecraft:rhythm/over/fmt_nopad with storage rhythm:temp timefmt
