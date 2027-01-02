# 雷神命中钩子：@s=被击中的 job_pvp 玩家，$(shooter_id)=雷神 park.uuid
# 对受击者 4 格内所有 job_pvp 玩家（排除雷神自己）造成 7 点雷伤与缓慢
$execute if entity @a[team=job_pvp,scores={park.uuid=$(shooter_id)},limit=1] as @a[team=job_pvp,distance=..4,gamemode=!creative,tag=!gun.hit.attacker] at @s run damage @s 7 minecraft:player_gun by @a[team=job_pvp,scores={park.uuid=$(shooter_id)},limit=1]
$execute unless entity @a[team=job_pvp,scores={park.uuid=$(shooter_id)}] as @a[team=job_pvp,distance=..4,gamemode=!creative,tag=!gun.hit.attacker] at @s run damage @s 7 minecraft:player_gun at ~ ~ ~
effect give @a[team=job_pvp,distance=..4,gamemode=!creative,tag=!gun.hit.attacker] slowness 2 1 true
particle minecraft:electric_spark ~ ~1 ~ 1.5 0.5 1.5 0.05 50 normal @a
playsound entity.lightning_bolt.impact player @a ~ ~ ~ 1 1.2 1
return 1
