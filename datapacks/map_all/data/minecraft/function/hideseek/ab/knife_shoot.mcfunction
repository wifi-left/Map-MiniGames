##
## 躲猫猫：刀（近战 2.5 格，右键挥刀）
## 命中只造成一小部分伤害并让目标倒地；冷却 0.6 秒由物品组件管理。
##
execute unless entity @s[team=hide.play.hun] run return 0
execute unless score hide.state state matches 1 run return 0
execute if score @s hide.down matches 1.. run return 0

kill @e[tag=hide.ray]
summon minecraft:marker ~ ~ ~ {Tags:["hide.ray","hide.ray.new"]}
tp @e[tag=hide.ray.new,limit=1] ~ ~1.5 ~
scoreboard players set @e[tag=hide.ray.new,limit=1] hide.ray 2
tag @e[tag=hide.ray.new] remove hide.ray.new
execute at @s run playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 1 1.4 1
execute as @e[tag=hide.ray] at @s run function hideseek/ab/knife_step
