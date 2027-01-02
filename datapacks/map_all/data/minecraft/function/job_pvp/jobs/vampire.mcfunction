## 吸血鬼技能：血之汲取（4 格内敌人 3 伤 + 缓慢 2 秒，自身回复 2 心）
scoreboard players set tmp.vampire temp 0
execute if entity @a[team=job_pvp,distance=0.5..4,gamemode=!creative] run scoreboard players set tmp.vampire temp 1
tag @s add job_pvp.vampire.src
execute as @a[team=job_pvp,distance=0.5..4,gamemode=!creative] at @s run damage @s 3 minecraft:magic by @a[tag=job_pvp.vampire.src,limit=1]
execute as @a[team=job_pvp,distance=0.5..4,gamemode=!creative] at @s run effect give @s slowness 2 1 true
tag @s remove job_pvp.vampire.src
execute if score tmp.vampire temp matches 1 run effect give @s instant_health 1 0 true
particle minecraft:heart ~ ~1 ~ 0.4 0.4 0.4 0.05 12 normal @a
playsound entity.witch.drink player @s ~ ~ ~ 1 1 1
