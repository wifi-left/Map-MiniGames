##
## 密室杀手：飞刀命中玩家
## 以中刀玩家为 @s；先在玩家位置留下飞刀，再淘汰他
##
tag @s add killer.knife.hit
execute at @s run summon item ~ ~ ~ {Tags:["killer.locked","killer.knife.drop","killer.knife.newdrop"],PickupDelay:32767,Item:{id:"minecraft:paper",count:1,components:{"minecraft:custom_data":{killer:1,killer_item:"knife"},"minecraft:custom_model_data":{floats:[29f]},"minecraft:item_model":"minecraft:iron_sword"}}}
scoreboard players operation @e[tag=killer.knife.newdrop,limit=1] park.uuid = killer.uid temp
tag @e[tag=killer.knife.newdrop] remove killer.knife.newdrop
# 被击杀的是杀手时，记录投刀者
execute if entity @s[tag=killer.killer] run scoreboard players operation @s killer.by = killer.uid temp
# 击杀平民/侦探：奖励投刀者空剑机会
execute if entity @s[tag=killer.runner] as @a[team=play.killer,gamemode=adventure] if score @s park.uuid = killer.uid temp run function minecraft:killerever/item/knife_kill_reward
function minecraft:killerever/game/eliminate
