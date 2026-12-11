##
## 巨树度假村：游客地图后续刷新
##
tag @a[tag=killer.map.show,gamemode=!adventure] remove killer.map.show
execute as @a[tag=killer.map.show,gamemode=adventure] at @s run function minecraft:killerever/item/tourist_map_show
