##
## 洞洞墙：随机第二洞（20%：50% 地面 1×2/2×2，30% 高处2格高1宽，20% 高处3格高1宽）
##
execute store result score hole.gen.roll2 board run random value 1..100
scoreboard players set hole.gen.base.r1 board 1
scoreboard players set hole.gen.base.r2 board 2
# 高处 2 格高：起始行 2..4
execute store result score hole.gen.tmp board run random value 2..4
execute if score hole.gen.roll2 board matches 51..80 run scoreboard players operation hole.gen.base.r1 board = hole.gen.tmp board
execute if score hole.gen.roll2 board matches 51..80 run scoreboard players operation hole.gen.base.r2 board = hole.gen.tmp board
execute if score hole.gen.roll2 board matches 51..80 run scoreboard players add hole.gen.base.r2 board 1
# 高处 3 格高：起始行 2..3
execute store result score hole.gen.tmp board run random value 2..3
execute if score hole.gen.roll2 board matches 81.. run scoreboard players operation hole.gen.base.r1 board = hole.gen.tmp board
execute if score hole.gen.roll2 board matches 81.. run scoreboard players operation hole.gen.base.r2 board = hole.gen.tmp board
execute if score hole.gen.roll2 board matches 81.. run scoreboard players add hole.gen.base.r2 board 2
# 宽度：地面 1~2，高处 1
execute store result score hole.gen.base.w board run random value 1..2
execute if score hole.gen.roll2 board matches 51.. run scoreboard players set hole.gen.base.w board 1
function minecraft:hole/gen/pick_col
function minecraft:hole/gen/carve_base
