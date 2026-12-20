##
## 兽圈争霸：周期性清理怪物对玩家的仇恨记录，并挑拨对立怪物互相攻击
##
execute as @e[tag=ranch.mob,tag=ranch.mob.p2] run function minecraft:ranch/phase2/untarget
execute as @e[tag=ranch.mob,tag=ranch.mob.p2,team=ranch.red] at @s if entity @e[tag=ranch.mob,tag=ranch.mob.p2,team=ranch.blue,sort=nearest,limit=1] run function minecraft:ranch/phase2/provoke_red
execute as @e[tag=ranch.mob,tag=ranch.mob.p2,team=ranch.blue] at @s if entity @e[tag=ranch.mob,tag=ranch.mob.p2,team=ranch.red,sort=nearest,limit=1] run function minecraft:ranch/phase2/provoke_blue
scoreboard players operation ranch.provoke.t board = ranch.cfg.provoke_interval board
