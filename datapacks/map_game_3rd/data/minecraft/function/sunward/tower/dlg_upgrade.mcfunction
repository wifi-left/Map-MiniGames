##
## 阳光守卫战：对话选择“升级装置”（执行者 = 玩家 @s）
##
execute unless entity @s[tag=sunward.play,tag=sunward.def] run return 0
execute unless score @s sunward.sel matches 1.. run return 0
scoreboard players operation #sunward.click.idx temp = @s sunward.sel
tag @e[tag=sunward.device] remove sunward.dev.sel
execute as @e[tag=sunward.device] if score @s sunward.site = #sunward.click.idx temp run tag @s add sunward.dev.sel
execute unless entity @e[tag=sunward.device,tag=sunward.dev.sel] run return run tellraw @s ["§c该装置已不存在。"]
execute as @e[tag=sunward.device,tag=sunward.dev.sel,limit=1] at @s run function minecraft:sunward/tower/upgrade_impl
