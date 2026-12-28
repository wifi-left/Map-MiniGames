##
## 赛车：道具点被拾取（执行者=道具点 @s）
##
scoreboard players operation @s car.pt = car.cfg.point.cd board
data modify entity @s transformation.scale set value [0f,0f,0f]
