##
## 掉落：调试用 fill 将水池回填为水
##
execute in minecraft:overworld run fill -377 -59 355 -357 -59 375 minecraft:water
tellraw @s ["§a[掉落调试] 水池已回填为水。"]
