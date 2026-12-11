##
## 巨树度假村：游客地图（consumable 已消耗，一次性）
## 使用后 3 秒内每次刷新一次最近两名玩家的距离
##
advancement revoke @s only killerever/use_tourist_map
scoreboard players set @s killer.util 4
tag @s add killer.map.show
function minecraft:killerever/item/tourist_map_show
schedule function minecraft:killerever/item/tourist_map_tick 1s append
schedule function minecraft:killerever/item/tourist_map_tick 2s append
schedule function minecraft:killerever/item/tourist_map_tick 3s append
