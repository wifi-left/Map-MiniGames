##
## 密室杀手：使用肾上腺素（consumable 已消耗，一次性）
## 速度 II 10 秒 + 跳跃提升 IV 10 秒
##
advancement revoke @s only killerever/use_adrenaline
execute unless score killer.state state matches 2 run return 0
execute unless entity @s[gamemode=adventure] run return 0
effect give @s minecraft:speed 10 1 true
effect give @s minecraft:jump_boost 10 3 true
title @s actionbar ["§a肾上腺素生效：10 秒速度 II + 跳跃 IV"]
playsound minecraft:block.brewing_stand.brew player @s ~ ~ ~ 1 1.2 0
