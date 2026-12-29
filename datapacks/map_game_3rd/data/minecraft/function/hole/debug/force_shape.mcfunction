##
## 洞洞墙：调试强制生成指定洞形墙并重置到起点（洞形 1..8）
## 用法：/function hole/debug/force_shape {shape:3}
##
$scoreboard players set hole.set.shape board $(shape)
scoreboard players set hole.dbg.valid temp 0
execute if score hole.set.shape board matches 1..8 run scoreboard players set hole.dbg.valid temp 1
execute unless score hole.dbg.valid temp matches 1 run return run tellraw @s ["§c[洞洞墙调试] 洞形编号必须为 1..8。"]
scoreboard players operation hole.wall.shape board = hole.set.shape board
scoreboard players operation hole.wall.last board = hole.wall.shape board
function minecraft:hole/shape/fill_solid
function minecraft:hole/wall/apply_shape
function minecraft:hole/wall/build_current
tellraw @s ["§a[洞洞墙调试] 已强制生成洞形 ",{"score":{"name":"hole.wall.shape","objective":"board"}}," 的墙并重置到起点。"]
