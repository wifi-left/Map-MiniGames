##
## 密室杀手：飞刀未命中（在落点掉落，仅投掷者本人可捡；默认无闪电/雷声）
##
particle minecraft:crit ~ ~ ~ 0 0 0 1 10 normal @a
execute at @s run summon item ~ ~ ~ {Tags:["killer.locked","killer.knife.drop","killer.knife.newdrop"],PickupDelay:32767,Item:{id:"minecraft:paper",count:1,components:{"minecraft:custom_data":{killer:1,killer_item:"knife"},"minecraft:custom_model_data":{floats:[29f]},"minecraft:item_model":"minecraft:iron_sword"}}}
scoreboard players operation @e[tag=killer.knife.newdrop,limit=1] park.uuid = @s park.uuid
tag @e[tag=killer.knife.newdrop] remove killer.knife.newdrop
kill @s
