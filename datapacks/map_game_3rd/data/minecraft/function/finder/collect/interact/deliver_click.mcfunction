##
## 采蜜大作战：交付点点击（执行者 = 交互实体）
## 一次性交付全部携带的蜂蜜瓶（+1 分）与蜜脾（+2 分），并补满工具
##
execute unless data entity @s interaction.player run return 0
function minecraft:finder/collect/interact/parse_clicker
execute unless entity @a[tag=finder.clicker] run return 0
execute if entity @a[tag=finder.clicker,gamemode=adventure,team=finder,scores={finder.score=-2147483648..},tag=!finder.dead,distance=..4] run tag @a[tag=finder.clicker] add finder.click.ok
tag @a[tag=finder.clicker] remove finder.clicker
execute unless entity @a[tag=finder.click.ok] run return 0

execute as @a[tag=finder.click.ok] run function minecraft:finder/collect/deliver
tag @a[tag=finder.click.ok] remove finder.click.ok
