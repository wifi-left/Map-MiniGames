##
## 躲猫猫：按当前地图分发「躲藏者开局位置」
##
execute if score hideseek.settings.map board matches 1 run function hideseek/maps/1/ani_spawn
execute if score hideseek.settings.map board matches 2 run function hideseek/maps/2/ani_spawn
execute if score hideseek.settings.map board matches 3 run function hideseek/maps/3/ani_spawn
