##
## 密室杀手：单个杀手的红色提示粒子
## 只发给其他杀手，本人看不到自己头顶的粒子
##
tag @s add killer.particle.self
particle minecraft:dust{color:16711680,scale:1.2} ~ ~2.4 ~ 0 0 0 0 1 normal @a[team=play.killer,tag=killer.killer,gamemode=adventure,tag=!killer.particle.self]
tag @s remove killer.particle.self
