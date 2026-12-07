##
## 躲猫猫：按当前地图清理该地图区域内的假方块实体
## 由 starting/reset（开局前）和 gameover/over（结束后）调用
## 每张地图只加载自己的区域，避免把别的地图的实体留在场上
##
execute if score hideseek.settings.map board matches 1 run function hideseek/maps/1/cleanup
execute if score hideseek.settings.map board matches 2 run function hideseek/maps/2/cleanup
execute if score hideseek.settings.map board matches 3 run function hideseek/maps/3/cleanup
