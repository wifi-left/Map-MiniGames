## 武僧技能：铁山靠（前冲最多 3 格，4 格内敌人 3 伤并击退）
## 每步检查前方一格（脚部与头部位置）是否为可穿过方块；遇到阻挡方块就停在它前一格，不会穿墙
execute at @s rotated as @s rotated ~ 0 if block ^ ^ ^1 #minecraft:job_pvp_passable if block ^ ^1 ^1 #minecraft:job_pvp_passable run tp @s ^ ^ ^1
execute at @s rotated as @s rotated ~ 0 if block ^ ^ ^1 #minecraft:job_pvp_passable if block ^ ^1 ^1 #minecraft:job_pvp_passable run tp @s ^ ^ ^1
execute at @s rotated as @s rotated ~ 0 if block ^ ^ ^1 #minecraft:job_pvp_passable if block ^ ^1 ^1 #minecraft:job_pvp_passable run tp @s ^ ^ ^1
execute at @s run summon marker ~ ~ ~ {Tags:["job_pvp.monk.mark"]}
tag @s add job_pvp.monk.src
execute at @s as @a[team=job_pvp,distance=0.5..4,gamemode=!creative] run damage @s 3 minecraft:player_gun by @a[tag=job_pvp.monk.src,limit=1]
execute at @s as @a[team=job_pvp,distance=0.5..4,gamemode=!creative] at @s facing entity @e[type=minecraft:marker,tag=job_pvp.monk.mark,limit=1] feet run tp @s ^ ^ ^-2
kill @e[type=minecraft:marker,tag=job_pvp.monk.mark]
tag @s remove job_pvp.monk.src
execute at @s run particle minecraft:explosion ~ ~ ~ 0.4 0.4 0.4 0 1 normal @a
execute at @s run playsound entity.player.attack.sweep player @s ~ ~ ~ 1 1 1
