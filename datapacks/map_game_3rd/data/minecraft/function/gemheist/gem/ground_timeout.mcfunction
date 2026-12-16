## 执行者 = 地面宝石交互实体；10 秒无人拾取后处理
execute if entity @s[tag=gemheist.gem.stolen] run function minecraft:gemheist/gem/ground_timeout_stolen
execute unless entity @s[tag=gemheist.gem.stolen] run kill @e[type=item_display,tag=gemheist.gem.ground,distance=..1,limit=1,sort=nearest]
execute unless entity @s[tag=gemheist.gem.stolen] run scoreboard players reset @s board
execute unless entity @s[tag=gemheist.gem.stolen] run kill @s
