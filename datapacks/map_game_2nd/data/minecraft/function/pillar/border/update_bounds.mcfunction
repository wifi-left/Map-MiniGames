# 根据 pillar.remove.now（-1..35）更新当前方形逻辑边界与粒子宏参数
# 排除的墙块坐标：leftBlock=-135+n, rightBlock=-57-n, zminBlock=574+n, zmaxBlock=652-n
# 安全区边界为墙块内侧面：left=-134+n, right=-57-n, zmin=575+n, zmax=652-n
# 安全区为严格位于四个平面之间：left < x < right 且 zmin < z < zmax
scoreboard players set c100 temp 100
scoreboard players operation pillar.border.n100 board = pillar.remove.now board
scoreboard players operation pillar.border.n100 board *= c100 temp

scoreboard players set pillar.border.left board -134
scoreboard players operation pillar.border.left board += pillar.remove.now board
scoreboard players set pillar.border.right board -57
scoreboard players operation pillar.border.right board -= pillar.remove.now board
scoreboard players set pillar.border.zmin board 575
scoreboard players operation pillar.border.zmin board += pillar.remove.now board
scoreboard players set pillar.border.zmax board 652
scoreboard players operation pillar.border.zmax board -= pillar.remove.now board

# 放大 100 倍，供玩家坐标（Pos*100）比较
scoreboard players set pillar.border.l board -13400
scoreboard players operation pillar.border.l board += pillar.border.n100 board
scoreboard players set pillar.border.r board -5700
scoreboard players operation pillar.border.r board -= pillar.border.n100 board
scoreboard players set pillar.border.zn board 57500
scoreboard players operation pillar.border.zn board += pillar.border.n100 board
scoreboard players set pillar.border.zf board 65200
scoreboard players operation pillar.border.zf board -= pillar.border.n100 board

# 当前安全区水平范围 2*半径（n=-1 时 79，n=35 时 7）；存入存储时减半
scoreboard players operation pillar.border.radius board = pillar.remove.now board
scoreboard players set c2 temp 2
scoreboard players operation pillar.border.radius board *= c2 temp
scoreboard players set pillar.border.r2 board 77
scoreboard players operation pillar.border.r2 board -= pillar.border.radius board

# 缩圈进度显示值（0..36）
scoreboard players operation pillar.round.progress board = pillar.remove.now board
scoreboard players add pillar.round.progress board 1

# 写入存储供粒子/生物雨宏使用
execute store result storage minecraft:temp pillar_border.x1 int 1 run scoreboard players get pillar.border.left board
execute store result storage minecraft:temp pillar_border.x2 int 1 run scoreboard players get pillar.border.right board
execute store result storage minecraft:temp pillar_border.z1 int 1 run scoreboard players get pillar.border.zmin board
execute store result storage minecraft:temp pillar_border.z2 int 1 run scoreboard players get pillar.border.zmax board
execute store result storage minecraft:temp pillar_event.radius double 0.5 run scoreboard players get pillar.border.r2 board
