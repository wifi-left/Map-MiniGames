##
## 阳光守卫战：准备/战斗阶段的交互处理（塔位与召唤区右键、装置对话触发）
##
tag @a[team=sunward] remove sunward.clicker
tag @e[tag=sunward.dev.sel] remove sunward.dev.sel
tag @e[tag=sunward.z.tgt] remove sunward.z.tgt
tag @e[tag=sunward.z.hit] remove sunward.z.hit
tag @e[tag=sunward.damaged] remove sunward.damaged

# 塔位与召唤区右键
execute as @e[type=interaction,tag=sunward.site] at @s if data entity @s interaction.player run function minecraft:sunward/tower/click
execute as @e[type=interaction,tag=sunward.zone] at @s if data entity @s interaction.player run function minecraft:sunward/zone/click

# 装置对话触发（升级 / 拆除）：先处理再重置并最后重新启用（reset 会清除 trigger 启用状态）
execute as @a[team=sunward,scores={sunward.trigger=1..}] run function minecraft:sunward/tower/dialog_trigger
execute as @a[team=sunward,scores={sunward.trigger=1..}] run scoreboard players reset @s sunward.trigger
scoreboard players enable @a[team=sunward,gamemode=adventure] sunward.trigger
tag @a[team=sunward] remove sunward.clicker
