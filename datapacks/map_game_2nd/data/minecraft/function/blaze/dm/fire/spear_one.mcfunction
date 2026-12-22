execute if score blaze.dm.bullets blaze.dm.count matches 160.. run return 0
execute anchored eyes positioned ^ ^ ^1 run summon marker ~ ~ ~ {Tags:["dm.aim"]}
execute anchored eyes positioned ^ ^ ^0.2 run summon minecraft:item_display ~ ~ ~ {Tags:["dm.bullet","dm.new","dm.spd.vfast","dm.dmg.10","dm.pierce","dm.skill"],item:{id:"minecraft:spectral_arrow",count:1,components:{"minecraft:custom_model_data":{floats:[2f]}}},item_display:"fixed",billboard:"vertical",Glowing:1b,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.55f,0.55f,0.55f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[tag=dm.new,limit=1] at @s run tp @s ~ ~ ~ facing entity @e[tag=dm.aim,limit=1] eyes
scoreboard players set @e[tag=dm.new,limit=1] blaze.dm.life 22
scoreboard players operation @e[tag=dm.new,limit=1] blaze.dm.owner = @s blaze.dm.uid
execute if entity @s[team=blaze.team.a] run tag @e[tag=dm.new,limit=1] add dm.team.a
execute if entity @s[team=blaze.team.b] run tag @e[tag=dm.new,limit=1] add dm.team.b
scoreboard players add blaze.dm.bullets blaze.dm.count 1
tag @e[tag=dm.new] remove dm.new
kill @e[tag=dm.aim]
