execute if score @s blaze.trigger matches -1 run dialog clear @s
execute if score @s blaze.trigger matches -1 run scoreboard players set @s blaze.trigger 0
execute if score @s blaze.trigger matches 0 run return 0
tag @s[tag=blaze.shop.ok] remove blaze.shop.ok
## blue position
execute if score @s blaze.trigger matches 1..18 in killerworld positioned 63 -27 541 run tag @s[distance=..15,tag=blaze.player] add blaze.shop.ok
## red position
execute if score @s blaze.trigger matches 1..18 in killerworld positioned 58 -27 209 run tag @s[distance=..15,tag=blaze.player] add blaze.shop.ok
## Mid for 警
# A
execute if score @s blaze.trigger matches 1..18 if score blaze.mode board matches 3 if score blaze.police.state board matches 1 in killerworld positioned 54 -15 364 run tag @s[distance=..8,tag=blaze.player,team=blaze.team.a] add blaze.shop.ok
# B
execute if score @s blaze.trigger matches 1..18 if score blaze.mode board matches 3 if score blaze.police.state board matches 2 in killerworld positioned 54 -15 364 run tag @s[distance=..8,tag=blaze.player,team=blaze.team.b] add blaze.shop.ok

execute if score @s blaze.trigger matches 1..18 unless entity @s[tag=blaze.shop.ok] run tellraw @s ["\u00a7c商店只能在出生点附近使用！"]
execute if score @s blaze.trigger matches 1..18 unless entity @s[tag=blaze.shop.ok] run dialog clear @s
execute if score @s blaze.trigger matches 1..18 unless entity @s[tag=blaze.shop.ok] run scoreboard players reset @s blaze.trigger
execute if score @s blaze.trigger matches 1..18 unless entity @s[tag=blaze.shop.ok] run return 0
tag @s[tag=blaze.shop.ok] remove blaze.shop.ok

execute if score @s blaze.trigger matches 1 run function minecraft:blaze/during/shop/1_glass_pickaxe
execute if score @s blaze.trigger matches 2 run function minecraft:blaze/during/shop/2_gooden_apple
execute if score @s blaze.trigger matches 3 run function minecraft:blaze/during/shop/3_arrow
execute if score @s blaze.trigger matches 4 run function minecraft:blaze/during/shop/4_bow
execute if score @s blaze.trigger matches 5 run function minecraft:blaze/during/shop/5_stone_sword
execute if score @s blaze.trigger matches 6 run function minecraft:blaze/during/shop/6_stone_axe
execute if score @s blaze.trigger matches 7 run function minecraft:blaze/during/shop/7_wind_charge
execute if score @s blaze.trigger matches 8 run function minecraft:blaze/during/shop/8_spectral_arrow
execute if score @s blaze.trigger matches 9 run function minecraft:blaze/during/shop/9_back_point
execute if score @s blaze.trigger matches 10 run function minecraft:blaze/during/shop/10_fly
execute if score @s blaze.trigger matches 11 run function minecraft:blaze/during/shop/11_milk
# 饥饿游戏模式保持原有商店内容，不开放新增通用道具
execute if score @s blaze.trigger matches 12..17 if score blaze.special state matches 2 run tellraw @s ["\u00a7c饥饿游戏模式无法购买新增通用道具。"]
execute if score @s blaze.trigger matches 12..17 if score blaze.special state matches 2 run scoreboard players set @s blaze.trigger 0
execute if score @s blaze.trigger matches 12 run function minecraft:blaze/during/shop/12_fire_charge
execute if score @s blaze.trigger matches 13 run function minecraft:blaze/during/shop/13_ender_pearl
execute if score @s blaze.trigger matches 14 run function minecraft:blaze/during/shop/14_slow_trap
execute if score @s blaze.trigger matches 15 run function minecraft:blaze/during/shop/15_splash_heal
execute if score @s blaze.trigger matches 16 run function minecraft:blaze/during/shop/16_swiftness
execute if score @s blaze.trigger matches 17 run function minecraft:blaze/during/shop/17_shield
execute if score @s blaze.trigger matches 18 unless score blaze.special state matches 3 run tellraw @s ["\u00a7c该商品仅在弹幕模式出售。"]
execute if score @s blaze.trigger matches 18 if score blaze.special state matches 3 run function minecraft:blaze/dm/shop/18_creeper
execute if score @s blaze.trigger matches 101 run function minecraft:blaze/dm/open_full_shop
execute if score @s blaze.trigger matches 102 run function minecraft:blaze/dm/open_job_dialog
execute if score @s blaze.trigger matches 100 run function minecraft:blaze/during/open_shop

# 职业，返回不再打开
execute if score @s blaze.trigger matches -100..-2 run return run function minecraft:blaze/during/job/main

scoreboard players reset @s blaze.trigger
scoreboard players enable @s blaze.trigger
# dialog show @s blaze/shop_list