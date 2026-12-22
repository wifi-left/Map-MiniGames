tag @s[tag=blaze.shop.ok] remove blaze.shop.ok
# 准备阶段
execute if score blaze.state state matches 1 run tag @s add blaze.shop.ok
execute if score blaze.state state matches 11 run tag @s add blaze.shop.ok
## blue position
execute in killerworld positioned 63 -27 541 run tag @s[distance=..15,tag=blaze.player] add blaze.shop.ok
## red position
execute in killerworld positioned 58 -27 209 run tag @s[distance=..15,tag=blaze.player] add blaze.shop.ok
## Mid for 警
# A
execute if score blaze.mode board matches 3 if score blaze.police.state board matches 1 in killerworld positioned 54 -15 364 run tag @s[distance=..8,tag=blaze.player,team=blaze.team.a] add blaze.shop.ok
# B
execute if score blaze.mode board matches 3 if score blaze.police.state board matches 2 in killerworld positioned 54 -15 364 run tag @s[distance=..8,tag=blaze.player,team=blaze.team.b] add blaze.shop.ok

execute unless entity @s[tag=blaze.shop.ok] run tellraw @s ["\u00a7c职业选择只能在出生点附近使用！"]
execute unless entity @s[tag=blaze.shop.ok] run dialog clear @s
execute unless entity @s[tag=blaze.shop.ok] run scoreboard players reset @s blaze.trigger
execute unless entity @s[tag=blaze.shop.ok] run return 0
tag @s[tag=blaze.shop.ok] remove blaze.shop.ok

execute if score @s blaze.trigger matches -22 run function minecraft:blaze/dm/job/f1_scatter
execute if score @s blaze.trigger matches -23 run function minecraft:blaze/dm/job/f2_rapid
execute if score @s blaze.trigger matches -24 run function minecraft:blaze/dm/job/f3_sniper

dialog clear @s
scoreboard players reset @s blaze.trigger
scoreboard players enable @s blaze.trigger
return 0
