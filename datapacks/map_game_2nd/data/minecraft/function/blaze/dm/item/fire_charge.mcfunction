execute unless score blaze.state state matches 2..10 run return run tellraw @s ["\u00a7c当前阶段无法投掷火焰弹。"]
execute unless entity @s[gamemode=adventure] run return 0
execute anchored eyes run function minecraft:blaze/dm/fire/fire_charge_one
