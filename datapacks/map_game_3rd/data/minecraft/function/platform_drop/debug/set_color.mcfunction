##
## 掉落：调试设置玩家颜色（1..16）并刷新头饰
## 用法：/execute as <玩家> run function platform_drop/debug/set_color {color:3}
##
$scoreboard players set @s platform_drop.color $(color)
scoreboard players set platform_drop.dbg.ok board 0
execute if score @s platform_drop.color matches 1..16 run scoreboard players set platform_drop.dbg.ok board 1
execute if score platform_drop.dbg.ok board matches 0 run scoreboard players set @s platform_drop.color 1
function minecraft:platform_drop/color/apply_head
execute if score platform_drop.dbg.ok board matches 1 run tellraw @s ["§a[掉落调试] 颜色已设为 ",{"score":{"name":"@s","objective":"platform_drop.color"}},"（1..16）。"]
execute if score platform_drop.dbg.ok board matches 0 run tellraw @s ["§c[掉落调试] 颜色必须为 1..16，已恢复为 1。"]
