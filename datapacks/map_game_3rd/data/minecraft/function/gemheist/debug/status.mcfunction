## 调试：查看当前状态、计时与中央/仓库宝石数量
scoreboard players set gemheist.center.count board 0
execute as @e[type=interaction,tag=gemheist.gem.center] run scoreboard players add gemheist.center.count board 1
function minecraft:gemheist/rules/update_counts
tellraw @s ["§6[宝石大劫案] §estate=",{"score":{"name":"gemheist.state","objective":"state"}}," §etime=",{"score":{"name":"gemheist.time","objective":"board"}}," §espawn_t=",{"score":{"name":"gemheist.spawn.t","objective":"board"}}," §e中央=",{"score":{"name":"gemheist.center.count","objective":"board"}},"/3"]
tellraw @s ["§7仓库：红 ",{"score":{"name":"gemheist.count.red","objective":"board"}}," 蓝 ",{"score":{"name":"gemheist.count.blue","objective":"board"}}," 黄 ",{"score":{"name":"gemheist.count.yellow","objective":"board"}}," 绿 ",{"score":{"name":"gemheist.count.green","objective":"board"}}]
execute if entity @e[type=item_display,tag=gemheist.gem.center] run tellraw @s ["§a检测到中央宝石展示实体（item_display）"]
execute unless entity @e[type=item_display,tag=gemheist.gem.center] run tellraw @s ["§c未检测到中央宝石展示实体"]
execute if entity @e[type=interaction,tag=gemheist.gem.center] run tellraw @s ["§a检测到中央宝石交互实体（interaction）"]
execute unless entity @e[type=interaction,tag=gemheist.gem.center] run tellraw @s ["§c未检测到中央宝石交互实体"]
execute if data storage gemheist:config center_points[0] run tellraw @s ["§a配置 center_points 已加载"]
execute unless data storage gemheist:config center_points[0] run tellraw @s ["§c配置 center_points 缺失（gemheist/setup 未执行或解析失败）"]
execute if data storage gemheist:config slots[0] run tellraw @s ["§a配置 slots 已加载"]
execute unless data storage gemheist:config slots[0] run tellraw @s ["§c配置 slots 缺失（gemheist/setup 未执行或解析失败）"]
