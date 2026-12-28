# 按在线追踪 marker 检测离场/掉线玩家，并立即清理其遗留的放置物、弹幕与苦力怕
function minecraft:blaze/owner/tick
function minecraft:blaze/point_detect
execute if block 54 -24 396 minecraft:lever[powered=false] if block 54 -25 402 minecraft:waxed_oxidized_copper_bars run function minecraft:blaze/during/bg/door_a_open
execute if block 54 -24 396 minecraft:lever[powered=true] unless block 54 -25 402 minecraft:waxed_oxidized_copper_bars run function minecraft:blaze/during/bg/door_a_close
execute if block 75 -25 342 minecraft:lever[powered=false] if block 69 -26 336 minecraft:waxed_oxidized_copper_bars run function minecraft:blaze/during/bg/door_b_open
execute if block 75 -25 342 minecraft:lever[powered=true] unless block 69 -26 336 minecraft:waxed_oxidized_copper_bars run function minecraft:blaze/during/bg/door_b_close

execute in killerworld positioned 61 76 369 as @a[distance=..2,gamemode=adventure] at @s run function minecraft:blaze/during/died

execute if score blaze.special state matches 3 if score blaze.state state matches 2..10 run function minecraft:blaze/dm/tick
execute if score blaze.state state matches 2..10 run scoreboard players enable @a[team=blaze.team.a] blaze.trigger
execute if score blaze.state state matches 2..10 run scoreboard players enable @a[team=blaze.team.b] blaze.trigger
execute if score blaze.state state matches 2..10 as @a[tag=blaze.player,scores={blaze.trigger=-100..}] run function minecraft:blaze/during/shop/main
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{blaze:true}}}}]
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{blaze:"job"}}}}]
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{blaze_place:"barricade"}}}}]
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{blaze_place:"trap"}}}}]
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{blaze_item:"fire_charge"}}}}]
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{blaze_item:"creeper"}}}}]
execute as @a[tag=blaze.player,gamemode=adventure] at @s run kill @e[type=item,distance=..5,nbt={Item:{id:"minecraft:iron_bars"}}]