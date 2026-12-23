tellraw @s ["\n\n\n§6§l现在是你的回合。\n"]
function minecraft:merchant/player/action/backpoint
gamemode adventure @s
function minecraft:merchant/player/get_item
playsound entity.generic.explode player @s ~ ~ ~ 1 2 1
execute at @s run particle minecraft:enchant ~ ~1 ~ 0.3 0.4 0.3 0.5 12 normal
tag @s add merchant.turn.now
