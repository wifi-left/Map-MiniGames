# 技能枪命中钩子：定身（@s=被击中的 job_pvp 玩家；$(shooter_id)=枪手 park.uuid）
# 旧版：伤害 1 player_gun（by 枪手）、减速/致盲 6 秒 128 级、提示/标题/音效
$execute if entity @a[team=job_pvp,scores={park.uuid=$(shooter_id)},limit=1] run damage @s 1 minecraft:player_gun by @a[team=job_pvp,scores={park.uuid=$(shooter_id)},limit=1]
$execute unless entity @a[team=job_pvp,scores={park.uuid=$(shooter_id)}] run damage @s 1 minecraft:player_gun at ~ ~ ~
$tellraw @a[team=job_pvp,scores={park.uuid=$(shooter_id)}] ["§8你击中了 ",{"selector":"@s"}]
tellraw @s ["§8你被定住了。"]
title @s title ["\u00a7c你被定住了。"]
$title @s subtitle ["\u00a7e来自 ",{"selector":"@a[team=job_pvp,scores={park.uuid=$(shooter_id)},limit=1]"}," \u00a7e的技能"]
effect give @s slowness 6 128 true
effect give @s blindness 6 128 true
playsound block.chest.close player @s ~ ~ ~ 1 2 0.5
$execute as @a[team=job_pvp,scores={park.uuid=$(shooter_id)}] at @s run playsound entity.arrow.hit_player player @s ~ ~ ~ 1 1 0.5
return 1
