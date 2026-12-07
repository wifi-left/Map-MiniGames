##
## 躲猫猫：按当前地图分发「假方块（block_display）分散区域」
##
execute if score hideseek.settings.map board matches 1 run function hideseek/maps/1/fake_spread
execute if score hideseek.settings.map board matches 2 run function hideseek/maps/2/fake_spread
execute if score hideseek.settings.map board matches 3 run function hideseek/maps/3/fake_spread
