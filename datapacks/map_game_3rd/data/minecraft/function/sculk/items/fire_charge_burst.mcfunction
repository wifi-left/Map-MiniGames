##
## 幽匿潜行：火焰弹爆裂——仅击退与制造声源，不破坏方块、不引燃、不对玩家造成实际伤害
## 玩家全程带有抗性提升 25，爆炸伤害被抵消为 0，仅保留击退效果。
##
execute as @a[team=sculk,scores={sculk.gems=0..},tag=!sculk.escaped,tag=!sculk.dead,gamemode=adventure,distance=..3] run damage @s 1 minecraft:explosion by @e[tag=sculk.fc.impact,limit=1]
particle minecraft:flame ~ ~ ~ 0.5 0.5 0.5 0.05 30 normal
particle minecraft:large_smoke ~ ~ ~ 0.4 0.4 0.4 0.03 15 normal
particle minecraft:explosion ~ ~ ~ 0 0 0 0 1 normal
playsound minecraft:entity.generic.explode player @a[distance=..10] ~ ~ ~ 1 0.8 1
summon minecraft:snowball ~ ~-0.2 ~ {Motion:[0.0,-1.0,0.0],Tags:["sculk.fc.sound"]}
