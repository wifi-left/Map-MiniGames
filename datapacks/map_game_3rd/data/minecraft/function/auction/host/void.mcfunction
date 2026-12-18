##
## 盲盒拍卖会：流拍播报
##
tellraw @a[team=auction] [{"text":"\n\n","color":"white"},{"nbt":"host_prefix","storage":"auction:config","interpret":true},{"text":"流拍！","color":"red","bold":true},{"text":"\n无人出价，本轮流拍，\n下一件更精彩！\n\n","color":"white"}]
execute in minecraft:overworld run playsound minecraft:entity.villager.no player @a[team=auction] -452 -59 389 1 0.8 1
