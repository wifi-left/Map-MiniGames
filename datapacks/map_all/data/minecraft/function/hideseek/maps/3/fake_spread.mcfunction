## 雪山：假方块分散区域（x 258..310, y -32..25, z -617..-541）
## 先在区域内随机取点，再用 spreadplayers 贴到 y=28 以下的地表，避免悬空/埋进方块
execute store result entity @s Pos[0] double 1 run random value 258..310
execute store result entity @s Pos[1] double 1 run random value -32..25
execute store result entity @s Pos[2] double 1 run random value -617..-541
execute at @s run spreadplayers ~ ~ 0 1 under 28 false @s
