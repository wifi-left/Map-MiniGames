##
## 工坊大师：调试——设置执行者订单进度（仅调试用，正式流程不允许跳单）
## 用法（以当前上场玩家身份执行）：/function workshop/debug/set_progress {value:5}
##
execute unless entity @s[team=workshop,scores={workshop.slot=0..15}] run return run tellraw @s ["§c[工坊大师调试] 只有当前波次上场玩家可以设置订单进度。"]
execute unless score @s workshop.slot matches 0..15 run return run tellraw @s ["§c[工坊大师调试] 当前玩家没有有效工坊。"]
execute if score workshop.cfg.bingo board matches 1 run return run tellraw @s ["§c[工坊大师调试] Bingo 模式请使用 workshop/debug/force_cell {index:1..25} 或 force_complete 点亮格子。"]
$scoreboard players set @s workshop.done $(value)
execute if score @s workshop.done matches ..0 run scoreboard players set @s workshop.done 0
execute if score @s workshop.done >= workshop.order.count board run scoreboard players operation @s workshop.done = workshop.order.count board
execute if score @s workshop.done matches 1.. run scoreboard players operation @s workshop.time = workshop.elapsed board
execute if score @s workshop.done matches 0 run scoreboard players set @s workshop.time 0
function workshop/archive/sync_self
scoreboard players operation workshop.find.idx board = @s workshop.idx
execute if score workshop.team.cap board matches 2.. in minecraft:overworld as @e[tag=workshop.archive] if score @s workshop.idx = workshop.find.idx board run function workshop/group/mirror_marker
function workshop/display/refresh_self
tellraw @s ["§a[工坊大师调试] 订单进度已设为 ",{"score":{"name":"@s","objective":"workshop.done"}}," / ",{"score":{"name":"workshop.order.count","objective":"board"}},"。"]
