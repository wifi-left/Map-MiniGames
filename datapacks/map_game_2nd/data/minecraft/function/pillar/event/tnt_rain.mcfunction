# 事件①：TNT 雨（安全区内随机投放 4~6 个点燃 TNT，真实爆炸）
title @a[team=pillar] subtitle ["\u00a7fTNT 雨"]
tellraw @a[team=pillar] ["\u00a76[随机事件] \u00a7cTNT 雨！\u00a7f安全区内将降下少量 TNT。"]
execute as @a[team=pillar] at @s run playsound minecraft:entity.tnt.primed master @s ~ ~ ~ 1 1 1

scoreboard players set pillar.event.tmp board 0
execute store result score pillar.event.tmp board run random value 4..6

# 先准备 6 个标记，再按 4~6 的数量移除多余标记
execute in airworld positioned -96 36 613 run summon marker ~ ~ ~ {Tags:["pillar.event.tntmarker"]}
execute in airworld positioned -96 36 613 run summon marker ~ ~ ~ {Tags:["pillar.event.tntmarker"]}
execute in airworld positioned -96 36 613 run summon marker ~ ~ ~ {Tags:["pillar.event.tntmarker"]}
execute in airworld positioned -96 36 613 run summon marker ~ ~ ~ {Tags:["pillar.event.tntmarker"]}
execute in airworld positioned -96 36 613 run summon marker ~ ~ ~ {Tags:["pillar.event.tntmarker"]}
execute in airworld positioned -96 36 613 run summon marker ~ ~ ~ {Tags:["pillar.event.tntmarker"]}

execute if score pillar.event.tmp board matches 4 run kill @e[type=marker,tag=pillar.event.tntmarker,limit=2,sort=random]
execute if score pillar.event.tmp board matches 5 run kill @e[type=marker,tag=pillar.event.tntmarker,limit=1,sort=random]

# 在当前安全区范围内随机分散（under 39 避开屏障屋顶）
function minecraft:pillar/event/tnt_rain/spread with storage minecraft:temp pillar_event

execute as @e[type=marker,tag=pillar.event.tntmarker] at @s run function minecraft:pillar/event/tnt_rain/summon
kill @e[type=marker,tag=pillar.event.tntmarker]
