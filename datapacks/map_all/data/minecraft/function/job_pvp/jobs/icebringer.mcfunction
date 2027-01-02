## 冰封使者技能：冰冻药水（4 格内敌人：4 伤 + 缓慢 3 秒 + 5 秒冰冻）
tag @s add job_pvp.icebringer.src
execute as @a[team=job_pvp,distance=0.5..4,gamemode=!creative] at @s run damage @s 4 minecraft:player_gun by @a[tag=job_pvp.icebringer.src,limit=1]
execute as @a[team=job_pvp,distance=0.5..4,gamemode=!creative] at @s run effect give @s slowness 3 1 true
execute as @a[team=job_pvp,distance=0.5..4,gamemode=!creative] at @s run effect give @s minecraft:freezing 5 0 true
tag @s remove job_pvp.icebringer.src
particle minecraft:snowflake ~ ~1 ~ 2 1 2 0.05 60 normal @a
playsound block.glass.break player @s ~ ~ ~ 1 1.5 1
