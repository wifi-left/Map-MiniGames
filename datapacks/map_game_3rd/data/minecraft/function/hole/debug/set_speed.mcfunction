##
## 洞洞墙：调试设置当前轮次墙速（对局进行中，单位 0.01 格/秒；120..1200 且为 5 的倍数）
## 用法：/function hole/debug/set_speed {speed:240}
##
$scoreboard players set hole.set.speed board $(speed)
execute unless score hole.state state matches 3 run return run tellraw @s ["§c[洞洞墙调试] 仅对局进行中（state=3）可设置速度。"]
scoreboard players set hole.dbg.valid temp 0
execute if score hole.set.speed board matches 120..1200 run scoreboard players set hole.dbg.valid temp 1
scoreboard players set hole.tmp.c5 temp 5
scoreboard players operation hole.tmp.mod temp = hole.set.speed board
scoreboard players operation hole.tmp.mod temp %= hole.tmp.c5 temp
execute if score hole.tmp.mod temp matches 1.. run scoreboard players set hole.dbg.valid temp 0
execute unless score hole.dbg.valid temp matches 1 run return run tellraw @s ["§c[洞洞墙调试] 速度需为 120..1200 且为 5 的倍数（单位：0.01 格/秒）。"]
scoreboard players operation hole.speed board = hole.set.speed board
function minecraft:hole/speed/apply
tellraw @s ["§a[洞洞墙调试] 当前速度已设为 ",{"nbt":"hud.speed","storage":"minecraft:hole","interpret":true,"color":"yellow"}," 格/秒。"]
