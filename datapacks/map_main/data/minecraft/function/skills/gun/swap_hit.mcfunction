# 技能枪命中钩子：交换位置（@s=被击中的 job_pvp 玩家；$(shooter_id)=枪手 park.uuid）
# 旧版：伤害 1 sonic_boom（by 枪手）、双方互换位置与朝向、提示/标题/传送音效
$execute if entity @a[team=job_pvp,scores={park.uuid=$(shooter_id)},limit=1] run damage @s 1 minecraft:sonic_boom by @a[team=job_pvp,scores={park.uuid=$(shooter_id)},limit=1]
$execute unless entity @a[team=job_pvp,scores={park.uuid=$(shooter_id)}] run damage @s 1 minecraft:sonic_boom at ~ ~ ~
$tellraw @a[team=job_pvp,scores={park.uuid=$(shooter_id)}] ["§8你与 ",{"selector":"@s"}," §8交换了位置。"]
$tellraw @s ["§8你与 ",{"selector":"@a[team=job_pvp,scores={park.uuid=$(shooter_id)},limit=1]"}," 交换了位置。"]
title @s title ["\u00a7c你交换了位置。"]
$title @s subtitle ["\u00a7e来自 ",{"selector":"@a[team=job_pvp,scores={park.uuid=$(shooter_id)},limit=1]"}," \u00a7e的技能"]
# 用标记暂存受击者位置与朝向，再与枪手互换（保持旧版传送语义）
summon marker ~ ~ ~ {Tags:["pvp.tptmp"]}
tp @e[type=marker,tag=pvp.tptmp,limit=1] @s
$tp @s @a[team=job_pvp,scores={park.uuid=$(shooter_id)},limit=1]
$execute as @a[team=job_pvp,scores={park.uuid=$(shooter_id)},limit=1] run tp @s @e[type=marker,tag=pvp.tptmp,limit=1]
kill @e[type=marker,tag=pvp.tptmp]
execute at @s run playsound entity.enderman.teleport player @s ~ ~ ~ 1 1 0.5
$execute as @a[team=job_pvp,scores={park.uuid=$(shooter_id)}] at @s run playsound entity.enderman.teleport player @s ~ ~ ~ 1 1 0.5
return 1
