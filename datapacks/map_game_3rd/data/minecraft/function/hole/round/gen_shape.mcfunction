##
## 洞洞墙：程序随机拼接生成本轮洞形（7×5 墙格实心标记）
## 主洞：40% 地面洞（行1起，高2~3、宽1~2）/ 35% 高处2格高洞（行2~3/3~4/4~5，宽1~2）/ 25% 高处3格高洞（行2~4/3~5，宽1~2）
## 再随机叠加：横向翼展（35%，长1~2）、顶部凸起（35%，仅2格高洞加至3格高且不超5行）、第二洞（20%）
## 玩家将有高度平台可走到高处，无需跳跃；全墙最多3格高度，减少大面积空白
##
scoreboard players set hole.wall.shape board 0
execute store result score hole.wall.color board run random value 1..16
function minecraft:hole/shape/fill_solid

# 1) 主洞模式：1 地面 / 2 高处2格 / 3 高处3格
execute store result score hole.gen.roll board run random value 1..100
scoreboard players set hole.gen.mode board 1
execute if score hole.gen.roll board matches 41..75 run scoreboard players set hole.gen.mode board 2
execute if score hole.gen.roll board matches 76.. run scoreboard players set hole.gen.mode board 3

# 2) 主洞行范围
scoreboard players set hole.gen.base.r1 board 1
scoreboard players set hole.gen.base.r2 board 2
# 地面洞：偏重 2 格高，35% 概率 3 格高（mode1 的 roll 范围 1..40）
execute if score hole.gen.mode board matches 1 if score hole.gen.roll board matches 27.. run scoreboard players set hole.gen.base.r2 board 3
# 高处 2 格高洞：起始行随机 2..4（2~3 / 3~4 / 4~5）
execute store result score hole.gen.tmp board run random value 2..4
execute if score hole.gen.mode board matches 2 run scoreboard players operation hole.gen.base.r1 board = hole.gen.tmp board
execute if score hole.gen.mode board matches 2 run scoreboard players operation hole.gen.base.r2 board = hole.gen.tmp board
execute if score hole.gen.mode board matches 2 run scoreboard players add hole.gen.base.r2 board 1
# 高处 3 格高洞：起始行随机 2..3（2~4 / 3~5）
execute store result score hole.gen.tmp board run random value 2..3
execute if score hole.gen.mode board matches 3 run scoreboard players operation hole.gen.base.r1 board = hole.gen.tmp board
execute if score hole.gen.mode board matches 3 run scoreboard players operation hole.gen.base.r2 board = hole.gen.tmp board
execute if score hole.gen.mode board matches 3 run scoreboard players add hole.gen.base.r2 board 2

# 3) 主洞宽度：1~2（不出现 3 宽大洞）
execute store result score hole.gen.base.w board run random value 1..2
function minecraft:hole/gen/pick_col
function minecraft:hole/gen/carve_base

# 4) 随机横向翼展（35%，长度 1~2）
execute store result score hole.gen.roll board run random value 1..100
execute if score hole.gen.roll board matches ..35 run function minecraft:hole/gen/wing

# 5) 随机顶部凸起（35%，仅对 2 格高洞生效：地面行1~2 -> 1~3；高处2~3 -> 2~4；高处3~4 -> 3~5）
execute store result score hole.gen.roll board run random value 1..100
execute if score hole.gen.roll board matches ..35 if score hole.gen.mode board matches 1 if score hole.gen.base.r2 board matches 2 run function minecraft:hole/gen/top
execute if score hole.gen.roll board matches ..35 if score hole.gen.mode board matches 2 if score hole.gen.base.r2 board matches ..4 run function minecraft:hole/gen/top

# 6) 随机第二洞（20%）
execute store result score hole.gen.roll board run random value 1..100
execute if score hole.gen.roll board matches ..20 run function minecraft:hole/gen/second
