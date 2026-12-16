## 调试：逐步测试中央刷新链路
tellraw @s ["§6[测试] 中央刷新链路"]
scoreboard players set random temp 0
data modify storage minecraft:temp gemheist_idx set value {idx:0}
function minecraft:gemheist/lib/pick_center with storage minecraft:temp gemheist_idx
execute if data storage gemheist:temp current_center run tellraw @s ["§a1. pick_center 成功: ",{"nbt":"current_center","storage":"gemheist:temp"}]
execute unless data storage gemheist:temp current_center run tellraw @s ["§c1. pick_center 失败（current_center 未生成）"]
function minecraft:gemheist/gem/summon_center with storage gemheist:temp current_center
execute if entity @e[type=item_display,tag=gemheist.gem.center] run tellraw @s ["§a2. 展示实体已生成"]
execute unless entity @e[type=item_display,tag=gemheist.gem.center] run tellraw @s ["§c2. 展示实体未生成"]
execute if entity @e[type=interaction,tag=gemheist.gem.center] run tellraw @s ["§a3. 交互实体已生成"]
execute unless entity @e[type=interaction,tag=gemheist.gem.center] run tellraw @s ["§c3. 交互实体未生成"]
