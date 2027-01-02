# 为单个存活玩家随机抽取 10~20 秒、等级 1（amplifier 0）的等权效果
execute store result score tmp.dur temp run random value 10..20
execute store result score tmp.eff temp run random value 1..7
execute store result storage minecraft:temp pillar_event_potion.duration int 1 run scoreboard players get tmp.dur temp
execute if score tmp.eff temp matches 1 run data modify storage minecraft:temp pillar_event_potion.effect set value "speed"
execute if score tmp.eff temp matches 2 run data modify storage minecraft:temp pillar_event_potion.effect set value "jump_boost"
execute if score tmp.eff temp matches 3 run data modify storage minecraft:temp pillar_event_potion.effect set value "regeneration"
execute if score tmp.eff temp matches 4 run data modify storage minecraft:temp pillar_event_potion.effect set value "blindness"
execute if score tmp.eff temp matches 5 run data modify storage minecraft:temp pillar_event_potion.effect set value "slowness"
execute if score tmp.eff temp matches 6 run data modify storage minecraft:temp pillar_event_potion.effect set value "weakness"
execute if score tmp.eff temp matches 7 run data modify storage minecraft:temp pillar_event_potion.effect set value "nausea"
function minecraft:pillar/event/potion/give with storage minecraft:temp pillar_event_potion
