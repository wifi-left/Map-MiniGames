##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
tag @a[tag=bw.play] add bwneeds
execute as @a[tag=bwneeds] if items entity @s minecraft:player_inventory #minecraft:swords run tag @s remove bwneeds

function fix:bw/armor

execute as @a[tag=INV,tag=bw.play,gamemode=!spectator] run function minecraft:bedwars/during/player/removearmor
execute as @a[tag=!INV,tag=bw.play,gamemode=!spectator] run function minecraft:bedwars/during/player/getarmor

