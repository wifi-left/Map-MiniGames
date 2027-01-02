##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
title @s actionbar ["\u00a7b\u00a7lSkills Actived"]
playsound ui.button.click player @s ~ ~ ~ 1 2 1

execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{job:1}}}}] run tag @s add skill.old
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{job:"fly_arrow"}}}}] run function minecraft:job_pvp/jobs/fly_arrow
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{job:"fireball"}}}}] run function minecraft:job_pvp/jobs/fireball
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{job:2}}}}] run tag @s add skill.scientist
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{job:3}}}}] run tag @s add skill.tp
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{job:4}}}}] run tag @s add skill.creeper
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{job:7}}}}] run tag @s add skill.7
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{job:5}}}}] run tag @s add skill.5
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{job:6}}}}] run tag @s add skill.6
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{job:9}}}}] run tag @s add skill.9
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{job:"berserk"}}}}] run tag @s add skill.berserk
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{job:"vampire"}}}}] run tag @s add skill.vampire
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{job:"thunder"}}}}] run tag @s add skill.thunder
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{job:"monk"}}}}] run tag @s add skill.monk
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{job:"frost"}}}}] run tag @s add skill.frost
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{job:"breaker"}}}}] run tag @s add skill.breaker
execute if entity @s[nbt={SelectedItem:{components:{"minecraft:custom_data":{job:"icebringer"}}}}] run tag @s add skill.icebringer

execute as @s[tag=skill.7] at @s run function skills/gun/freeze_shoot
execute as @s[tag=skill.6] at @s run function skills/gun/swap_shoot
execute as @s[tag=skill.9] at @s run function skills/haerkala

# 新增职业技能
execute as @s[tag=skill.berserk] at @s run function minecraft:job_pvp/jobs/berserk
execute as @s[tag=skill.vampire] at @s run function minecraft:job_pvp/jobs/vampire
execute as @s[tag=skill.thunder] at @s run function minecraft:job_pvp/jobs/thunder
execute as @s[tag=skill.monk] at @s run function minecraft:job_pvp/jobs/monk
execute as @s[tag=skill.frost] at @s run function minecraft:job_pvp/jobs/frost
execute as @s[tag=skill.breaker] at @s run function minecraft:job_pvp/jobs/breaker
execute as @s[tag=skill.icebringer] at @s run function minecraft:job_pvp/jobs/icebringer

playsound minecraft:entity.ender_dragon.flap player @s[tag=skill.5] ~ ~ ~ 0.5 1 0.5
effect give @s[tag=skill.5] levitation 4 10 true
effect give @s[tag=skill.5] slow_falling 10 1 true
#custom model data: 18

effect give @s[tag=skill.scientist] speed 10 3 true
effect give @s[tag=skill.scientist] darkness 4 20 true
effect give @s[tag=skill.scientist] jump_boost 10 3 true
# 冷却
execute as @s[tag=skill.old] run effect give @a[distance=0.5..7,team=job_pvp,gamemode=!creative] slowness 5 5 true
execute as @s[tag=skill.old] run effect give @a[distance=0.5..7,team=job_pvp,gamemode=!creative] blindness 5 5 true
execute as @s[tag=skill.old] run effect give @a[distance=0.5..7,team=job_pvp,gamemode=!creative] darkness 5 5 true
execute as @s[tag=skill.old] run effect give @a[distance=0.5..7,team=job_pvp,gamemode=!creative] poison 5 2 true
# execute as @s[tag=skill.old] run effect give @a[distance=0.5..7,team=job_pvp,gamemode=!creative] poison 5 5 true

execute as @s[tag=skill.old] run title @a[distance=0.5..7,team=job_pvp,gamemode=!creative] title ["\u00a7c你被定住了。"]
execute as @s[tag=skill.old] run title @a[distance=0.5..7,team=job_pvp,gamemode=!creative] subtitle ["\u00a7e来自 ",{"selector":"@s"}," \u00a7e的范围技能"]
execute as @s[tag=skill.old] run particle minecraft:angry_villager ~ ~1 ~ 8 5 8 1 1000 force @a
execute as @s[tag=skill.tp] run particle minecraft:glow ~ ~ ~ 0 1 0 1 50
execute as @s[tag=skill.tp] run function minecraft:job_pvp/random_tp
# Creeper
execute as @s[tag=skill.creeper] run function minecraft:job_pvp/jobs/creeper
scoreboard players reset @s use.skill

execute as @s[tag=skill.tp] at @s run playsound minecraft:entity.enderman.hurt player @s ~ ~ ~ 10 1 0.5
execute as @s[tag=skill.old] at @s run playsound entity.ender_dragon.growl player @s ~ ~ ~ 1 1 1
execute as @s[tag=skill.scientist] at @s run playsound entity.player.burp player @s ~ ~ ~ 1 1 1
execute as @s[tag=skill.creeper] at @s run playsound entity.creeper.primed player @s ~ ~ ~ 1 1 1

xp set @s[tag=skill.tp] 30 levels
xp set @s[tag=skill.old] 30 levels
xp set @s[tag=skill.scientist] 25 levels
xp set @s[tag=skill.creeper] 20 levels
xp set @s[tag=skill.6] 20 levels
xp set @s[tag=skill.9] 45 levels
xp set @s[tag=skill.5] 30 levels
xp set @s[tag=skill.berserk] 30 levels
xp set @s[tag=skill.vampire] 30 levels
xp set @s[tag=skill.thunder] 40 levels
xp set @s[tag=skill.monk] 15 levels
xp set @s[tag=skill.frost] 35 levels
xp set @s[tag=skill.breaker] 25 levels
xp set @s[tag=skill.icebringer] 35 levels

tag @s remove skill.old
tag @s remove skill.7
tag @s remove skill.6
tag @s remove skill.5
tag @s remove skill.scientist
tag @s remove skill.tp
tag @s remove skill.creeper
tag @s remove skill.9
tag @s remove skill.berserk
tag @s remove skill.vampire
tag @s remove skill.thunder
tag @s remove skill.monk
tag @s remove skill.frost
tag @s remove skill.breaker
tag @s remove skill.icebringer


