##
## 阳光守卫战：塔位 interaction 右键（执行者 = 塔位锚点 @s，位置在塔位中心）
## 根据塔位是否已有装置分流：空位放置 / 已放置打开装置操作对话（潜行直接拆除）
##
execute unless data entity @s interaction.player run return 0
function minecraft:sunward/interact/parse
execute unless entity @a[tag=sunward.clicker] run return 0
execute unless entity @a[tag=sunward.clicker,tag=sunward.play] run return 0
execute unless score sunward.state state matches 2..3 run return 0

# 查找该塔位上是否已有装置
execute store result score #sunward.click.idx temp run data get entity @s data.sunward.site
tag @e[tag=sunward.device] remove sunward.dev.sel
execute as @e[tag=sunward.device] run function minecraft:sunward/tower/match_site
execute unless entity @e[tag=sunward.device,tag=sunward.dev.sel] run return run function minecraft:sunward/tower/click_empty
function minecraft:sunward/tower/click_device
