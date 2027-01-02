##
## 阳光守卫战：点击已放置装置的塔位（执行者 = 塔位锚点 @s）
##
execute unless entity @a[team=sunward,tag=sunward.clicker,tag=sunward.def] run return run tellraw @a[team=sunward,tag=sunward.clicker] ["§c只有防守方可以操作已放置的装置。"]
# 潜行右键：手持铲子（快捷栏拆除铲或任意原版铲）才直接拆除（不返还资源，避免误触）
execute if entity @a[team=sunward,tag=sunward.clicker,tag=action.sneaking] unless items entity @a[team=sunward,tag=sunward.clicker] weapon.mainhand *[custom_data~{sunward_shovel:1}] unless items entity @a[team=sunward,tag=sunward.clicker] weapon.mainhand #minecraft:shovels run return run tellraw @a[team=sunward,tag=sunward.clicker] ["§c潜行拆除装置需要手持铲子。"]
execute if entity @a[team=sunward,tag=sunward.clicker,tag=action.sneaking] run return run function minecraft:sunward/tower/sneak_remove
# 普通右键：打开装置操作对话（升级 / 拆除）
execute store result score @a[team=sunward,tag=sunward.clicker] sunward.sel run data get entity @s data.sunward.site
dialog show @a[team=sunward,tag=sunward.clicker] minecraft:sunward/device
execute as @a[team=sunward,tag=sunward.clicker] at @s run playsound ui.button.click player @s ~ ~ ~ 1 1 1
