##
## 节奏回响：生成本轮回响序列（纯随机或 8 音预制旋律模板循环补齐）
## rhythm.gen.melody_mode=1 按 melody_notes 模板循环取音；0 每音独立 1..8 随机
##
execute if score rhythm.gen.i board >= rhythm.len board run return 0
execute if score rhythm.gen.melody_mode board matches 1 run function minecraft:rhythm/seq/gen_melody_step
execute if score rhythm.gen.melody_mode board matches 0 run function minecraft:rhythm/seq/gen_random_step
scoreboard players add rhythm.gen.i board 1
return run function minecraft:rhythm/seq/gen
