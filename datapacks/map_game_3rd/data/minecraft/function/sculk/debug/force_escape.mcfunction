##
## 幽匿潜行：调试强制执行者逃离（需在游戏中且未逃离）
## 用法：/execute as <玩家> run function sculk/debug/force_escape
##
execute unless score sculk.state state matches 3..99 run return run tellraw @s ["§c[幽匿潜行调试] 仅在游戏进行中可使用。"]
execute unless entity @s[team=sculk,scores={sculk.gems=0..},tag=!sculk.escaped] run return run tellraw @s ["§c[幽匿潜行调试] 仅未逃离的参与者可使用。"]
scoreboard players operation @s sculk.gems = sculk.cfg.gem_need board
function minecraft:sculk/escape/do
