# 根据告示牌设置计算本局随机事件触发间隔（自动：clamp(round(T/8), 30, 60) 秒）
scoreboard players set pillar.event.interval tick 60
execute if score pillar.event.state state matches 1 run scoreboard players set pillar.event.interval tick 30
execute if score pillar.event.state state matches 2 run scoreboard players set pillar.event.interval tick 60
execute if score pillar.event.state state matches 3 run scoreboard players set pillar.event.interval tick 90
execute if score pillar.event.state state matches 4 run scoreboard players set pillar.event.interval tick 60
execute unless score pillar.event.state state matches 1..4 run function minecraft:pillar/event/auto_interval
