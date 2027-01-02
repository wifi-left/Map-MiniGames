##
## 采蜜大作战：强制补满全体参与者工具
##
execute as @a[team=finder,scores={finder.score=-2147483648..},gamemode=adventure,tag=!finder.dead] run function minecraft:finder/collect/tools/refill
tellraw @s ["§a[采蜜大作战调试] 已补满全体参与者工具。"]
