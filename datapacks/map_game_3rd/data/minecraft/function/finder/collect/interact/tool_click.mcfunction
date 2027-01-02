##
## 采蜜大作战：工具补给点点击（执行者 = 交互实体）
## 合格点击者：本场玩家、冒险模式、未死亡、距补给点 4 格内
##
execute unless data entity @s interaction.player run return 0
function minecraft:finder/collect/interact/parse_clicker
execute unless entity @a[tag=finder.clicker] run return 0
execute if entity @a[tag=finder.clicker,gamemode=adventure,team=finder,scores={finder.score=-2147483648..},tag=!finder.dead,distance=..4] run tag @a[tag=finder.clicker] add finder.click.ok
tag @a[tag=finder.clicker] remove finder.clicker
execute unless entity @a[tag=finder.click.ok] run return 0

execute as @a[tag=finder.click.ok] run function minecraft:finder/collect/tools/refill
execute as @a[tag=finder.click.ok] run tellraw @s ["§a已补满工具：4 个玻璃瓶与 1 把剪刀。"]
execute as @a[tag=finder.click.ok] at @s run playsound minecraft:entity.item.pickup player @s ~ ~ ~ 1 1.2 1
tag @a[tag=finder.click.ok] remove finder.click.ok
