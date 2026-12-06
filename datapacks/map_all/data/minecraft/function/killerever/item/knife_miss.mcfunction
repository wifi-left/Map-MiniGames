##
## 密室杀手：飞刀未命中（落地闪电、飞回杀手）
##
execute at @s run summon lightning_bolt ~ ~ ~
particle minecraft:crit ~ ~ ~ 0 0 0 1 10 normal @a
scoreboard players operation killer.uid temp = @s park.uuid
scoreboard players set killer.tmp.return temp 0
execute as @a[gamemode=adventure] if score @s park.uuid = killer.uid temp run function minecraft:killerever/item/knife_return
execute if score killer.tmp.return temp matches 0 run execute at @s run summon item ~ ~ ~ {Tags:["killer.locked","killer.knife.drop","killer.knife.newdrop"],PickupDelay:32767,Item:{id:"minecraft:paper",count:1,components:{"minecraft:custom_data":{killer:1,killer_item:"knife"},"minecraft:custom_model_data":{floats:[29f]},"minecraft:item_model":"minecraft:carrot_on_a_stick"}}}
execute if score killer.tmp.return temp matches 0 run scoreboard players operation @e[tag=killer.knife.newdrop,limit=1] park.uuid = @s park.uuid
execute if score killer.tmp.return temp matches 0 run tag @e[tag=killer.knife.newdrop] remove killer.knife.newdrop
playsound entity.lightning_bolt.thunder player @a ~ ~ ~ 1 1 1
kill @s
