##
## 阳光守卫战：阳光不足提示
##
tellraw @a[tag=sunward.clicker] ["§c阳光不足，无法放置该装置！"]
execute as @a[tag=sunward.clicker] at @s run playsound block.anvil.land player @s ~ ~ ~ 1 1 1
