##
## 节奏回响：本次丢弃编号正确，推进输入进度并刷新 expect（执行者为玩家）
##
scoreboard players add @s rhythm.progress 1
execute if score @s rhythm.progress >= rhythm.len board run tag @s add rhythm.passed
execute if score @s rhythm.progress < rhythm.len board run function minecraft:rhythm/seq/refresh_expect
