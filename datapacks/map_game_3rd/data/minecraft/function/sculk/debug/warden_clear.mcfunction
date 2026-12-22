##
## 幽匿潜行：调试清除指定检测点监守者（point 0..8）
## 用法：/function sculk/debug/warden_clear {point:0}
##
$scoreboard players set sculk.dbg.point board $(point)
execute if score sculk.dbg.point board matches 0 run function minecraft:sculk/warden/clear_p0
execute if score sculk.dbg.point board matches 1 run function minecraft:sculk/warden/clear_p1
execute if score sculk.dbg.point board matches 2 run function minecraft:sculk/warden/clear_p2
execute if score sculk.dbg.point board matches 3 run function minecraft:sculk/warden/clear_p3
execute if score sculk.dbg.point board matches 4 run function minecraft:sculk/warden/clear_p4
execute if score sculk.dbg.point board matches 5 run function minecraft:sculk/warden/clear_p5
execute if score sculk.dbg.point board matches 6 run function minecraft:sculk/warden/clear_p6
execute if score sculk.dbg.point board matches 7 run function minecraft:sculk/warden/clear_p7
execute if score sculk.dbg.point board matches 8 run function minecraft:sculk/warden/clear_p8
$tellraw @s ["§a[幽匿潜行调试] 已清除检测点 $(point) 的模拟监守者。"]
