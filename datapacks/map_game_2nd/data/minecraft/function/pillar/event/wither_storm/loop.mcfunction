execute if score pillar.event.tmp board matches ..0 run return 0

execute if score pillar.event.idx board matches 0 in airworld positioned -95.5 25 613.5 run summon minecraft:wither ~ ~ ~ {Tags:["pillar.event.wither"]}
execute if score pillar.event.idx board matches 1 in airworld positioned -91.5 25 613.5 run summon minecraft:wither ~ ~ ~ {Tags:["pillar.event.wither"]}
execute if score pillar.event.idx board matches 2 in airworld positioned -99.5 25 613.5 run summon minecraft:wither ~ ~ ~ {Tags:["pillar.event.wither"]}

scoreboard players add pillar.event.idx board 1
scoreboard players remove pillar.event.tmp board 1
function minecraft:pillar/event/wither_storm/loop
