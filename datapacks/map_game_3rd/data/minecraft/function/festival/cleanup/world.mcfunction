##
## 节日游戏：清理红包掉落物、烟花火箭与竞技场掉落物（静态场地，不 clone）
##
execute in minecraft:overworld run kill @e[type=item,tag=festival.drop]
execute in minecraft:overworld run kill @e[type=item,x=1,y=6,z=-401,dx=52,dy=24,dz=52]
execute in minecraft:overworld run kill @e[type=firework_rocket,x=0,y=0,z=-410,dx=60,dy=50,dz=80]
