execute if score killer.map.now board matches 1 positioned -230 -13 -382 run summon item ~ ~ ~ {Tags:["killer.new"],Item:{id:"gold_ingot",components:{"minecraft:custom_data":{killer:1}}},Age:4800,CustomNameVisible:true,CustomName:{text:"金锭",color:yellow,bold:true},Glowing:true}
execute if score killer.map.now board matches 2 positioned -338 -47 -353 run summon item ~ ~ ~ {Tags:["killer.new"],Item:{id:"gold_ingot",components:{"minecraft:custom_data":{killer:1}}},Age:4800,CustomNameVisible:true,CustomName:{text:"金锭",color:yellow,bold:true}}
execute if score killer.map.now board matches 3 positioned -392 -37 -530 run summon item ~ ~ ~ {Tags:["killer.new"],Item:{id:"gold_ingot",components:{"minecraft:custom_data":{killer:1}}},Age:4800,CustomNameVisible:true,CustomName:{text:"金锭",color:yellow,bold:true}}
execute if score killer.map.now board matches 4 positioned -486 -37 -367 run summon item ~ ~ ~ {Tags:["killer.new"],Item:{id:"gold_ingot",components:{"minecraft:custom_data":{killer:1}}},Age:4800,CustomNameVisible:true,CustomName:{text:"金锭",color:yellow,bold:true},Glowing:true}
execute if score killer.map.now board matches 1 as @e[tag=killer.new,type=item] at @s run function minecraft:killerever/maps/item_pos_old
execute if score killer.map.now board matches 2 as @e[tag=killer.new,type=item] at @s run function minecraft:killerever/maps/item_pos_grove
execute if score killer.map.now board matches 3 as @e[tag=killer.new,type=item] at @s run function minecraft:killerever/maps/item_pos_snow
execute if score killer.map.now board matches 4 as @e[tag=killer.new,type=item] at @s run function minecraft:killerever/maps/item_pos_monument
tag @e[tag=killer.new,type=item] remove killer.new
