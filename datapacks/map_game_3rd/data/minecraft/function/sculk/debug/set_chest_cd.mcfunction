##
## 幽匿潜行：调试设置全部物资点冷却
## 用法：/function sculk/debug/set_chest_cd {seconds:15}
##
$scoreboard players set sculk.dbg.val board $(seconds)
execute as @e[tag=sculk.chest.point] run scoreboard players operation @s board = sculk.dbg.val board
execute if score sculk.dbg.val board matches 1.. run tag @e[tag=sculk.chest.point] add sculk.chest.cooling
execute if score sculk.dbg.val board matches ..0 run tag @e[tag=sculk.chest.point] remove sculk.chest.cooling
execute if score sculk.dbg.val board matches ..0 as @e[tag=sculk.chest.point] at @s run function minecraft:sculk/chest/refresh_here
$tellraw @s ["§a[幽匿潜行调试] 物资点冷却已设为 $(seconds) 秒。"]
