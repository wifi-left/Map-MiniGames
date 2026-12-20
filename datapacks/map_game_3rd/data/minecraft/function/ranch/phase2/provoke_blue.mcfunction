##
## 兽圈争霸：挑拨蓝方怪物仇恨最近的红方怪物（执行者=蓝方怪物）
##
damage @s 0.05 minecraft:generic by @e[tag=ranch.mob,tag=ranch.mob.p2,team=ranch.red,sort=nearest,limit=1]
data modify entity @s last_hurt_by_mob set from entity @e[tag=ranch.mob,tag=ranch.mob.p2,team=ranch.red,sort=nearest,limit=1] UUID
data remove entity @s last_hurt_by_player
data remove entity @s last_hurt_by_player_memory_time
