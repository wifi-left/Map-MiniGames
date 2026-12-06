##
## 密室杀手：10 金锭自动兑换
## 杀手 → 飞刀；平民/侦探 → 手枪；允许多把
##
execute unless score killer.state state matches 2 run return 0
execute unless entity @s[gamemode=adventure] run return 0
scoreboard players set killer.tmp.gold temp 0
execute store result score killer.tmp.gold temp run clear @s gold_ingot 0
execute if score killer.tmp.gold temp matches ..9 run return 0

# 杀手：飞刀（可重复兑换，允许多把）
execute if entity @s[tag=killer.killer] run function minecraft:killerever/game/exchange_killer
# 平民/侦探：手枪（可重复兑换，允许多把）
execute unless entity @s[tag=killer.killer] if entity @s[tag=killer.runner] run function minecraft:killerever/game/exchange_normal
