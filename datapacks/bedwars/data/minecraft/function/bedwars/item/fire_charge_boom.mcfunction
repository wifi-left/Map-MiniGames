# 在影子所在位置（挂载成功时 = 火球精确命中点）做一次方块爆破
# 半径 3 格（range 35 ≈ 3.0 格），威力比 TNT 羊小：profile "small" 只能破坏
# 羊毛 / 深色橡木木板 / 梯子 / 切制砂岩 —— 末地石、黑曜石、防爆玻璃都不会被炸掉
# 伤害、击退、音效、粒子都由原版火球自己的爆炸负责，所以这里不生成苦力怕，避免双倍伤害

# 边界：只要求爆炸中心在游戏区域内，不留额外余量
execute store result score @s bw.tmp.x run data get entity @s Pos[0] 100
execute store result score @s bw.tmp.y run data get entity @s Pos[1] 100
execute store result score @s bw.tmp.z run data get entity @s Pos[2] 100
scoreboard players set @s bw.tmp.ok 0
execute if score @s bw.tmp.x matches -49200..-11600 if score @s bw.tmp.y matches -6400..12000 if score @s bw.tmp.z matches 152100..189900 run scoreboard players set @s bw.tmp.ok 1
execute if score @s bw.tmp.ok matches 1 run function cmdtnt:rays {range:35,profile:"small"}

tag @s remove bw.fb.attached
kill @s
