# 非破坏性范围伤害与击退：只结算伤害，不修改方块
execute if entity @s[team=blaze.team.a] run tag @a[team=blaze.team.b,distance=..3,gamemode=adventure] add blaze.fc.victim
execute if entity @s[team=blaze.team.b] run tag @a[team=blaze.team.a,distance=..3,gamemode=adventure] add blaze.fc.victim
tag @s add blaze.fc.src
execute as @a[tag=blaze.fc.victim] run damage @s 6 minecraft:explosion by @a[tag=blaze.fc.src,limit=1]
tag @s remove blaze.fc.src
tag @a[tag=blaze.fc.victim] remove blaze.fc.victim
particle minecraft:flame ~ ~ ~ 0.5 0.5 0.5 0.05 30 normal
particle minecraft:large_smoke ~ ~ ~ 0.4 0.4 0.4 0.03 15 normal
particle minecraft:explosion ~ ~ ~ 0 0 0 0 1 normal
playsound entity.generic.explode player @a[distance=..10] ~ ~ ~ 1 0.8 1
