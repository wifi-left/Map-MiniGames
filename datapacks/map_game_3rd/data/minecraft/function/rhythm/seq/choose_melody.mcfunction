##
## 节奏回响：命中 50% 预制旋律时，从旋律池随机选一条并复制其 8 音模板
##
scoreboard players set rhythm.gen.melody_mode board 0
scoreboard players set rhythm.gen.mcount board 0
execute store result score rhythm.gen.mcount board run data get storage rhythm:config melodies
execute if score rhythm.gen.mcount board matches ..0 run return 0
scoreboard players operation rhythm.gen.mmax board = rhythm.gen.mcount board
scoreboard players remove rhythm.gen.mmax board 1
execute store result storage rhythm:temp melody_pick.max int 1 run scoreboard players get rhythm.gen.mmax board
function minecraft:rhythm/seq/melody_pick with storage rhythm:temp melody_pick
execute store result storage rhythm:temp melody_sel.idx int 1 run scoreboard players get rhythm.gen.mpick board
function minecraft:rhythm/seq/melody_copy with storage rhythm:temp melody_sel
scoreboard players set rhythm.gen.melody_mode board 1
