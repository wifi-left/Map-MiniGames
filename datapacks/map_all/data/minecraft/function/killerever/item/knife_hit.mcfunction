##
## 密室杀手：飞刀命中玩家
## 以中刀玩家为 @s；先在玩家位置留下飞刀，再淘汰他
##
tag @s add killer.knife.hit
execute at @s run summon item ~ ~ ~ {Tags:["killer.locked","killer.knife.drop","killer.knife.newdrop"],PickupDelay:32767,Item:{id:"minecraft:paper",count:1,components:{"minecraft:custom_data":{killer:1,killer_item:"knife"},"minecraft:custom_model_data":{floats:[29f]},"minecraft:item_model":"minecraft:carrot_on_a_stick"}}}
scoreboard players operation @e[tag=killer.knife.newdrop,limit=1] park.uuid = killer.uid temp
tag @e[tag=killer.knife.newdrop] remove killer.knife.newdrop
# 被击杀的是杀手时，记录投刀者
execute if entity @s[tag=killer.killer] run scoreboard players operation @s killer.by = killer.uid temp
function minecraft:killerever/game/eliminate
