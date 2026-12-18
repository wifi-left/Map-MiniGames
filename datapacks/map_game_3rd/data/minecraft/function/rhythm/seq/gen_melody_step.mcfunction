##
## 节奏回响：按 8 音预制旋律模板循环生成 1 个音符（当前位置 i % 8）
##
scoreboard players operation rhythm.gen.pos board = rhythm.gen.i board
scoreboard players set rhythm.gen.8 board 8
scoreboard players operation rhythm.gen.pos board %= rhythm.gen.8 board
execute store result storage rhythm:temp melody_pos.pos int 1 run scoreboard players get rhythm.gen.pos board
function minecraft:rhythm/seq/melody_append with storage rhythm:temp melody_pos
