##
## 躲猫猫：对当前地图的 play_rect 加 forceload（保证节点/补给/射线所在区块加载）
##
execute if score hideseek.settings.map board matches 1 run forceload add 390 -428 545 -301
execute if score hideseek.settings.map board matches 2 run forceload add 318 -640 464 -496
execute if score hideseek.settings.map board matches 3 run forceload add 170 -618 305 -478
