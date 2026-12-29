##
## 洞洞墙：调试临时改变当前墙速（持续指定秒数后自动恢复原速度；下一轮也恢复按轮次计算）
## 用法：/function hole/debug/temp_speed {speed:600,seconds:5}
##
$scoreboard players set hole.set.speed board $(speed)
$scoreboard players set hole.temp.secs board $(seconds)
execute unless score hole.state state matches 3 run return run tellraw @s ["§c[洞洞墙调试] 仅对局进行中（state=3）可临时改变速度。"]
scoreboard players set hole.dbg.valid temp 0
execute if score hole.set.speed board matches 120..1200 run scoreboard players set hole.dbg.valid temp 1
scoreboard players set hole.tmp.c5 temp 5
scoreboard players operation hole.tmp.mod temp = hole.set.speed board
scoreboard players operation hole.tmp.mod temp %= hole.tmp.c5 temp
execute if score hole.tmp.mod temp matches 1.. run scoreboard players set hole.dbg.valid temp 0
execute unless score hole.dbg.valid temp matches 1 run return run tellraw @s ["§c[洞洞墙调试] 临时速度需为 120..1200 且为 5 的倍数（单位：0.01 格/秒）。"]
execute unless score hole.temp.secs board matches 1..300 run return run tellraw @s ["§c[洞洞墙调试] 持续秒数需为 1..300。"]
# 仅在当前没有临时速度时保存原速度
execute if score hole.temp.active board matches 0 run scoreboard players operation hole.temp.prev board = hole.speed board
scoreboard players set hole.temp.active board 1
scoreboard players operation hole.temp.left board = hole.temp.secs board
scoreboard players operation hole.speed board = hole.set.speed board
function minecraft:hole/speed/apply
tellraw @s ["§a[洞洞墙调试] 已临时将墙速改为 ",{"nbt":"hud.speed","storage":"minecraft:hole","interpret":true,"color":"yellow"}," 格/秒，持续 ",{"score":{"name":"hole.temp.left","objective":"board"}}," 秒后自动恢复。"]
