##
## 节奏回响：复现超时，只淘汰本轮尚未完成的存活玩家并结束本轮
## 已通过本轮（progress >= len）的存活玩家保留存活进入下一轮或按通关逻辑处理
##
execute unless score rhythm.state state matches 5 run return 0
tellraw @a[team=rhythm] ["§c复现超时！未完成本轮复现的存活玩家被淘汰。"]
execute as @a[team=rhythm,tag=rhythm.alive] if score @s rhythm.progress < rhythm.len board run function minecraft:rhythm/eliminate
function minecraft:rhythm/round/end
