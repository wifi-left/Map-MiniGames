# 调试：查看船炮相关状态（速度、金币、队伍、在飞弹丸数量）
scoreboard players set #bw.gun.dbg board 0
execute store result score #bw.gun.dbg board if entity @e[tag=gun.projectile,type=marker]
tellraw @s ["§b[船炮调试] 船炮速度：",{"score":{"name":"@s","objective":"btw.gunspeed"},"color":"aqua"},"§b 金币：",{"score":{"name":"@s","objective":"btw.coin"},"color":"gold"},"§b 船等级：",{"score":{"name":"@s","objective":"btw.boattype"},"color":"yellow"},"§b 在飞弹丸：",{"score":{"name":"#bw.gun.dbg","objective":"board"},"color":"red"}]
return 1
